import 'package:tkwf_dart_client/tkwf_dart_client.dart';

/// UI decision derived from a [DomainClientError].
///
/// This is intentionally a small presentation mapping; the canonical
/// transport → code normalisation itself is covered by the SDK package tests
/// and is not re-implemented here.
enum LabErrorAction { redirectLogin, formError, retryWithCountdown, toast }

class LabErrorView {
  const LabErrorView({
    required this.code,
    required this.title,
    required this.action,
    this.httpStatus,
    this.retryAfterSeconds,
    this.traceId,
    this.translationKey,
    this.messageArgs,
  });

  final String code;
  final String title;
  final LabErrorAction action;
  final int? httpStatus;
  final num? retryAfterSeconds;
  final String? traceId;
  final String? translationKey;
  final List<Object?>? messageArgs;

  factory LabErrorView.fromError(DomainClientError error) {
    return LabErrorView(
      code: error.code,
      title: error.message,
      action: _actionFor(error.code),
      httpStatus: error.httpStatus,
      retryAfterSeconds: error.retryAfterSeconds,
      traceId: error.traceId,
      translationKey: error.translationKey,
      messageArgs: error.messageArgs,
    );
  }

  static LabErrorAction _actionFor(String code) {
    switch (code) {
      case TkwfErrorCodes.authRequired:
      case TkwfErrorCodes.authExpired:
        return LabErrorAction.redirectLogin;
      case TkwfErrorCodes.authFailed:
      case TkwfErrorCodes.invalidCredentials:
      case TkwfErrorCodes.invalidArgument:
        return LabErrorAction.formError;
      case TkwfErrorCodes.rateLimited:
        return LabErrorAction.retryWithCountdown;
      default:
        return LabErrorAction.toast;
    }
  }

  /// Localised-ish text for the UI: translationKey + args when present.
  String get summary {
    final key = translationKey;
    if (key == null || key.isEmpty) return title;
    final args = messageArgs;
    if (args == null || args.isEmpty) return '$title ($key)';
    return '$title ($key: ${args.join(', ')})';
  }
}
