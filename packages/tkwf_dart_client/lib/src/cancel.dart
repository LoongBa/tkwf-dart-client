import 'dart:async';

import 'error.dart';

/// Reserved cancellation reason set by the runtime's internal timeout token.
/// Only this exact value maps to TIMEOUT; user reasons (including `'timeout'`)
/// stay CANCELLED (aligned with ArkTS `TKW_TIMEOUT_CANCEL_REASON`).
const String tkwfTimeoutCancelReason = 'tkwf:timeout';

/// Builds the canonical cancellation/timeout error for a token.
DomainClientError cancellationError(TkwfCancelToken token) {
  if (token.reason == tkwfTimeoutCancelReason) {
    return DomainClientError('Request timed out', TkwfErrorCodes.timeout);
  }
  return DomainClientError('Request cancelled', TkwfErrorCodes.cancelled);
}

/// Cooperative cancellation token. Waiting on retry backoff can be cancelled.
///
/// v4.10.173: supports an opaque [reason] (first cancel wins), listeners with
/// unsubscribe ([onCancel]) and [TkwfCancelLink] composition so a call can
/// observe the caller token and an internal timeout token simultaneously.
class TkwfCancelToken {
  final Completer<void> _completer = Completer<void>();
  String? _reason;
  final List<void Function()> _listeners = <void Function()>[];

  bool get isCancelled => _completer.isCompleted;

  String? get reason => _reason;

  Future<void> get whenCancelled => _completer.future;

  void cancel([String reason = 'cancelled']) {
    if (_completer.isCompleted) return;
    _reason = reason;
    _completer.complete();
    final snapshot = List<void Function()>.from(_listeners);
    _listeners.clear();
    for (final listener in snapshot) {
      try {
        listener();
      } catch (_) {
        // Best-effort cleanup: never propagate listener failures.
      }
    }
  }

  /// Registers a listener; returns an unsubscribe function.
  void Function() onCancel(void Function() listener) {
    if (_completer.isCompleted) {
      try {
        listener();
      } catch (_) {
        // Late listener failures are isolated.
      }
      return () {};
    }
    _listeners.add(listener);
    var active = true;
    return () {
      if (!active) return;
      active = false;
      _listeners.remove(listener);
    };
  }

  void throwIfCancelled() {
    if (isCancelled) {
      throw cancellationError(this);
    }
  }

  /// Races [future] against cancellation, throwing the canonical error
  /// (TIMEOUT for the internal timeout reason, otherwise CANCELLED).
  Future<T> guard<T>(Future<T> future) {
    if (isCancelled) {
      return Future<T>.error(cancellationError(this));
    }
    return Future.any<T>([
      future,
      whenCancelled.then<T>((_) {
        throw cancellationError(this);
      }),
    ]);
  }
}

/// Links source tokens into one target token so a call can observe the caller's
/// token and an internal timeout token at the same time. Call [dispose] in a
/// `finally` block to unsubscribe.
class TkwfCancelLink {
  TkwfCancelLink(this._target);

  final TkwfCancelToken _target;
  final List<void Function()> _unsubscribers = <void Function()>[];

  void link(TkwfCancelToken? source) {
    if (source == null) return;
    final unsubscribe = source.onCancel(() {
      _target.cancel(source.reason ?? 'cancelled');
    });
    _unsubscribers.add(unsubscribe);
  }

  void dispose() {
    for (final unsubscribe in _unsubscribers) {
      unsubscribe();
    }
    _unsubscribers.clear();
  }
}
