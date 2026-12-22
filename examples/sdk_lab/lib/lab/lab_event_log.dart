import 'package:tkwf_dart_client/tkwf_dart_client.dart';

/// Captured auth transitions, errors and RPC events for assertions/UI.
class LabEventLog {
  final List<TkwfAuthState> authStates = <TkwfAuthState>[];
  final List<DomainClientError> globalErrors = <DomainClientError>[];
  final List<DomainClientError> serviceErrors = <DomainClientError>[];
  final List<RpcEventData> events = <RpcEventData>[];
  int authRequiredCount = 0;
  int authFailedCount = 0;

  void reset() {
    authStates.clear();
    globalErrors.clear();
    serviceErrors.clear();
    events.clear();
    authRequiredCount = 0;
    authFailedCount = 0;
  }

  bool get sawUnauthenticated =>
      authStates.any((state) => state is TkwfAuthUnauthenticated);
}
