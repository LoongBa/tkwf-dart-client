import 'package:tkwf_dart_client/tkwf_dart_client.dart';

/// Formats any error surfaced by the SDK for UI display.
String describeError(Object error) {
  if (error is DomainClientError) {
    final trace = error.traceId == null ? '' : ' (traceId=${error.traceId})';
    return '[${error.code}] ${error.message}$trace';
  }
  return error.toString();
}
