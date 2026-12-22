import 'dart:async';

import 'package:http/testing.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import '../contract/registry.g.dart';
import 'lab_event_log.dart';
import 'lab_scenario.dart';
import 'lab_storage.dart';
import 'lab_transport.dart';

/// Fast, deterministic retry policy for the lab (no real second-long backoff).
const TkwfRetryConfig labFastRetry = TkwfRetryConfig(
  maxAttempts: 3,
  baseDelaySeconds: 0.01,
  maxDelaySeconds: 0.02,
  jitter: false,
);

enum LabTransportMode { mock, wire }

/// Host + backend + storage + captured signals for one lab scenario.
class LabHostBundle {
  LabHostBundle({
    required this.host,
    required this.backend,
    required this.storage,
    required this.log,
    required this.mode,
    StreamSubscription<TkwfAuthState>? authSubscription,
    List<void Function()> unsubscribers = const <void Function()>[],
  })  : _authSubscription = authSubscription,
        _unsubscribers = unsubscribers;

  final TkwfHost host;
  final LabBackend backend;
  final LabRecordingStorage storage;
  final LabEventLog log;
  final LabTransportMode mode;

  final StreamSubscription<TkwfAuthState>? _authSubscription;
  final List<void Function()> _unsubscribers;

  bool _disposed = false;

  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    await _authSubscription?.cancel();
    for (final unsubscribe in _unsubscribers) {
      unsubscribe();
    }
    await host.dispose();
  }
}

/// Builds hosts for the two lab transport modes.
class LabHostFactory {
  LabHostFactory._();

  static LabHostBundle mock({
    String storageKey = 'sdk_lab_mock',
    LabRecordingStorage? storage,
    LabScenario scenario = LabScenario.normal,
    Duration latency = Duration.zero,
    bool useSecureLogin = false,
    TkwfTransport? externalLoginTransport,
    TkwfRetryConfig retry = labFastRetry,
    TkwfTransport? transport,
  }) {
    final backend = LabBackend(scenario: scenario, latency: latency);
    final log = LabEventLog();
    final effectiveStorage = storage ?? LabRecordingStorage();
    final host = TkwfHost.init(
      storageKey: storageKey,
      contracts: tkwfContracts,
      options: TkwfOptions(
        storage: effectiveStorage,
        transport: transport ?? TkwfMockTransport(backend.handleMock),
        externalLoginTransport: externalLoginTransport,
        useSecureLogin: useSecureLogin,
        retry: retry,
        onGlobalError: log.globalErrors.add,
        onAuthRequired: () => log.authRequiredCount++,
        onAuthFailed: () => log.authFailedCount++,
        onServiceError: log.serviceErrors.add,
      ),
    );
    return _attach(
      host: host,
      backend: backend,
      storage: effectiveStorage,
      log: log,
      mode: LabTransportMode.mock,
    );
  }

  static LabHostBundle wire({
    String storageKey = 'sdk_lab_wire',
    LabRecordingStorage? storage,
    LabScenario scenario = LabScenario.normal,
    Duration latency = Duration.zero,
    bool useSecureLogin = false,
    TkwfTransport? externalLoginTransport,
    TkwfRetryConfig retry = labFastRetry,
    Object? tenantId,
    Object? Function()? tenantIdProvider,
  }) {
    final backend = LabBackend(scenario: scenario, latency: latency);
    final log = LabEventLog();
    final effectiveStorage = storage ?? LabRecordingStorage();
    final host = TkwfHost.init(
      storageKey: storageKey,
      contracts: tkwfContracts,
      options: TkwfOptions(
        endpoint: 'http://sdk-lab.local/graphql',
        storage: effectiveStorage,
        httpClient: MockClient(backend.handleHttp),
        externalLoginTransport: externalLoginTransport,
        useSecureLogin: useSecureLogin,
        retry: retry,
        tenantId: tenantId,
        tenantIdProvider: tenantIdProvider,
        onGlobalError: log.globalErrors.add,
        onAuthRequired: () => log.authRequiredCount++,
        onAuthFailed: () => log.authFailedCount++,
        onServiceError: log.serviceErrors.add,
      ),
    );
    final bundle = _attach(
      host: host,
      backend: backend,
      storage: effectiveStorage,
      log: log,
      mode: LabTransportMode.wire,
    );
    // Wire mode always runs the real GraphQLTransport pipeline; guard against
    // accidentally swapping in a mock transport (which would skip retry /
    // timeout / header handling and produce false-green assertions).
    if (host.transport is! GraphQLTransport) {
      throw StateError('LabHostFactory.wire must use GraphQLTransport.');
    }
    return bundle;
  }

  static LabHostBundle _attach({
    required TkwfHost host,
    required LabBackend backend,
    required LabRecordingStorage storage,
    required LabEventLog log,
    required LabTransportMode mode,
  }) {
    final subscription = host.authChanges.listen(log.authStates.add);
    final eventBus = host.getEventBus();
    final unsubscribers = <void Function()>[
      eventBus.on('payment.updated', log.events.add),
      eventBus.on('lab.burst', log.events.add),
    ];
    return LabHostBundle(
      host: host,
      backend: backend,
      storage: storage,
      log: log,
      mode: mode,
      authSubscription: subscription,
      unsubscribers: unsubscribers,
    );
  }
}
