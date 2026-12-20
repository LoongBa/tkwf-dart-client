import 'dart:async';

import 'error.dart';

/// Cooperative cancellation token. Waiting on retry backoff can be cancelled.
class TkwfCancelToken {
  final Completer<void> _completer = Completer<void>();

  bool get isCancelled => _completer.isCompleted;

  Future<void> get whenCancelled => _completer.future;

  void cancel() {
    if (!_completer.isCompleted) _completer.complete();
  }

  void throwIfCancelled() {
    if (isCancelled) {
      throw DomainClientError('Request cancelled.', TkwfErrorCodes.cancelled);
    }
  }

  /// Races [future] against cancellation, throwing CANCELLED when cancelled.
  Future<T> guard<T>(Future<T> future) {
    if (isCancelled) {
      return Future<T>.error(
        DomainClientError('Request cancelled.', TkwfErrorCodes.cancelled),
      );
    }
    return Future.any<T>([
      future,
      whenCancelled.then<T>((_) {
        throw DomainClientError('Request cancelled.', TkwfErrorCodes.cancelled);
      }),
    ]);
  }
}
