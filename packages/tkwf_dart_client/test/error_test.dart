import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart' as crypto;
import 'package:test/test.dart';
import 'package:tkwf_dart_client/codegen/emit_error_codes.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import 'support/test_helpers.dart';

void main() {
  group('DomainClientError', () {
    test('stores fields and renders toString', () {
      final err = DomainClientError(
        'boom',
        TkwfErrorCodes.domainError,
        httpStatus: 500,
        retryAfterSeconds: 3,
        translationKey: 'Errors.Boom',
        messageArgs: const ['a', 1],
        traceId: 'trace-1',
        details: const {'x': 1},
      );
      expect(err.message, 'boom');
      expect(err.code, TkwfErrorCodes.domainError);
      expect(err.httpStatus, 500);
      expect(err.retryAfterSeconds, 3);
      expect(err.translationKey, 'Errors.Boom');
      expect(err.messageArgs, ['a', 1]);
      expect(err.traceId, 'trace-1');
      expect(err.details, {'x': 1});
      expect(err.toString(), 'DomainClientError(DOMAIN_ERROR): boom');
      expect(err, isA<Exception>());
    });

    test('inherits envelope fields from a DomainClientError cause', () {
      final cause = DomainClientError(
        'inner',
        TkwfErrorCodes.authRequired,
        httpStatus: 401,
        retryAfterSeconds: 7,
        translationKey: 'Errors.Session',
        messageArgs: const ['x'],
        traceId: 'tr-9',
        details: const ['detail'],
      );
      final outer =
          DomainClientError('outer', TkwfErrorCodes.unknown, cause: cause);
      expect(outer.httpStatus, 401);
      expect(outer.retryAfterSeconds, 7);
      expect(outer.translationKey, 'Errors.Session');
      expect(outer.messageArgs, ['x']);
      expect(outer.traceId, 'tr-9');
      expect(outer.details, ['detail']);
      expect(outer.cause, same(cause));
    });

    test('explicit values override inherited cause fields', () {
      final cause = DomainClientError(
        'inner',
        TkwfErrorCodes.unknown,
        httpStatus: 401,
        traceId: 'old',
      );
      final outer = DomainClientError(
        'outer',
        TkwfErrorCodes.unknown,
        cause: cause,
        httpStatus: 500,
        traceId: 'new',
      );
      expect(outer.httpStatus, 500);
      expect(outer.traceId, 'new');
    });

    test('non-DomainClientError cause does not populate envelope', () {
      final outer = DomainClientError(
        'outer',
        TkwfErrorCodes.unknown,
        cause: StateError('plain'),
      );
      expect(outer.httpStatus, isNull);
      expect(outer.retryAfterSeconds, isNull);
      expect(outer.traceId, isNull);
      expect(outer.details, isNull);
    });
  });

  group('toErrorCode', () {
    test('401 distinguishes AUTH_REQUIRED / AUTH_FAILED / INVALID_CREDENTIALS',
        () {
      expect(
        toErrorCode(401, responseBody: '{"errorCode":"AUTH_REQUIRED"}'),
        TkwfErrorCodes.authRequired,
      );
      expect(
        toErrorCode(401, responseBody: '{"errorCode":"AUTH_FAILED"}'),
        TkwfErrorCodes.authFailed,
      );
      expect(
        toErrorCode(401, responseBody: '{"errorCode":"INVALID_CREDENTIALS"}'),
        TkwfErrorCodes.invalidCredentials,
      );
    });

    test('401 defaults to AUTH_EXPIRED and passes open error codes through',
        () {
      expect(toErrorCode(401), TkwfErrorCodes.authExpired);
      expect(toErrorCode(401, responseBody: 'not-json'),
          TkwfErrorCodes.authExpired);
      expect(toErrorCode(401, responseBody: '{}'), TkwfErrorCodes.authExpired);
      expect(
        toErrorCode(401, responseBody: '{"errorCode":"ACCOUNT_LOCKED"}'),
        'ACCOUNT_LOCKED',
      );
    });

    test(
        '400 passes INVALID_ARGUMENT / JWT_SESSION_INVALID / open codes through',
        () {
      expect(
        toErrorCode(400, responseBody: '{"errorCode":"INVALID_ARGUMENT"}'),
        TkwfErrorCodes.invalidArgument,
      );
      expect(
        toErrorCode(400, responseBody: '{"errorCode":"JWT_SESSION_INVALID"}'),
        TkwfErrorCodes.jwtSessionInvalid,
      );
      expect(
        toErrorCode(400, responseBody: '{"errorCode":"TICKET_INVALID"}'),
        'TICKET_INVALID',
      );
      expect(toErrorCode(400), TkwfErrorCodes.unknown);
      expect(toErrorCode(400, responseBody: '{"errorCode":""}'),
          TkwfErrorCodes.unknown);
    });

    test('fixed HTTP status mapping', () {
      expect(toErrorCode(403), TkwfErrorCodes.forbidden);
      expect(toErrorCode(404), TkwfErrorCodes.notFound);
      expect(toErrorCode(409), TkwfErrorCodes.conflict);
      expect(toErrorCode(429), TkwfErrorCodes.rateLimited);
      expect(toErrorCode(408), TkwfErrorCodes.timeout);
      expect(toErrorCode(504), TkwfErrorCodes.timeout);
      expect(toErrorCode(500), TkwfErrorCodes.serverError);
      expect(toErrorCode(503), TkwfErrorCodes.serverError);
      expect(toErrorCode(418), TkwfErrorCodes.unknown);
    });

    test('GraphQL extensions.code maps through serverCodeMap', () {
      expect(
        toErrorCode(200, graphqlErrors: [
          {
            'message': 'x',
            'extensions': {'code': 'DOMAIN_ERROR'},
          }
        ]),
        TkwfErrorCodes.domainError,
      );
      expect(
        toErrorCode(200, graphqlErrors: [
          {
            'message': 'x',
            'extensions': {'code': 'AUTH_FAILED'},
          }
        ]),
        TkwfErrorCodes.authFailed,
        reason: 'AUTH_FAILED must not alias AUTH_EXPIRED',
      );
      expect(
        toErrorCode(200, graphqlErrors: [
          {
            'message': 'x',
            'extensions': {'code': 'SERVICE_NOT_CONFIGURED'},
          }
        ]),
        TkwfErrorCodes.serviceNotConfigured,
      );
      expect(
        toErrorCode(200, graphqlErrors: [
          {
            'message': 'Invalid pagination cursor',
            'extensions': {'code': 'INVALID_ARGUMENT'},
          }
        ]),
        TkwfErrorCodes.invalidArgument,
      );
    });

    test('clientOnly NETWORK_ERROR is not part of the server code map', () {
      expect(TkwfServerErrorCodes.serverCodeMap.containsKey('NETWORK_ERROR'),
          isFalse);
      expect(
          TkwfErrorCodes.serverCodeMap.containsKey('NETWORK_ERROR'), isFalse);
      expect(
        toErrorCode(200, graphqlErrors: [
          {
            'message': 'no keyword here',
            'extensions': {'code': 'NETWORK_ERROR'},
          }
        ]),
        TkwfErrorCodes.unknown,
      );
    });

    test('GraphQL message keyword fallbacks', () {
      expect(
        toErrorCode(200, graphqlErrors: [
          {'message': 'Entity Not Found'}
        ]),
        TkwfErrorCodes.notFound,
      );
      expect(
        toErrorCode(200, graphqlErrors: [
          {'message': 'Access FORBIDDEN'}
        ]),
        TkwfErrorCodes.forbidden,
      );
      expect(
        toErrorCode(200, graphqlErrors: [
          {'message': 'Unauthorized request'}
        ]),
        TkwfErrorCodes.authExpired,
      );
      expect(
        toErrorCode(200, graphqlErrors: [
          {'message': 'Validation failed'}
        ]),
        TkwfErrorCodes.validationError,
      );
      expect(
        toErrorCode(200, graphqlErrors: [
          {'message': 'first unknown'},
          {
            'message': 'second',
            'extensions': {'code': 'CONFLICT'},
          },
        ]),
        TkwfErrorCodes.conflict,
      );
    });

    test('ProblemDetails / open envelope passthrough after status mapping', () {
      expect(
        toErrorCode(422, responseBody: '{"errorCode":"ACCOUNT_FROZEN"}'),
        'ACCOUNT_FROZEN',
      );
      expect(
        toErrorCode(418, responseBody: '{"error":"LEGACY_BUSINESS"}'),
        'LEGACY_BUSINESS',
      );
      expect(
        toErrorCode(400, responseBody: '{"error":"LEGACY_BUSINESS"}'),
        'LEGACY_BUSINESS',
      );
      expect(
          toErrorCode(418, responseBody: 'not-json'), TkwfErrorCodes.unknown);
      expect(toErrorCode(418, responseBody: '[]'), TkwfErrorCodes.unknown);
    });
  });

  group('parseRetryAfterSeconds', () {
    test('body number / numeric string and retryAfter fallback', () {
      expect(parseRetryAfterSeconds(body: {'retryAfterSeconds': 30}), 30);
      expect(parseRetryAfterSeconds(body: {'retryAfterSeconds': ' 15 '}), 15);
      expect(parseRetryAfterSeconds(body: {'retryAfter': '7'}), 7);
      expect(parseRetryAfterSeconds(body: {'retryAfterSeconds': 2.5}), 2.5);
      expect(parseRetryAfterSeconds(body: {'retryAfterSeconds': 0}), 0);
    });

    test('invalid body values are ignored', () {
      expect(parseRetryAfterSeconds(body: {'retryAfterSeconds': -1}), isNull);
      expect(parseRetryAfterSeconds(body: {'retryAfterSeconds': double.nan}),
          isNull);
      expect(
        parseRetryAfterSeconds(body: {'retryAfterSeconds': double.infinity}),
        isNull,
      );
      expect(
          parseRetryAfterSeconds(body: {'retryAfterSeconds': 'abc'}), isNull);
      expect(
          parseRetryAfterSeconds(body: {'retryAfterSeconds': '   '}), isNull);
      expect(
        parseRetryAfterSeconds(
            body: {'retryAfterSeconds': -1, 'retryAfter': 4}),
        4,
      );
    });

    test('Retry-After header seconds and HTTP-date', () {
      expect(parseRetryAfterSeconds(retryAfterHeader: '12'), 12);
      expect(parseRetryAfterSeconds(retryAfterHeader: '0'), 0);
      expect(parseRetryAfterSeconds(retryAfterHeader: '1.5'), 1.5);
      final now = DateTime.utc(2015, 10, 21, 7, 27, 45);
      expect(
        parseRetryAfterSeconds(
          retryAfterHeader: 'Wed, 21 Oct 2015 07:28:00 GMT',
          now: () => now,
        ),
        15,
      );
      expect(
        parseRetryAfterSeconds(
          retryAfterHeader: 'Wednesday, 21-Oct-15 07:28:00 GMT',
          now: () => now,
        ),
        15,
        reason: 'obsolete RFC 850 HTTP-date (matches ts-client Date.parse)',
      );
      expect(
        parseRetryAfterSeconds(
          retryAfterHeader: 'Wed Oct 21 07:28:00 2015',
          now: () => now,
        ),
        15,
        reason: 'obsolete asctime HTTP-date (matches ts-client Date.parse)',
      );
      expect(
        parseRetryAfterSeconds(
          retryAfterHeader: 'Wed, 21 Oct 2015 07:28:00 GMT',
          now: () => DateTime.utc(2015, 10, 21, 7, 30),
        ),
        0,
        reason: 'past HTTP-date clamps to 0',
      );
      expect(
        parseRetryAfterSeconds(
          retryAfterHeader: 'Wed, 21 Oct 2015 07:28:00 GMT',
          now: () => DateTime.utc(2015, 10, 21, 7, 27, 45, 200),
        ),
        15,
        reason: 'remaining fraction is rounded up',
      );
    });

    test('invalid header and body precedence', () {
      expect(parseRetryAfterSeconds(retryAfterHeader: 'nonsense'), isNull);
      expect(parseRetryAfterSeconds(retryAfterHeader: '   '), isNull);
      expect(
        parseRetryAfterSeconds(
          body: {'retryAfterSeconds': 5},
          retryAfterHeader: '60',
        ),
        5,
      );
      expect(
        parseRetryAfterSeconds(
          body: {'retryAfterSeconds': 'bad'},
          retryAfterHeader: '60',
        ),
        60,
      );
      expect(parseRetryAfterSeconds(), isNull);
    });
  });

  group('generated error codes', () {
    test('TkwfErrorCodes covers generated + client-only codes', () {
      expect(TkwfServerErrorCodes.all.length, 17);
      expect(TkwfServerErrorCodes.all, contains(TkwfErrorCodes.networkError));
      expect(TkwfServerErrorCodes.all,
          contains(TkwfErrorCodes.invalidArgument));
      expect(TkwfServerErrorCodes.serverCodeMap.length, 16);
      expect(TkwfServerErrorCodes.serverCodeMap['NETWORK_ERROR'], isNull);
      expect(TkwfErrorCodes.all, containsAll(TkwfServerErrorCodes.all));
      expect(TkwfErrorCodes.all, contains(TkwfErrorCodes.authExpired));
      expect(TkwfErrorCodes.all, contains(TkwfErrorCodes.invalidArgument));
      expect(TkwfErrorCodes.all, contains(TkwfErrorCodes.jwtSessionInvalid));
      expect(TkwfErrorCodes.all.toSet().length, TkwfErrorCodes.all.length);
    });

    test('TkwfErrorCodes server constants alias generated constants', () {
      expect(TkwfErrorCodes.authRequired, TkwfServerErrorCodes.authRequired);
      expect(TkwfErrorCodes.authFailed, TkwfServerErrorCodes.authFailed);
      expect(TkwfErrorCodes.forbidden, TkwfServerErrorCodes.forbidden);
      expect(TkwfErrorCodes.notFound, TkwfServerErrorCodes.notFound);
      expect(
          TkwfErrorCodes.validationError, TkwfServerErrorCodes.validationError);
      expect(TkwfErrorCodes.conflict, TkwfServerErrorCodes.conflict);
      expect(TkwfErrorCodes.domainError, TkwfServerErrorCodes.domainError);
      expect(TkwfErrorCodes.internalError, TkwfServerErrorCodes.internalError);
      expect(TkwfErrorCodes.networkError, TkwfServerErrorCodes.networkError);
      expect(
          TkwfErrorCodes.domainInitError, TkwfServerErrorCodes.domainInitError);
      expect(TkwfErrorCodes.systemSetupRequired,
          TkwfServerErrorCodes.systemSetupRequired);
      expect(TkwfErrorCodes.infrastructureOffline,
          TkwfServerErrorCodes.infrastructureOffline);
      expect(TkwfErrorCodes.rateLimited, TkwfServerErrorCodes.rateLimited);
      expect(TkwfErrorCodes.invalidCredentials,
          TkwfServerErrorCodes.invalidCredentials);
      expect(TkwfErrorCodes.serviceNotConfigured,
          TkwfServerErrorCodes.serviceNotConfigured);
      expect(TkwfErrorCodes.upstreamServiceError,
          TkwfServerErrorCodes.upstreamServiceError);
    });

    test(
        'server_error_codes.g.dart matches contracts/error-codes.json byte-for-byte',
        () {
      final root = findPackageRoot();
      final source = File(
        '${root.path}${Platform.pathSeparator}contracts${Platform.pathSeparator}error-codes.json',
      ).readAsStringSync();
      final artifact = File(
        '${root.path}${Platform.pathSeparator}lib${Platform.pathSeparator}src${Platform.pathSeparator}generated${Platform.pathSeparator}server_error_codes.g.dart',
      );
      final rendered = renderServerErrorCodes(source);
      expect(artifact.readAsStringSync(), rendered);
      final normalizedSource =
          source.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
      final expectedHash = 'sha256:'
          '${crypto.sha256.convert(utf8.encode(normalizedSource))}';
      expect(artifact.readAsStringSync(), contains('sourceHash=$expectedHash'));
      expect(artifact.readAsStringSync(), contains('codeCount=17'));
      expect(
        renderServerErrorCodes(normalizedSource.replaceAll('\n', '\r\n')),
        rendered,
      );
    });
  });
}
