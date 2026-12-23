import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:tkwf_dart_client/tkwf_dart_client.dart';

/// Locates the monorepo `fixtures/` directory from the package test cwd.
Directory findFixturesDir() {
  var current = Directory.current.absolute;
  for (var i = 0; i < 8; i++) {
    final candidate =
        Directory('${current.path}${Platform.pathSeparator}fixtures');
    if (candidate.existsSync()) return candidate;
    final fixturesCandidate = Directory(
      '${current.path}${Platform.pathSeparator}..${Platform.pathSeparator}..${Platform.pathSeparator}fixtures',
    );
    if (fixturesCandidate.existsSync()) return fixturesCandidate.absolute;
    final parent = current.parent;
    if (parent.path == current.path) break;
    current = parent;
  }
  throw StateError('Unable to locate fixtures/ from ${Directory.current.path}');
}

Directory findPackageRoot() {
  var current = Directory.current.absolute;
  for (var i = 0; i < 8; i++) {
    final pubspec =
        File('${current.path}${Platform.pathSeparator}pubspec.yaml');
    final contracts = File(
        '${current.path}${Platform.pathSeparator}contracts${Platform.pathSeparator}error-codes.json');
    if (pubspec.existsSync() && contracts.existsSync()) return current;
    final parent = current.parent;
    if (parent.path == current.path) break;
    current = parent;
  }
  throw StateError(
      'Unable to locate tkwf_dart_client package root from ${Directory.current.path}');
}

Map<String, dynamic> readJsonFile(File file) {
  final decoded = jsonDecode(file.readAsStringSync());
  if (decoded is! Map) {
    throw FormatException('Expected JSON object in ${file.path}');
  }
  return Map<String, dynamic>.from(decoded);
}

/// In-memory storage with programmable delays/failures and IO counters.
class RecordingStorage implements TkwfStorage {
  RecordingStorage({Map<String, String>? seed})
      : values = <String, String>{...?seed};

  final Map<String, String> values;
  int readCount = 0;
  int writeCount = 0;
  int deleteCount = 0;
  Duration Function()? readDelay;
  Duration Function()? deleteDelay;
  Object? readErrorOnce;
  Object? writeErrorOnce;
  Object? deleteErrorOnce;

  @override
  Future<String?> read(String key) async {
    readCount++;
    final delay = readDelay?.call();
    if (delay != null && delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    final error = readErrorOnce;
    if (error != null) {
      readErrorOnce = null;
      throw error;
    }
    return values[key];
  }

  @override
  Future<void> write(String key, String value) async {
    writeCount++;
    final error = writeErrorOnce;
    if (error != null) {
      writeErrorOnce = null;
      throw error;
    }
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    deleteCount++;
    final delay = deleteDelay?.call();
    if (delay != null && delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    final error = deleteErrorOnce;
    if (error != null) {
      deleteErrorOnce = null;
      throw error;
    }
    values.remove(key);
  }
}

/// Transport that counts close calls and delegates to a handler.
class ClosableTransport extends TkwfMockTransport {
  ClosableTransport(super.handler);

  int closeCount = 0;
  bool closed = false;

  @override
  Future<void> close() async {
    closeCount++;
    closed = true;
  }
}

/// External-login-capable transport for JWT session tests.
class FakeExternalTransport extends TkwfTransport
    implements TkwfExternalLoginTransport {
  FakeExternalTransport({
    required this.loginResult,
    required this.refreshResult,
  });

  ExternalLoginResult Function() loginResult;
  ExternalLoginResult Function() refreshResult;
  Object? loginError;
  Object? refreshError;
  final List<Map<String, Object?>> calls = [];

  @override
  Future<Map<String, dynamic>> execute(TkwfRequest request) async {
    return <String, dynamic>{'data': <String, dynamic>{}};
  }

  @override
  Future<ExternalLoginResult> loginByExternal({
    required String channelType,
    required Map<String, String> parameters,
    TkwfCallOptions? options,
  }) async {
    calls.add({
      'op': 'loginByExternal',
      'channelType': channelType,
      'parameters': Map<String, String>.from(parameters),
      'options': options,
    });
    final error = loginError;
    if (error != null) throw error;
    return loginResult();
  }

  @override
  Future<ExternalLoginResult> refreshToken({
    required String refreshToken,
    TkwfCallOptions? options,
  }) async {
    calls.add({'op': 'refreshToken', 'refreshToken': refreshToken, 'options': options});
    final error = refreshError;
    if (error != null) throw error;
    return refreshResult();
  }
}

/// Minimal contracts registry for host tests.
TkwfContracts emptyContracts({
  Map<Type, TkwfServiceFactory>? services,
  Map<Type, TkwfQueryBuilderFactory>? queryBuilders,
}) {
  return TkwfContracts(
    services: services ?? const {},
    queryBuilders: queryBuilders ?? const {},
  );
}

/// Simple mutable clock for heartbeat tests.
class ManualTimer implements Timer {
  ManualTimer(this.period, this.callback, {this.periodic = false});

  final Duration period;
  final void Function(Timer) callback;
  final bool periodic;
  bool _active = true;
  int _tick = 0;

  @override
  void cancel() {
    _active = false;
  }

  @override
  bool get isActive => _active;

  @override
  int get tick => _tick;

  void fire() {
    if (!_active) return;
    _tick++;
    callback(this);
    if (!periodic) _active = false;
  }
}

/// Captures timers created through `Timer.periodic` inside a zone.
class TimerTrap {
  final List<ManualTimer> periodicTimers = [];

  ZoneSpecification get spec => ZoneSpecification(
        createPeriodicTimer: (self, parent, zone, period, f) {
          final timer = ManualTimer(period, f, periodic: true);
          periodicTimers.add(timer);
          return timer;
        },
      );
}
