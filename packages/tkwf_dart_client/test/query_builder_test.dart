import 'package:test/test.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

class MockEntity {
  MockEntity(this.id, this.userName);

  final int id;
  final String userName;

  @override
  String toString() => 'MockEntity($id, $userName)';
}

MockEntity _decodeMockEntity(Object? node) {
  final map = tkwfDecodeMap(node, 'node');
  return MockEntity(
    tkwfDecodeInt(map['id'], 'node.id'),
    tkwfDecodeString(map['userName'], 'node.userName'),
  );
}

class _MockQb extends QueryBuilderBase<MockEntity> {
  _MockQb(super.context)
      : super(
          resolverField: 'mockEntities',
          defaultFields: const ['id', 'userName'],
          decodeEntity: _decodeMockEntity,
        );

  @override
  QueryBuilderBase<MockEntity> newInstance() => _MockQb(context);

  String get gql => compileGraphQL();

  String get countGql => compileGraphQLCountMode();
}

class _MockFields {
  late final NumberFieldOperators<_MockFields> id =
      NumberFieldOperators<_MockFields>('id', this);
  late final StringFieldOperators<_MockFields> userName =
      StringFieldOperators<_MockFields>('userName', this);
}

class _TestDelegate implements TkwfContextDelegate {
  _TestDelegate(this.transport);

  @override
  TkwfTransport transport;
  String? sessionKey;
  String? bearerToken;
  final List<Object> dispatchedErrors = [];

  @override
  ({String? sessionKey, String? bearerToken}) resolveAuth() =>
      (sessionKey: sessionKey, bearerToken: bearerToken);

  @override
  Future<void> dispatchError(Object error) async {
    dispatchedErrors.add(error);
  }
}

class _RawHarness {
  _RawHarness();

  final List<TkwfRequest> requests = [];
  final List<String> documents = [];
  Object? Function(TkwfRequest request)? responder;

  late final TkwfMockTransport transport = TkwfMockTransport((request) async {
    requests.add(request);
    final query = request.variables?['query'];
    if (query is String) documents.add(query);
    final result = responder?.call(request);
    return result is Map<String, dynamic>
        ? result
        : <String, dynamic>{'data': <String, dynamic>{}};
  });

  late final _TestDelegate delegate = _TestDelegate(transport);
  late final TkwfContext context = TkwfContext(delegate);
  late final _MockQb builder = _MockQb(context);
}

Map<String, dynamic> _pageResponse({
  List<Map<String, dynamic>>? nodes,
  int totalCount = 0,
  String? endCursor,
  bool hasNextPage = false,
}) {
  return {
    'data': {
      'mockEntities': {
        'totalCount': totalCount,
        if (nodes != null)
          'nodes': nodes.map((n) => <String, dynamic>{...n}).toList(),
        'pageInfo': {
          'endCursor': endCursor,
          'hasNextPage': hasNextPage,
        },
      }
    }
  };
}

void main() {
  group('QueryBuilder compileGraphQL', () {
    test('default document', () {
      final harness = _RawHarness();
      expect(
        harness.builder.gql,
        'query { mockEntities(first: 100) { totalCount nodes { id userName } '
        'pageInfo { endCursor hasNextPage } } }',
      );
      expect(harness.builder.defaultFields, ['id', 'userName']);
      expect(harness.builder.pageNumber, 1);
      expect(harness.builder.pageSize, 100);
    });

    test('single and multiple filters compile where clauses', () {
      final harness = _RawHarness();
      final builder = harness.builder;
      builder.addPredicateFilter({
        'status': {'eq': 'ACTIVE'}
      });
      expect(
        builder.gql,
        'query { mockEntities(first: 100 where: { status: { eq: "ACTIVE" } }) '
        '{ totalCount nodes { id userName } pageInfo { endCursor hasNextPage } } }',
      );

      builder.addPredicateFilter({
        'name': {'contains': 'a"b'}
      });
      expect(
        builder.gql,
        'query { mockEntities(first: 100 where: { and: ['
        '{ status: { eq: "ACTIVE" } }, '
        '{ name: { contains: "a\\"b" } }] }) '
        '{ totalCount nodes { id userName } pageInfo { endCursor hasNextPage } } }',
      );
      expect(
          builder.countGql,
          'query { mockEntities(first: 1 where: { and: [{ status: { eq: "ACTIVE" } }, '
          '{ name: { contains: "a\\"b" } }] }) { totalCount } }');
    });

    test('filters support nested maps, lists and scalar formatting', () {
      final harness = _RawHarness();
      final builder = harness.builder;
      builder.addPredicateFilter({
        'or': [
          {
            'amount': {'gt': 10}
          },
          {
            'code': {
              'in': ['a', 'b']
            }
          },
          {
            'flag': {'eq': true}
          },
        ],
        'nested': {'eq': null},
        'date': {'gte': DateTime.utc(2026, 1, 2, 3, 4, 5)},
      });
      expect(
        builder.gql,
        contains(
          'where: { or: [{ amount: { gt: 10 } }, { code: { in: ["a", "b"] } }, '
          '{ flag: { eq: true } }], nested: { eq: null }, '
          'date: { gte: "2026-01-02T03:04:05.000Z" } }',
        ),
      );
    });

    test('formatScalar rejects NaN, Infinity and negative zero', () {
      expect(QueryBuilderBase.formatScalar(null), 'null');
      expect(QueryBuilderBase.formatScalar('x'), '"x"');
      expect(QueryBuilderBase.formatScalar(true), 'true');
      expect(QueryBuilderBase.formatScalar(false), 'false');
      expect(QueryBuilderBase.formatScalar(3), '3');
      expect(QueryBuilderBase.formatScalar(2.5), '2.5');
      expect(QueryBuilderBase.formatScalar(0), '0');
      expect(
        QueryBuilderBase.formatScalar(DateTime.utc(2020, 1, 1)),
        '"2020-01-01T00:00:00.000Z"',
      );
      expect(
        QueryBuilderBase.formatScalar(
          DateTime.parse('2020-01-01T08:00:00+08:00'),
        ),
        '"2020-01-01T00:00:00.000Z"',
      );
      for (final bad in <num>[
        double.nan,
        double.infinity,
        double.negativeInfinity,
        -0.0
      ]) {
        expect(
          () => QueryBuilderBase.formatScalar(bad),
          throwsA(
            isA<DomainClientError>()
                .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
                .having(
                  (e) => e.message,
                  'message',
                  contains('NaN, Infinity, and -0'),
                ),
          ),
        );
      }
    });

    test('sort and selection compile order/selected field clauses', () {
      final harness = _RawHarness();
      final builder = harness.builder;
      builder.applyOrderByField('userName', 'asc');
      builder.applyThenByField('id', 'DESC');
      builder.setSelectedFields(['id', 'userName']);
      expect(
        builder.gql,
        'query { mockEntities(first: 100 order: { userName: ASC id: DESC }) '
        '{ totalCount nodes { id userName } pageInfo { endCursor hasNextPage } } }',
      );
      builder.setSort('id');
      expect(builder.gql, contains('order: { id: ASC }'));

      expect(
        () => builder.applyOrderByField('id', 'sideways'),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message', contains('sideways'))),
      );
    });

    test('applyPage/applyTake clamp values and require cursors for >1', () {
      final harness = _RawHarness();
      final builder = harness.builder;
      builder.applyPage(0, 0);
      expect(builder.pageNumber, 1);
      expect(builder.pageSize, 1);
      builder.applyPage(1, 500);
      expect(builder.pageSize, 100);
      builder.applyTake(0);
      expect(builder.pageSize, 1);
      builder.applyTake(999);
      expect(builder.pageSize, 100);

      expect(
        () => builder.applyPage(3),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message', contains('page(3)'))),
      );
      expect(builder.pageNumber, 1);
    });
  });

  group('QueryBuilder pagination and cursor cache', () {
    test('page flow compiles after cursor/pageInfo and caches cursors',
        () async {
      final harness = _RawHarness();
      final builder = harness.builder;
      final responses = <Map<String, dynamic>>[
        _pageResponse(
          nodes: [
            {'id': 1, 'userName': 'a'}
          ],
          totalCount: 5,
          endCursor: 'c1',
          hasNextPage: true,
        ),
        _pageResponse(
          nodes: [
            {'id': 2, 'userName': 'b'}
          ],
          totalCount: 5,
          endCursor: 'c2',
          hasNextPage: true,
        ),
        _pageResponse(
          nodes: [
            {'id': 3, 'userName': 'c'}
          ],
          totalCount: 5,
          endCursor: 'c3',
          hasNextPage: false,
        ),
      ];
      var index = 0;
      harness.responder = (request) {
        final response = responses[index++];
        final query = (request.variables?['query'] as String?) ?? '';
        // 响应按请求 selection 回填：query 未选 pageInfo 时不得凭空返回 pageInfo。
        if (!query.contains('pageInfo')) {
          final data = response['data'] as Map<String, dynamic>;
          final entity = data['mockEntities'] as Map<String, dynamic>;
          entity.remove('pageInfo');
        }
        return response;
      };

      final page1 = await builder.executePage();
      expect(harness.documents.last,
          contains('pageInfo { endCursor hasNextPage }'));
      expect(page1.pageNumber, 1);
      expect(page1.pageSize, 100);
      expect(page1.totalCount, 5);
      expect(page1.items.map((e) => e.id), [1]);
      expect(page1.pageInfo!.endCursor, 'c1');
      expect(page1.pageInfo!.hasNextPage, isTrue);
      expect(harness.documents.last, isNot(contains('after:')));

      builder.advancePage(20);
      expect(builder.pageNumber, 2);
      expect(builder.pageSize, 20);
      final page2 = await builder.executePage();
      expect(page2.pageNumber, 2);
      expect(page2.items.map((e) => e.id), [2]);
      expect(
        harness.documents.last,
        'query { mockEntities(first: 20, after: "c1") { totalCount '
        'nodes { id userName } pageInfo { endCursor hasNextPage } } }',
      );

      builder.advancePage();
      expect(builder.pageNumber, 3);
      final page3 = await builder.executePage();
      expect(page3.items.map((e) => e.id), [3]);
      expect(harness.documents.last, contains('after: "c2"'));

      builder.retreatPage(10);
      expect(builder.pageNumber, 2);
      expect(builder.pageSize, 10);
      expect(builder.gql, contains('after: "c1"'));

      builder.retreatPage();
      expect(builder.pageNumber, 1);
      expect(builder.gql, isNot(contains('after:')));
      expect(builder.gql, contains('pageInfo { endCursor hasNextPage }'));

      builder.applyPage(2, 15);
      expect(builder.gql, contains('first: 15'));
      expect(builder.gql, contains('after: "c1"'));

      // Fresh builder cannot jump to page > 1.
      final fresh = _MockQb(harness.context);
      expect(
        () => fresh.applyPage(2),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)),
      );
    });

    test('filter/sort/select mutations invalidate cursors', () async {
      final harness = _RawHarness();
      harness.responder = (_) => _pageResponse(
            nodes: [
              {'id': 1, 'userName': 'a'}
            ],
            endCursor: 'c1',
            hasNextPage: true,
          );

      Future<void> prime(_MockQb builder) async {
        await builder.executePage();
        builder.advancePage();
        expect(builder.gql, contains('after: "c1"'));
      }

      for (final mutate in <void Function(_MockQb)>[
        (b) => b.addPredicateFilter({
              'id': {'eq': 1}
            }),
        (b) => b.setSort('id'),
        (b) => b.addSort('userName'),
        (b) => b.setSelectedFields(['id']),
      ]) {
        final builder = _MockQb(harness.context);
        await prime(builder);
        mutate(builder);
        expect(builder.gql, isNot(contains('after:')));
        expect(builder.gql, contains('pageInfo { endCursor hasNextPage }'));
        // cursor cache was cleared: jumping to page N+1 fails.
        expect(
          () => builder.applyPage(builder.pageNumber),
          throwsA(isA<DomainClientError>()),
          reason: 'cursor cache must be empty after invalidation',
        );
      }
    });

    test('executePage allows missing nodes and tolerates missing pageInfo',
        () async {
      final harness = _RawHarness();
      harness.responder = (_) => {
            'data': {
              'mockEntities': {'totalCount': 0}
            }
          };
      final result = await harness.builder.executePage();
      expect(result.nodes, isNull);
      expect(result.items, isEmpty);
      expect(result.totalCount, 0);
      expect(result.pageInfo, isNull);
      // ADR152 G18: 缺 pageInfo 无游标，nextPage 必须 fail-loud 且不推进页号。
      expect(
        () => harness.builder.advancePage(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having(
                (e) => e.message, 'message', contains('nextPage() 缺少上一页游标'))),
      );
      expect(harness.builder.pageNumber, 1);
      final fresh = _MockQb(harness.context);
      expect(
        () => fresh.advancePage(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)),
      );
      expect(fresh.pageNumber, 1);
    });

    test('executePage fails loud on malformed resolver payloads', () async {
      final nullHarness = _RawHarness();
      nullHarness.responder = (_) => {
            'data': {'mockEntities': null}
          };
      await expectLater(
        nullHarness.builder.executePage(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message', contains('mockEntities'))),
      );
      expect(nullHarness.delegate.dispatchedErrors, hasLength(1));
      final badHarness = _RawHarness();
      badHarness.responder = (_) => {
            'data': {'mockEntities': 'oops'}
          };
      await expectLater(
        badHarness.builder.executePage(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message', contains('mockEntities'))),
      );
      final missingHarness = _RawHarness();
      missingHarness.responder = (_) => {'data': {}};
      await expectLater(
        missingHarness.builder.executePage(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message', contains('mockEntities'))),
      );
      expect(missingHarness.delegate.dispatchedErrors, hasLength(1));
    });

    test('compile failures normalise to INVALID_ARGUMENT and dispatch',
        () async {
      final harness = _RawHarness();
      harness.builder.addPredicateFilter({
        'id': {'eq': double.nan}
      });
      await expectLater(
        harness.builder.executeList(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message', contains('NaN'))),
      );
      expect(harness.delegate.dispatchedErrors, hasLength(1));
      expect(harness.requests, isEmpty);
    });

    test('executeList decodes nodes and rejects missing nodes', () async {
      final harness = _RawHarness();
      harness.responder = (_) => {
            'data': {
              'mockEntities': {
                'nodes': [
                  {'id': 1, 'userName': 'a'},
                  {'id': 2, 'userName': 'b'},
                ]
              }
            }
          };
      final list = await harness.builder.executeList();
      expect(list.map((e) => '${e.id}:${e.userName}'), ['1:a', '2:b']);

      harness.responder = (_) => {
            'data': {
              'mockEntities': {'nodes': null}
            }
          };
      await expectLater(
        harness.builder.executeList(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message', contains("expected 'nodes'"))),
      );

      harness.responder = (_) => {
            'data': {'mockEntities': null}
          };
      await expectLater(
        harness.builder.executeList(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message', contains('returned null'))),
      );

      harness.responder = (_) => {
            'data': {
              'mockEntities': {'nodes': 'bad'}
            }
          };
      await expectLater(
        harness.builder.executeList(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message', contains("expected 'nodes'"))),
      );
      expect(harness.delegate.dispatchedErrors, hasLength(3));
    });

    test('entity decode errors wrap FormatException as INVALID_ARGUMENT',
        () async {
      final harness = _RawHarness();
      harness.responder = (_) => {
            'data': {
              'mockEntities': {
                'nodes': [
                  {'id': 'not-an-int', 'userName': 'a'}
                ]
              }
            }
          };
      await expectLater(
        harness.builder.executeList(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message',
                contains('Invalid "mockEntities" entity'))
            .having((e) => e.cause, 'cause', isA<FormatException>())),
      );
    });

    test('executeCount compiles count mode and reads totalCount', () async {
      final harness = _RawHarness();
      harness.builder.addPredicateFilter({
        'id': {'eq': 7}
      });
      harness.responder = (_) => {
            'data': {
              'mockEntities': {'totalCount': 42}
            }
          };
      expect(await harness.builder.executeCount(), 42);
      expect(
        harness.documents.single,
        'query { mockEntities(first: 1 where: { id: { eq: 7 } }) { totalCount } }',
      );

      harness.responder = (_) => {
            'data': {'mockEntities': 'weird'}
          };
      await expectLater(
        harness.builder.executeCount(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having(
                (e) => e.message, 'message', contains('expected an object'))),
      );

      harness.responder = (_) => {'data': {}};
      await expectLater(
        harness.builder.executeCount(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message',
                contains('missing resolver field'))),
      );
      expect(harness.delegate.dispatchedErrors, hasLength(2));
    });

    test('cloneBuilder deep-copies state independently', () async {
      final harness = _RawHarness();
      harness.responder = (_) => _pageResponse(
            nodes: [
              {'id': 1, 'userName': 'a'}
            ],
            endCursor: 'c1',
            hasNextPage: true,
          );
      final original = harness.builder;
      final filter = <String, dynamic>{
        'status': {'eq': 'ACTIVE'},
        'tags': ['a']
      };
      original.addPredicateFilter(filter);
      original.applyOrderByField('id', 'asc');
      original.setSelectedFields(['id']);
      original.applyPage(1, 10);
      await original.executePage();
      original.advancePage();

      final clone = original.cloneBuilder() as _MockQb;
      expect(clone.gql, original.gql);
      expect(identical(clone, original), isFalse);

      // Mutating the source filter map after cloning does not affect clone.
      (filter['status'] as Map)['eq'] = 'MUTATED';
      (filter['tags'] as List).add('b');
      original.addPredicateFilter({
        'extra': {'eq': true}
      });
      expect(clone.gql, isNot(contains('MUTATED')));
      expect(clone.gql, contains('"a"'));
      expect(clone.gql, isNot(contains('"b"')));
      expect(clone.gql, isNot(contains('extra')));
      expect(clone.gql, contains('after: "c1"'));
      expect(original.gql, isNot(contains('after:')));
    });
  });

  group('QueryBuilder typed operator surface', () {
    test('leaf/compound predicates and GroupBuilder AND-only', () {
      final fields = _MockFields();
      final leaf = fields.userName.eq('alice');
      expect(leaf.toFilter(), {
        'userName': {'eq': 'alice'}
      });
      final combined = fields.userName.eq('alice').and((f) => fields.id.gt(3));
      expect(combined.toFilter(), {
        'and': [
          {
            'userName': {'eq': 'alice'}
          },
          {
            'id': {'gt': 3}
          },
        ]
      });
      final orNode = leaf.or(fields.userName.contains('bob'));
      expect(orNode.toFilter(), {
        'or': [
          {
            'userName': {'eq': 'alice'}
          },
          {
            'userName': {'contains': 'bob'}
          },
        ]
      });
      expect(fields.userName.isNull().toFilter(), {
        'userName': {'eq': null}
      });
      expect(fields.id.inList([1, 2]).toFilter(), {
        'id': {
          'in': [1, 2]
        }
      });

      final group = GroupBuilder<_MockFields>();
      expect(group.build(fields), <String, dynamic>{});
      group.and((f) => f.userName.eq('a'));
      expect(group.build(fields), {
        'userName': {'eq': 'a'}
      });
      group.and((f) => f.id.gte(1));
      expect(group.build(fields), {
        'and': [
          {
            'userName': {'eq': 'a'}
          },
          {
            'id': {'gte': 1}
          },
        ]
      });
      expect(identical(group.and((f) => f.id.eq(1)), group), isTrue);
    });

    test('all operator families produce expected wire operators', () {
      final fields = _MockFields();
      expect(fields.userName.startsWith('x').toFilter(), {
        'userName': {'startsWith': 'x'}
      });
      expect(fields.userName.endsWith('x').toFilter(), {
        'userName': {'endsWith': 'x'}
      });
      expect(fields.userName.notInList(['x']).toFilter(), {
        'userName': {
          'nin': ['x']
        }
      });
      expect(fields.userName.isNotNull().toFilter(), {
        'userName': {'neq': null}
      });
      expect(fields.id.lt(1).toFilter(), {
        'id': {'lt': 1}
      });
      expect(fields.id.lte(1).toFilter(), {
        'id': {'lte': 1}
      });
      final decimal = DecimalFieldOperators<_MockFields>('amount', fields);
      expect(decimal.eq('100').toFilter(), {
        'amount': {'eq': TkwfGraphQLRawLiteral.decimalValue('100')}
      });
      expect(decimal.gt('123.45').toFilter(), {
        'amount': {'gt': TkwfGraphQLRawLiteral.decimalValue('123.45')}
      });
      expect(decimal.gte('-1e3').toFilter(), {
        'amount': {'gte': TkwfGraphQLRawLiteral.decimalValue('-1e3')}
      });
      expect(decimal.inList(['1', '2.5']).toFilter(), {
        'amount': {
          'in': [
            TkwfGraphQLRawLiteral.decimalValue('1'),
            TkwfGraphQLRawLiteral.decimalValue('2.5')
          ]
        }
      });
      for (final bad in <String>['', '.5', '12.', '+1', '01', '1.2abc']) {
        expect(
          () => decimal.gt(bad),
          throwsA(isA<DomainClientError>()
              .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
              .having((e) => e.message, 'message',
                  contains('invalid GraphQL decimal literal'))),
        );
      }
      final decimalQb = _MockQb(_RawHarness().context);
      decimalQb.addPredicateFilter(decimal.gt('100').toFilter());
      expect(decimalQb.gql, contains('where: { amount: { gt: 100 } }'));
      expect(fields.id.neq(1).toFilter(), {
        'id': {'neq': 1}
      });

      final date = DateFieldOperators<_MockFields>('createTime', fields);
      expect(date.gt(DateTime.utc(2020)).toFilter(), {
        'createTime': {'gt': DateTime.utc(2020)}
      });
      final boolean = BooleanFieldOperators<_MockFields>('isDeleted', fields);
      expect(boolean.isTrue().toFilter(), {
        'isDeleted': {'eq': true}
      });
      expect(boolean.isFalse().toFilter(), {
        'isDeleted': {'eq': false}
      });
      expect(boolean.neq(false).toFilter(), {
        'isDeleted': {'neq': false}
      });
      final enumOps = EnumFieldOperators<_MockFields, String>(
          'status', fields, (v) => v.toUpperCase());
      expect(enumOps.eq('active').toFilter(), {
        'status': {'eq': TkwfGraphQLRawLiteral.enumValue('ACTIVE')}
      });
      expect(enumOps.neq('active').toFilter(), {
        'status': {'neq': TkwfGraphQLRawLiteral.enumValue('ACTIVE')}
      });
      expect(enumOps.inList(['a', 'b']).toFilter(), {
        'status': {
          'in': [
            TkwfGraphQLRawLiteral.enumValue('A'),
            TkwfGraphQLRawLiteral.enumValue('B')
          ]
        }
      });
      expect(enumOps.notInList(['a', 'b']).toFilter(), {
        'status': {
          'nin': [
            TkwfGraphQLRawLiteral.enumValue('A'),
            TkwfGraphQLRawLiteral.enumValue('B')
          ]
        }
      });
      expect(fields.userName.eq('Active').toFilter(), {
        'userName': {'eq': 'Active'}
      });

      expect(fields.userName.asc().field, 'userName');
      expect(fields.userName.asc().isDesc, isFalse);
      expect(fields.id.desc().isDesc, isTrue);
      const sort = SortNode('id');
      expect(sort.desc().isDesc, isTrue);
      expect(const SelectFieldToken('id').name, 'id');
    });
  });

  group('QueryBuilder raw GraphQL literals (enum/decimal)', () {
    test('enum operators emit bare GraphQL names and reject invalid names', () {
      final harness = _RawHarness();
      final fields = _MockFields();
      final enumOps = EnumFieldOperators<_MockFields, String>(
          'status', fields, (v) => v.toUpperCase());

      harness.builder.addPredicateFilter(enumOps.eq('active').toFilter());
      expect(
        harness.builder.gql,
        contains('where: { status: { eq: ACTIVE } }'),
      );
      expect(harness.builder.gql, isNot(contains('"ACTIVE"')));

      final inList = _MockQb(harness.context);
      inList
          .addPredicateFilter(enumOps.inList(['active', 'pending']).toFilter());
      expect(
        inList.gql,
        contains('where: { status: { in: [ACTIVE, PENDING] } }'),
      );

      // Construction-time validation (where callback), before compile/send.
      for (final call in <void Function()>[
        () => enumOps.eq('Bad-Name'),
        () => enumOps.neq(''),
        () => enumOps.inList(['Active', 'Bad-Name']),
        () => enumOps.notInList(['1Active']),
      ]) {
        expect(
          call,
          throwsA(isA<DomainClientError>()
              .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
              .having((e) => e.message, 'message',
                  contains('invalid GraphQL enum literal'))),
        );
      }

      // Ordinary String filters stay JSON-quoted even with enum-like values.
      final stringQb = _MockQb(harness.context);
      stringQb.addPredicateFilter(fields.userName.eq('Active').toFilter());
      expect(stringQb.gql, contains('where: { userName: { eq: "Active" } }'));
    });

    test(
        'formatScalar handles raw literals, re-validates and rejects unknown kind',
        () {
      expect(
        QueryBuilderBase.formatScalar(
            TkwfGraphQLRawLiteral.enumValue('Active')),
        'Active',
      );
      expect(
        QueryBuilderBase.formatScalar(
          TkwfGraphQLRawLiteral.decimalValue('12345678901234.5678'),
        ),
        '12345678901234.5678',
      );
      expect(
        QueryBuilderBase.formatScalar(
          TkwfGraphQLRawLiteral.decimalValue('-1.25e3'),
        ),
        '-1.25e3',
      );
      for (final bad in <String>['1.2abc', '.5', '12.', '+1', '01']) {
        expect(
          () => TkwfGraphQLRawLiteral.decimalValue(bad),
          throwsA(isA<DomainClientError>()
              .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
              .having((e) => e.message, 'message',
                  contains('invalid GraphQL decimal literal'))),
        );
      }
      expect(
        () => TkwfGraphQLRawLiteral('unknown', 'Active'),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message',
                contains('unknown GraphQL raw literal kind'))),
      );
      // Defence in depth: formatScalar must reject a tampered/unknown kind
      // instead of falling through to value.toString().
      expect(
        () => QueryBuilderBase.formatScalar(_UnknownKindLiteral()),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message',
                contains('unknown GraphQL raw literal kind'))),
      );
      expect(
        () => QueryBuilderBase.formatScalar(
          _TamperedValueLiteral(),
        ),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message',
                contains('invalid GraphQL enum literal'))),
      );
    });

    test('toHCWhereCondition emits bare literals inside list elements', () {
      expect(
        QueryBuilderBase.toHCWhereCondition(<String, dynamic>{
          'status': {
            'in': [
              TkwfGraphQLRawLiteral.enumValue('Active'),
              TkwfGraphQLRawLiteral.enumValue('Pending'),
            ]
          },
          'userName': {'eq': 'Active'},
        }),
        '{ status: { in: [Active, Pending] }, userName: { eq: "Active" } }',
      );
    });
  });

  group('TkwfContext raw execution', () {
    test('injects auth, forwards cancel and routes transport errors', () async {
      final harness = _RawHarness();
      harness.delegate.sessionKey = 'sk_ctx';
      harness.delegate.bearerToken = 'jwt_ctx';
      harness.responder = (_) => {
            'data': {
              'mockEntities': {'nodes': <Object?>[]}
            }
          };
      await harness.builder.executeList();
      final rawReq = harness.requests.single;
      expect(rawReq.field, 'raw');
      expect(rawReq.kind, TkwfOperationKind.query);
      expect(rawReq.sessionKey, 'sk_ctx');
      expect(rawReq.bearerToken, 'jwt_ctx');

      final error = DomainClientError('boom', TkwfErrorCodes.domainError);
      harness.delegate.transport = TkwfMockTransport((_) => throw error);
      await expectLater(
        harness.context.executeRawGraphQL('query { x }'),
        throwsA(same(error)),
      );
      expect(harness.delegate.dispatchedErrors, [same(error)]);

      harness.delegate.transport = _PlainTransport();
      await expectLater(
        harness.context.executeRawGraphQL('query { x }'),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message',
                contains('does not support raw GraphQL execution'))),
      );
    });
  });
}

class _UnknownKindLiteral extends TkwfGraphQLRawLiteral {
  _UnknownKindLiteral() : super('enum', 'Active');

  @override
  String get kind => 'unknown';
}

class _TamperedValueLiteral extends TkwfGraphQLRawLiteral {
  _TamperedValueLiteral() : super('enum', 'Active');

  @override
  String get value => 'Bad-Name';
}

class _PlainTransport extends TkwfTransport {
  @override
  Future<Map<String, dynamic>> execute(TkwfRequest request) async =>
      <String, dynamic>{};
}
