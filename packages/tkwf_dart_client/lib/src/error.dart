import 'dart:convert';

import 'generated/server_error_codes.g.dart';

/// Normalized client error thrown by all SDK operations.
///
/// Fields mirror ts-client `DomainClientError` (v4.10.169 / ADR152 G5):
/// envelope fields (`httpStatus`, `retryAfterSeconds`, `translationKey`,
/// `messageArgs`, `traceId`, `details`) inherit from [cause] when it is itself
/// a [DomainClientError] and the value is not explicitly supplied.
class DomainClientError implements Exception {
  DomainClientError(
    this.message,
    this.code, {
    Object? cause,
    int? httpStatus,
    num? retryAfterSeconds,
    String? translationKey,
    List<Object?>? messageArgs,
    String? traceId,
    Object? details,
  })  : cause = cause,
        httpStatus = httpStatus ??
            (cause is DomainClientError ? cause.httpStatus : null),
        retryAfterSeconds = retryAfterSeconds ??
            (cause is DomainClientError ? cause.retryAfterSeconds : null),
        translationKey = translationKey ??
            (cause is DomainClientError ? cause.translationKey : null),
        messageArgs = messageArgs ??
            (cause is DomainClientError ? cause.messageArgs : null),
        traceId =
            traceId ?? (cause is DomainClientError ? cause.traceId : null),
        details =
            details ?? (cause is DomainClientError ? cause.details : null);

  final String message;
  final String code;
  final Object? cause;
  final int? httpStatus;

  /// 429 throttle wait in seconds (body `retryAfterSeconds` / `retryAfter`
  /// or `Retry-After` header: seconds or HTTP-date). May be fractional / 0.
  final num? retryAfterSeconds;
  final String? translationKey;
  final List<Object?>? messageArgs;
  final String? traceId;
  final Object? details;

  @override
  String toString() => 'DomainClientError($code): $message';
}

/// Maps server-side GraphQL `extensions.code` values to canonical codes.
const Map<String, String> serverCodeMap = {
  ...TkwfServerErrorCodes.serverCodeMap,
  'TIMEOUT': 'TIMEOUT',
};

/// Maps an HTTP status + optional GraphQL errors/body to a canonical error code.
/// Mirrors ts-client `toErrorCode` (no legacy AUTH_FAILED → AUTH_EXPIRED alias).
String toErrorCode(
  int status, {
  List<dynamic>? graphqlErrors,
  String? responseBody,
}) {
  Map<String, dynamic>? parsedBody;
  if (responseBody != null && responseBody.isNotEmpty) {
    parsedBody = _tryJsonDecodeMap(responseBody);
  }

  if (status == 401) {
    final errorCode = parsedBody?['errorCode'];
    if (errorCode is String && errorCode.isNotEmpty) {
      return errorCode;
    }
    return TkwfErrorCodes.authExpired;
  }

  if (status == 400) {
    final errorCode = parsedBody?['errorCode'];
    if (errorCode is String && errorCode.isNotEmpty) {
      if (errorCode == TkwfErrorCodes.invalidArgument) {
        return TkwfErrorCodes.invalidArgument;
      }
      if (errorCode == TkwfErrorCodes.jwtSessionInvalid) {
        return TkwfErrorCodes.jwtSessionInvalid;
      }
      return errorCode;
    }
  }

  if (status == 403) return TkwfErrorCodes.forbidden;
  if (status == 409) return TkwfErrorCodes.conflict;
  if (status == 429) return TkwfErrorCodes.rateLimited;
  if (status == 408 || status == 504) return TkwfErrorCodes.timeout;
  if (status >= 500) return TkwfErrorCodes.serverError;
  if (status == 404) return TkwfErrorCodes.notFound;

  if (graphqlErrors != null && graphqlErrors.isNotEmpty) {
    for (final err in graphqlErrors) {
      if (err is Map) {
        final extensions = err['extensions'];
        if (extensions is Map) {
          final code = extensions['code'];
          if (code is String) {
            final mapped = serverCodeMap[code];
            if (mapped != null) return mapped;
          }
        }
        final message = err['message'];
        if (message is String) {
          final lower = message.toLowerCase();
          if (lower.contains('not found')) return TkwfErrorCodes.notFound;
          if (lower.contains('forbidden')) return TkwfErrorCodes.forbidden;
          if (lower.contains('unauthorized')) return TkwfErrorCodes.authExpired;
          if (lower.contains('validation')) {
            return TkwfErrorCodes.validationError;
          }
        }
      }
    }
  }

  final bodyErrorCode = parsedBody?['errorCode'];
  if (bodyErrorCode is String && bodyErrorCode.isNotEmpty) {
    return bodyErrorCode;
  }

  final bodyError = parsedBody?['error'];
  if (bodyError is String && bodyError.isNotEmpty) {
    return bodyError;
  }

  return TkwfErrorCodes.unknown;
}

Map<String, dynamic>? _tryJsonDecodeMap(String text) {
  try {
    final decoded = jsonDecode(text);
    if (decoded is Map) return Map<String, dynamic>.from(decoded);
  } catch (_) {
    // Ignore parse failures; caller falls back to other sources.
  }
  return null;
}

/// Parses `retryAfterSeconds` from a JSON body (`retryAfterSeconds` then
/// `retryAfter`; number or numeric string, >= 0, returned as-is) or a
/// `Retry-After` header (numeric seconds or HTTP-date; past dates → 0).
/// Mirrors ts-client `BaseHttpTransport.parseRetryAfter`.
num? parseRetryAfterSeconds({
  Map<String, dynamic>? body,
  String? retryAfterHeader,
  DateTime Function()? now,
}) {
  if (body != null) {
    for (final key in const ['retryAfterSeconds', 'retryAfter']) {
      final value = body[key];
      if (value is num) {
        if (value.isFinite && value >= 0) return value;
      } else if (value is String) {
        final trimmed = value.trim();
        if (trimmed.isNotEmpty) {
          final parsed = num.tryParse(trimmed);
          if (parsed != null && parsed.isFinite && parsed >= 0) return parsed;
        }
      }
    }
  }
  if (retryAfterHeader != null) {
    final header = retryAfterHeader.trim();
    if (header.isNotEmpty) {
      final seconds = num.tryParse(header);
      if (seconds != null && seconds.isFinite && seconds >= 0) return seconds;
      try {
        final date = _parseHttpDate(header);
        final current = (now ?? DateTime.now)();
        final diffMs = date.difference(current).inMilliseconds;
        final secs = (diffMs / 1000).ceil();
        return secs < 0 ? 0 : secs;
      } catch (_) {
        // Invalid HTTP-date: fall through to null.
      }
    }
  }
  return null;
}

DateTime _parseHttpDate(String raw) {
  // IMF-fixdate: "Wed, 21 Oct 2015 07:28:00 GMT" (RFC 9110 preferred form).
  final imf = RegExp(
    r'^[A-Za-z]{3},\s+(\d{1,2})\s+([A-Za-z]{3})\s+(\d{4})\s+'
    r'(\d{2}):(\d{2}):(\d{2})\s+GMT$',
  ).firstMatch(raw);
  if (imf != null) {
    return _buildHttpDate(
      imf.group(3)!,
      imf.group(2)!,
      imf.group(1)!,
      imf.group(4)!,
      imf.group(5)!,
      imf.group(6)!,
    );
  }
  // Obsolete RFC 850 form: "Sunday, 06-Nov-94 08:49:37 GMT".
  final rfc850 = RegExp(
    r'^[A-Za-z]+,\s+(\d{1,2})-([A-Za-z]{3})-(\d{2})\s+'
    r'(\d{2}):(\d{2}):(\d{2})\s+GMT$',
  ).firstMatch(raw);
  if (rfc850 != null) {
    final twoDigitYear = int.parse(rfc850.group(3)!);
    final year =
        (twoDigitYear >= 70 ? 1900 + twoDigitYear : 2000 + twoDigitYear)
            .toString();
    return _buildHttpDate(
      year,
      rfc850.group(2)!,
      rfc850.group(1)!,
      rfc850.group(4)!,
      rfc850.group(5)!,
      rfc850.group(6)!,
    );
  }
  // Obsolete asctime form: "Sun Nov  6 08:49:37 1994".
  final asctime = RegExp(
    r'^[A-Za-z]{3}\s+([A-Za-z]{3})\s+(\d{1,2})\s+'
    r'(\d{2}):(\d{2}):(\d{2})\s+(\d{4})$',
  ).firstMatch(raw);
  if (asctime != null) {
    return _buildHttpDate(
      asctime.group(6)!,
      asctime.group(1)!,
      asctime.group(2)!,
      asctime.group(3)!,
      asctime.group(4)!,
      asctime.group(5)!,
    );
  }
  throw const FormatException('Invalid HTTP-date');
}

DateTime _buildHttpDate(
  String yearText,
  String monthText,
  String dayText,
  String hourText,
  String minuteText,
  String secondText,
) {
  const months = {
    'Jan': 1,
    'Feb': 2,
    'Mar': 3,
    'Apr': 4,
    'May': 5,
    'Jun': 6,
    'Jul': 7,
    'Aug': 8,
    'Sep': 9,
    'Oct': 10,
    'Nov': 11,
    'Dec': 12,
  };
  final month = months[monthText];
  if (month == null) throw const FormatException('Invalid HTTP-date month');
  return DateTime.utc(
    int.parse(yearText),
    month,
    int.parse(dayText),
    int.parse(hourText),
    int.parse(minuteText),
    int.parse(secondText),
  );
}

/// Canonical error code constants (server 16 from `error-codes.json` + client-only codes).
class TkwfErrorCodes {
  // Server codes: alias generated constants (single source: framework
  // ErrorCodeMetadata → error-codes.json → server_error_codes.g.dart).
  static const String authRequired = TkwfServerErrorCodes.authRequired;
  static const String authFailed = TkwfServerErrorCodes.authFailed;
  static const String forbidden = TkwfServerErrorCodes.forbidden;
  static const String notFound = TkwfServerErrorCodes.notFound;
  static const String validationError = TkwfServerErrorCodes.validationError;
  static const String conflict = TkwfServerErrorCodes.conflict;
  static const String domainError = TkwfServerErrorCodes.domainError;
  static const String internalError = TkwfServerErrorCodes.internalError;
  static const String networkError = TkwfServerErrorCodes.networkError;
  static const String domainInitError = TkwfServerErrorCodes.domainInitError;
  static const String systemSetupRequired =
      TkwfServerErrorCodes.systemSetupRequired;
  static const String infrastructureOffline =
      TkwfServerErrorCodes.infrastructureOffline;
  static const String rateLimited = TkwfServerErrorCodes.rateLimited;
  static const String invalidCredentials =
      TkwfServerErrorCodes.invalidCredentials;
  static const String serviceNotConfigured =
      TkwfServerErrorCodes.serviceNotConfigured;
  static const String upstreamServiceError =
      TkwfServerErrorCodes.upstreamServiceError;

  // Client-only codes.
  static const String authExpired = 'AUTH_EXPIRED';
  static const String serverError = 'SERVER_ERROR';
  static const String timeout = 'TIMEOUT';
  static const String cancelled = 'CANCELLED';
  static const String unknown = 'UNKNOWN';
  static const String invalidArgument = 'INVALID_ARGUMENT';
  static const String externalLoginFailed = 'EXTERNAL_LOGIN_FAILED';
  static const String jwtSessionInvalid = 'JWT_SESSION_INVALID';

  /// All server codes exposed by the framework contract (includes clientOnly entries).
  static const List<String> serverCodes = TkwfServerErrorCodes.all;

  /// Server-map-only codes (excludes `clientOnly` entries such as NETWORK_ERROR).
  static const Map<String, String> serverCodeMap =
      TkwfServerErrorCodes.serverCodeMap;

  /// Every client-side known code (server + client-only, deduplicated).
  static const List<String> all = [
    ...TkwfServerErrorCodes.all,
    authExpired,
    serverError,
    timeout,
    cancelled,
    unknown,
    invalidArgument,
    externalLoginFailed,
    jwtSessionInvalid,
  ];
}
