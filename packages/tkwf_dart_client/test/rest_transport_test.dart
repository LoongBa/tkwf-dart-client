import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import 'support/test_helpers.dart';

void main() {
  final file = File(
      '${findFixturesDir().path}${Platform.pathSeparator}rest-vectors.json');
  final fixture = readJsonFile(file);
  final operations = parseTkwfRestOperations(<String, dynamic>{
    'restOperations': fixture['operations'],
  });

  String? headerValue(Map<String, String> headers, String name) {
    final lower = name.toLowerCase();
    for (final entry in headers.entries) {
      if (entry.key.toLowerCase() == lower) return entry.value;
    }
    return null;
  }

  group('shared REST vectors (fixtureVersion 2)', () {
    test('fixtureVersion is 2 and has all cases', () {
      expect(fixture['fixtureVersion'], 2);
      expect((fixture['cases'] as List).length, greaterThan(30));
    });

    for (final raw in fixture['cases'] as List) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () async {
        http.Request? captured;
        final transport = TkwfRestTransport(TkwfRestTransportOptions(
          url: 'http://localhost:5000',
          restOperations: operations,
          restPrefixDiagnostics: 'off',
          pathPrefix: vector['pathPrefix'] as String? ?? '/api',
          urlMap: (vector['restUrlMap'] as Map?)?.cast<String, String>(),
          restModulePrefixes:
              (vector['restModulePrefixes'] as Map?)?.cast<String, String>(),
          httpClient: MockClient((request) async {
            captured = request;
            return http.Response('{"ok":true}', 200);
          }),
        ));
        final request = TkwfRequest(
          field: vector['field'] as String,
          kind: vector['type'] == 'query'
              ? TkwfOperationKind.query
              : TkwfOperationKind.mutation,
          variables: (vector['variables'] as Map?)?.cast<String, dynamic>(),
          selection: vector['selection'] as String?,
        );
        if (vector['expectError'] != null) {
          await expectLater(
            transport.execute(request),
            throwsA(isA<DomainClientError>().having(
                (e) => e.code, 'code', vector['expectError'] as String)),
          );
          expect(captured, isNull);
          return;
        }
        await transport.execute(request);
        expect(captured, isNotNull);
        // Dart Uri canonicalizes '{'/'}' to percent-encoding at the HTTP boundary;
        // compare after the same URI parse so shared vectors stay cross-end aligned.
        expect(
          captured!.url.toString(),
          Uri.parse('http://localhost:5000${vector['expectUrl']}').toString(),
        );
        expect(captured!.method, vector['expectMethod']);
        final expectBody = vector['expectBody'] as String?;
        expect(captured!.body, expectBody ?? '');
        expect(headerValue(captured!.headers, 'Content-Type'),
            vector['expectContentType']);
      });
    }
  });

  group('prefix drift diagnostics (C-1b)', () {
    test('shared prefixDiagnostics cases match four-end comparator', () {
      final section = fixture['prefixDiagnostics'] as Map<String, dynamic>;
      final manifest = TkwfRestRoutingManifest.tryParse(section['manifest'])!;
      for (final raw in section['cases'] as List) {
        final vector = raw as Map<String, dynamic>;
        final subset = <String, TkwfRestOperationMeta>{};
        for (final field in vector['fields'] as List) {
          subset[field as String] = operations[field]!;
        }
        final drifts = diffRestRouting(
          manifest: manifest,
          pathPrefix: vector['pathPrefix'] as String?,
          restModulePrefixes:
              (vector['restModulePrefixes'] as Map?)?.cast<String, String>(),
          operations: subset,
        );
        expect(drifts.map((d) => d.toJson()).toList(), vector['expectDrifts'],
            reason: vector['name'] as String);
      }
    });

    test('manifest no-drift: single-flight manifest fetch + continue',
        () async {
      final manifest =
          (fixture['prefixDiagnostics'] as Map<String, dynamic>)['manifest'];
      final calls = <String>[];
      final transport = TkwfRestTransport(TkwfRestTransportOptions(
        url: 'http://localhost:5000',
        restOperations: operations,
        restModulePrefixes: const {'StoreInfo': 'store'},
        httpClient: MockClient((request) async {
          calls.add(request.url.toString());
          if (request.url.path == '/_tk/rest-routing') {
            return http.Response(jsonEncode(manifest), 200);
          }
          return http.Response('{"ok":true}', 200);
        }),
      ));
      await transport.execute(const TkwfRequest(
          field: 'listStores', kind: TkwfOperationKind.query));
      await transport.execute(const TkwfRequest(
          field: 'listStores', kind: TkwfOperationKind.query));
      expect(calls.length, 3);
      expect(calls.first, 'http://localhost:5000/_tk/rest-routing');
      expect(calls.where((c) => c.endsWith('/_tk/rest-routing')).length, 1);
    });

    test('warn drift invokes callback and still sends business request',
        () async {
      final manifest =
          (fixture['prefixDiagnostics'] as Map<String, dynamic>)['manifest'];
      final calls = <String>[];
      final seen = <TkwfRestPrefixDrift>[];
      final transport = TkwfRestTransport(TkwfRestTransportOptions(
        url: 'http://localhost:5000',
        restOperations: operations,
        restModulePrefixes: const {'StoreInfo': 'merchant'},
        onRestPrefixDrift: seen.addAll,
        httpClient: MockClient((request) async {
          calls.add(request.url.path);
          if (request.url.path == '/_tk/rest-routing') {
            return http.Response(jsonEncode(manifest), 200);
          }
          return http.Response('{"ok":true}', 200);
        }),
      ));
      await transport.execute(const TkwfRequest(
          field: 'listStores', kind: TkwfOperationKind.query));
      expect(seen.length, 1);
      expect(seen.first.kind, 'modulePrefix');
      expect(seen.first.moduleKey, 'StoreInfo');
      expect(calls.length, 2);
    });

    test('strict drift throws before business request', () async {
      final manifest =
          (fixture['prefixDiagnostics'] as Map<String, dynamic>)['manifest'];
      final calls = <String>[];
      final transport = TkwfRestTransport(TkwfRestTransportOptions(
        url: 'http://localhost:5000',
        restOperations: operations,
        pathPrefix: '/v2',
        restPrefixDiagnostics: 'strict',
        httpClient: MockClient((request) async {
          calls.add(request.url.path);
          return http.Response(jsonEncode(manifest), 200);
        }),
      ));
      await expectLater(
        transport.execute(
            const TkwfRequest(field: 'users', kind: TkwfOperationKind.query)),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)),
      );
      expect(calls, ['/_tk/rest-routing']);
    });

    test('manifest unavailable: warn fails open, strict throws', () async {
      final warnCalls = <String>[];
      final warnTransport = TkwfRestTransport(TkwfRestTransportOptions(
        url: 'http://localhost:5000',
        restOperations: operations,
        httpClient: MockClient((request) async {
          warnCalls.add(request.url.path);
          if (request.url.path == '/_tk/rest-routing') {
            return http.Response('not found', 404);
          }
          return http.Response('{"ok":true}', 200);
        }),
      ));
      final result = await warnTransport.execute(
          const TkwfRequest(field: 'users', kind: TkwfOperationKind.query));
      expect(result, {'ok': true});
      expect(warnCalls.length, 2);

      final strictTransport = TkwfRestTransport(TkwfRestTransportOptions(
        url: 'http://localhost:5000',
        restOperations: operations,
        restPrefixDiagnostics: 'strict',
        httpClient: MockClient((_) async => http.Response('not found', 404)),
      ));
      await expectLater(
        strictTransport.execute(
            const TkwfRequest(field: 'users', kind: TkwfOperationKind.query)),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)),
      );
    });
  });

  group('uploadFile unified CallOptions (C-1)', () {
    test(
        'multipart request carries file/fields + CallOptions tenant/sign/headers',
        () async {
      http.Request? captured;
      final seenSignBody = <String?>[];
      final transport = TkwfRestTransport(TkwfRestTransportOptions(
        url: 'http://localhost:5000',
        restPrefixDiagnostics: 'off',
        tenantId: 'host-tenant',
        signHandler: (ctx) {
          seenSignBody.add(ctx.body);
          return {'X-Sign': '${ctx.headers['X-Tenant-Id']}|ok'};
        },
        httpClient: MockClient((request) async {
          captured = request;
          return http.Response('{"url":"cdn"}', 200);
        }),
      ));
      final decoded = await transport.uploadFile<Map<String, dynamic>>(
        'merchant/upload',
        const TkwfUploadFile(
          filename: 'a.txt',
          bytes: [104, 105],
          contentType: 'text/plain',
        ),
        fieldName: 'file',
        extraFields: const {'userId': '42'},
        sessionKey: 'sess-upload',
        options: const TkwfCallOptions(
          timeoutMs: 5000,
          tenantId: TenantSpecific('call-tenant'),
          idempotencyKey: 'idem-1',
        ),
      );
      expect(decoded, {'url': 'cdn'});
      expect(captured, isNotNull);
      expect(captured!.method, 'POST');
      expect(captured!.url.toString(),
          'http://localhost:5000/api/merchant/upload');
      final contentType = headerValue(captured!.headers, 'Content-Type')!;
      expect(contentType, startsWith('multipart/form-data; boundary='));
      expect(headerValue(captured!.headers, 'X-Session-Key'), 'sess-upload');
      final bodyText = utf8.decode(captured!.bodyBytes);
      expect(bodyText, contains('name="file"; filename="a.txt"'));
      expect(bodyText, contains('Content-Type: text/plain'));
      expect(bodyText, contains('name="userId"\r\n\r\n42'));
      expect(bodyText, contains('hi'));
      expect(headerValue(captured!.headers, 'X-Tenant-Id'), 'call-tenant');
      expect(headerValue(captured!.headers, 'X-Sign'), 'call-tenant|ok');
      expect(seenSignBody, [null]);
    });

    test('pre-cancelled CallOptions fails CANCELLED without HTTP', () async {
      var httpCalls = 0;
      final transport = TkwfRestTransport(TkwfRestTransportOptions(
        url: 'http://localhost:5000',
        restPrefixDiagnostics: 'off',
        httpClient: MockClient((_) async {
          httpCalls++;
          return http.Response('{}', 200);
        }),
      ));
      final token = TkwfCancelToken();
      token.cancel('stop');
      await expectLater(
        transport.uploadFile(
          'merchant/upload',
          const TkwfUploadFile(filename: 'a.txt', bytes: [1]),
          options: TkwfCallOptions(cancelToken: token),
        ),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.cancelled)),
      );
      expect(httpCalls, 0);
    });

    test('REST events header side channel decoded on REST execute', () async {
      final event = {
        'name': 'OrderCreated',
        'type': 'T.Events.OrderCreatedEvent',
        'data': {'id': 1},
        'timestamp': '2026-08-26T12:00:00Z',
      };
      final encoded = base64Url
          .encode(utf8.encode(jsonEncode({
            'events': [event]
          })))
          .replaceAll('=', '');
      final transport = TkwfRestTransport(TkwfRestTransportOptions(
        url: 'http://localhost:5000',
        restPrefixDiagnostics: 'off',
        restOperations: operations,
        httpClient: MockClient((_) async => http.Response(
              '{"ok":true}',
              200,
              headers: {'X-TKWF-Events': encoded},
            )),
      ));
      List<RpcEventData>? seen;
      final transportWithHook = TkwfRestTransport(TkwfRestTransportOptions(
        url: 'http://localhost:5000',
        restPrefixDiagnostics: 'off',
        restOperations: operations,
        onResponse: (res) => seen = res.events,
        httpClient: MockClient((_) async => http.Response(
              '{"ok":true}',
              200,
              headers: {'X-TKWF-Events': encoded},
            )),
      ));
      await transport.execute(
          const TkwfRequest(field: 'ping', kind: TkwfOperationKind.query));
      await transportWithHook.execute(
          const TkwfRequest(field: 'ping', kind: TkwfOperationKind.query));
      expect(seen, isNotNull);
      expect(seen!.single.name, 'OrderCreated');
    });
  });
}
