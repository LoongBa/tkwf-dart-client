import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import 'support/test_helpers.dart';

Map<String, dynamic> _loadVectors() {
  final file = File(
    '${findFixturesDir().path}${Platform.pathSeparator}cross-sdk-vectors.json',
  );
  return readJsonFile(file);
}

Map<String, dynamic> _errorSnapshot(DomainClientError error) {
  final snapshot = <String, dynamic>{
    'kind': 'error',
    'code': error.code,
  };
  final status = error.httpStatus;
  if (status != null) snapshot['httpStatus'] = status;
  final retryAfter = error.retryAfterSeconds;
  if (retryAfter != null) {
    snapshot['retryAfterSeconds'] = retryAfter == retryAfter.roundToDouble()
        ? retryAfter.toInt()
        : retryAfter;
  }
  final translationKey = error.translationKey;
  if (translationKey != null) snapshot['translationKey'] = translationKey;
  final messageArgs = error.messageArgs;
  if (messageArgs != null) snapshot['messageArgs'] = messageArgs;
  final traceId = error.traceId;
  if (traceId != null) snapshot['traceId'] = traceId;
  return snapshot;
}

Map<String, dynamic> _eventSnapshot(RpcEventData event) {
  final snapshot = <String, dynamic>{
    'name': event.name,
    'type': event.type,
    'data': event.data,
    'timestamp': event.timestamp,
  };
  if (event.triggeredBy != null) snapshot['triggeredBy'] = event.triggeredBy;
  if (event.correlationId != null) {
    snapshot['correlationId'] = event.correlationId;
  }
  return snapshot;
}

class _FixtureEntity {
  _FixtureEntity(this.id, this.userName);
  final int id;
  final String userName;
}

_FixtureEntity _decodeFixtureEntity(Object? node) {
  final map = tkwfDecodeMap(node, 'node');
  return _FixtureEntity(
    tkwfDecodeInt(map['id'], 'node.id'),
    tkwfDecodeString(map['userName'], 'node.userName'),
  );
}

class _FixtureQb extends QueryBuilderBase<_FixtureEntity> {
  _FixtureQb(super.context, String resolverField, List<String> defaults)
      : super(
          resolverField: resolverField,
          defaultFields: defaults,
          decodeEntity: _decodeFixtureEntity,
        );

  @override
  QueryBuilderBase<_FixtureEntity> newInstance() =>
      _FixtureQb(context, resolverField, defaultFields);
}

class _FixtureDelegate implements TkwfContextDelegate {
  _FixtureDelegate(this.transport);

  @override
  TkwfTransport transport;

  @override
  ({String? sessionKey, String? bearerToken}) resolveAuth() =>
      (sessionKey: null, bearerToken: null);

  @override
  Future<void> dispatchError(Object error) async {}
}

Map<String, dynamic> _filterForStep(Map<String, dynamic> step) {
  final field = step['field'] as String;
  final operator = step['operator'] as String;
  final hasValue = step.containsKey('value');
  final value = hasValue ? step['value'] : null;
  // Mirror the typed operator DSL: isNull/isNotNull/isFalse/isTrue compile to
  // eq/neq with null/bool literals in both SDKs.
  final compiledOperator = switch (operator) {
    'isNull' || 'isFalse' || 'isTrue' => 'eq',
    'isNotNull' => 'neq',
    _ => operator,
  };
  final compiledValue = switch (operator) {
    'isNull' || 'isNotNull' => null,
    'isFalse' => false,
    'isTrue' => true,
    _ => value,
  };
  return <String, dynamic>{
    field: <String, dynamic>{compiledOperator: compiledValue},
  };
}

void main() {
  final vectors = _loadVectors();

  group('cross-sdk fixture: version', () {
    test('fixtureVersion is 2', () {
      expect(vectors['fixtureVersion'], 2);
    });
  });

  group('cross-sdk fixture: errorMappings', () {
    for (final raw in vectors['errorMappings'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () {
        final status = vector['status'] as int;
        final body = vector['responseBody'] as String?;
        final errors = vector['graphqlErrors'] as List<dynamic>?;
        expect(
          toErrorCode(status, graphqlErrors: errors, responseBody: body),
          vector['expected'] as String,
        );
      });
    }
  });

  group('cross-sdk fixture: events', () {
    final events = vectors['events'] as Map<String, dynamic>;
    for (final raw in events['parseCases'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () {
        final parsed = parseRpcEventEnvelope(vector['raw']);
        expect(parsed.map(_eventSnapshot).toList(), vector['expected']);
      });
    }
    for (final raw in events['busCases'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () {
        final parsed = parseRpcEventEnvelope(<String, dynamic>{
          'events': vector['events'],
        });
        final bus = TkwfEventBus();
        var throwingCalls = 0;
        var recordingCalls = 0;
        final unsubscribeThrowing = bus.on(vector['eventName'] as String, (_) {
          throwingCalls++;
          throw StateError('expected handler failure');
        });
        final unsubscribeRecording = bus.on(vector['eventName'] as String, (_) {
          recordingCalls++;
        });
        for (final event in parsed) {
          bus.emit(event);
        }
        expect(
          <String, int>{
            'throwingCalls': throwingCalls,
            'recordingCalls': recordingCalls,
          },
          <String, int>{
            'throwingCalls': vector['expectedThrowingCalls'] as int,
            'recordingCalls': vector['expectedRecordingCalls'] as int,
          },
        );
        unsubscribeThrowing();
        unsubscribeRecording();
        for (final event in parsed) {
          bus.emit(event);
        }
        expect(
          <String, int>{
            'throwingCalls': throwingCalls,
            'recordingCalls': recordingCalls,
          },
          <String, int>{
            'throwingCalls': vector['expectedThrowingCalls'] as int,
            'recordingCalls': vector['expectedRecordingCalls'] as int,
          },
        );
      });
    }
  });

  group('cross-sdk fixture: retry', () {
    for (final raw in vectors['retry'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () {
        final error = DomainClientError(
          'fixture',
          vector['code'] as String,
        );
        final kind = vector['kind'] == 'mutation'
            ? TkwfOperationKind.mutation
            : TkwfOperationKind.query;
        final variables = vector['variables'] as Map<String, dynamic>?;
        final ctx = RequestContext(
          field: 'fixture',
          type: kind,
          variables: variables,
          timestamp: '',
        );
        expect(
          BaseHttpTransport.isOperationRetryable(
            error,
            ctx,
            vector['retryMutations'] as bool,
          ),
          vector['expected'] as bool,
        );
      });
    }
  });

  group('cross-sdk fixture: transport', () {
    final retry = const TkwfRetryConfig(
      maxAttempts: 1,
      baseDelaySeconds: 0,
      maxDelaySeconds: 0,
      jitter: false,
    );

    for (final raw in vectors['transport'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () async {
        final operation = vector['operation'] as Map<String, dynamic>;
        final expectedDocument = vector['expectedDocument'] as String;
        final networkError = vector['networkError'] == true;
        final response = vector['response'] as Map<String, dynamic>?;
        final requestBodies = <Map<String, dynamic>>[];

        final client = MockClient((request) async {
          expect(request.method, 'POST');
          final payload = jsonDecode(utf8.decode(request.bodyBytes))
              as Map<String, dynamic>;
          requestBodies.add(payload);
          expect(payload['query'], expectedDocument);
          if (networkError) {
            throw http.ClientException('connection refused', request.url);
          }
          final responseMap = response!;
          final headers = <String, String>{
            for (final entry
                in (responseMap['headers'] as Map<String, dynamic>? ?? {})
                    .entries)
              entry.key: entry.value as String,
          };
          return http.Response.bytes(
            utf8.encode(responseMap['body'] as String),
            responseMap['status'] as int,
            headers: headers,
          );
        });

        final transport = GraphQLTransport(TransportOptions(
          url: 'http://localhost/graphql',
          httpClient: client,
          retry: retry,
        ));

        final variables = operation['variables'] as Map<String, dynamic>?;
        final kind = operation['kind'] == 'mutation'
            ? TkwfOperationKind.mutation
            : TkwfOperationKind.query;
        final request = TkwfRequest(
          field: operation['field'] as String,
          kind: kind,
          variables: variables,
          selection: operation['selection'] as String?,
        );

        final expected = vector['expected'] as Map<String, dynamic>;
        Map<String, dynamic> actual;
        try {
          final body = await transport.execute(request);
          actual = <String, dynamic>{
            'kind': 'success',
            'data': body['data'],
          };
        } on DomainClientError catch (error) {
          actual = _errorSnapshot(error);
        }

        expect(actual, expected);
        expect(requestBodies, hasLength(1));
        if (variables != null) {
          expect(requestBodies.single['variables'], variables);
        }
        await transport.close();
      });
    }
  });

  group('cross-sdk fixture: queryBuilder', () {
    final qbConfig = vectors['queryBuilder'] as Map<String, dynamic>;
    final resolverField = qbConfig['resolverField'] as String;
    final defaults =
        (qbConfig['defaultFields'] as List<dynamic>).cast<String>().toList();

    for (final raw in qbConfig['cases'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () async {
        final documents = <String>[];
        final pageResponse = vector['pageResponse'] as Map<String, dynamic>?;
        final transport = TkwfMockTransport((request) async {
          final query = request.variables?['query'];
          if (query is String) documents.add(query);
          // 响应按请求 selection 回填：query 未选 pageInfo 时不得凭空返回 pageInfo。
          final response = pageResponse == null
              ? <String, dynamic>{}
              : Map<String, dynamic>.from(pageResponse);
          if (pageResponse != null &&
              (query is! String || !query.contains('pageInfo'))) {
            response.remove('pageInfo');
          }
          return <String, dynamic>{
            'data': <String, dynamic>{
              'mockEntity': response,
            },
          };
        });
        final delegate = _FixtureDelegate(transport);
        final builder =
            _FixtureQb(TkwfContext(delegate), resolverField, defaults);
        final steps =
            (vector['steps'] as List<dynamic>).cast<Map<String, dynamic>>();
        final expectedError = vector['expectedError'] as Map<String, dynamic>?;

        if (expectedError != null) {
          DomainClientError? caught;
          try {
            for (final step in steps) {
              final op = step['op'] as String;
              if (op == 'page') {
                builder.applyPage(
                  step['number'] as int,
                  step['size'] as int,
                );
              } else {
                fail('Unsupported error-path step: $op');
              }
            }
          } on DomainClientError catch (error) {
            caught = error;
          }
          expect(caught, isNotNull);
          expect(caught!.code, expectedError['code']);
          return;
        }

        TkwfPagedResponse<_FixtureEntity>? firstPage;
        for (final step in steps) {
          final op = step['op'] as String;
          switch (op) {
            case 'where':
              builder.addPredicateFilter(_filterForStep(step));
            case 'orderBy':
              builder.applyOrderByField(
                step['field'] as String,
                step['direction'] as String,
              );
            case 'thenBy':
              builder.applyThenByField(
                step['field'] as String,
                step['direction'] as String,
              );
            case 'select':
              builder.setSelectedFields(
                (step['fields'] as List<dynamic>).cast<String>(),
              );
            case 'page':
              builder.applyPage(step['number'] as int, step['size'] as int);
            case 'take':
              builder.applyTake(step['count'] as int);
            case 'nextPage':
              builder.advancePage(step['size'] as int?);
            case 'toPage':
              final page = await builder.executePage();
              firstPage ??= page;
            default:
              fail('Unsupported fixture step: $op');
          }
        }

        final expectedDocuments = vector['expectedDocuments'] as List<dynamic>?;
        if (expectedDocuments != null) {
          expect(documents, expectedDocuments.cast<String>());
          final expectedFirst =
              vector['expectedFirstPage'] as Map<String, dynamic>;
          expect(firstPage, isNotNull);
          expect(firstPage!.pageNumber, expectedFirst['pageNumber']);
          expect(firstPage.pageSize, expectedFirst['pageSize']);
          expect(firstPage.totalCount, expectedFirst['totalCount']);
          expect(firstPage.items.length, expectedFirst['itemCount']);
          expect(firstPage.pageInfo?.endCursor, expectedFirst['endCursor']);
          expect(firstPage.pageInfo?.hasNextPage, expectedFirst['hasNextPage']);
          return;
        }

        final expectedDocument = vector['expectedDocument'] as String?;
        if (expectedDocument != null) {
          expect(builder.compileGraphQL(), expectedDocument);
        }
        final expectedCount = vector['expectedCountDocument'] as String?;
        if (expectedCount != null) {
          expect(builder.compileGraphQLCountMode(), expectedCount);
        }
        expect(documents, isEmpty);
      });
    }
  });
}
