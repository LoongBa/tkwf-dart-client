import 'dart:convert';

import 'contracts.dart';
import 'error.dart';
import 'query_builder_types.dart';
import 'request.dart';

class _SortEntry {
  _SortEntry(this.field, this.desc);

  final String field;
  final bool desc;
}

/// Runtime base for generated `XxxQueryBuilder` classes.
///
/// One type parameter ([TEntity]) keeps `user.query<T>()` statically typed;
/// generated per-entity extensions on `QueryBuilderBase<Xxx>` expose the
/// strongly typed chain API (`where/orderBy/select/page/...`). The technical
/// methods below are the implementation surface those extensions call.
///
/// Ports ts-client `QueryBuilderBase` semantics (filters, sort, cursor cache,
/// invalidate rules, GraphQL compilation). `aggregate()`/`toAggregate()` and
/// OR grouping are P2 and intentionally not stubbed.
abstract class QueryBuilderBase<TEntity> {
  QueryBuilderBase(
    this.context, {
    required this.resolverField,
    required List<String> defaultFields,
    required TEntity Function(Object? json) decodeEntity,
  })  : _defaultFields = List.unmodifiable(defaultFields),
        _decode = decodeEntity;

  final TkwfContext context;
  final String resolverField;
  final List<String> _defaultFields;
  final TEntity Function(Object? json) _decode;

  final List<Map<String, dynamic>> _filters = [];
  final List<_SortEntry> _sorts = [];
  List<String> _fields = [];
  int _page = 1;
  int _pageSize = 100;
  String? _afterCursor;
  String? _latestCursor;
  final Map<int, String> _cursorCache = {};

  List<String> get defaultFields => _defaultFields;
  int get pageNumber => _page;
  int get pageSize => _pageSize;

  /// Creates a fresh instance of the concrete builder (same context).
  QueryBuilderBase<TEntity> newInstance();

  // ── Technical state mutators (called by generated typed extensions) ──

  void addPredicateFilter(Map<String, dynamic> filter) {
    _filters.add(filter);
    invalidateCursor();
  }

  void setSort(String field, {bool desc = false}) {
    _sorts
      ..clear()
      ..add(_SortEntry(field, desc));
    invalidateCursor();
  }

  void addSort(String field, {bool desc = false}) {
    _sorts.add(_SortEntry(field, desc));
    invalidateCursor();
  }

  void applyOrderByField(String field, String direction) {
    setSort(field, desc: _parseDirection(direction));
  }

  void applyThenByField(String field, String direction) {
    addSort(field, desc: _parseDirection(direction));
  }

  static bool _parseDirection(String direction) {
    final upper = direction.toUpperCase();
    if (upper == 'ASC') return false;
    if (upper == 'DESC') return true;
    throw DomainClientError(
      "QueryBuilder: invalid sort direction '$direction' (expected ASC or DESC).",
      TkwfErrorCodes.invalidArgument,
    );
  }

  void setSelectedFields(Iterable<String> names) {
    _fields = names.toList();
    invalidateCursor();
  }

  void applyPage(int page, [int pageSize = 20]) {
    final normalizedPage = page < 1 ? 1 : page;
    final normalizedPageSize =
        pageSize < 1 ? 1 : (pageSize > 100 ? 100 : pageSize);
    if (normalizedPage > 1) {
      final cursor = _cursorCache[normalizedPage - 1];
      if (cursor == null || cursor.isEmpty) {
        throw DomainClientError(
          'page($normalizedPage) 缺少前序页游标：请按顺序调用 nextPage()/prevPage()，或改用 offset 分页（skip/take）随机跳页。',
          TkwfErrorCodes.invalidArgument,
        );
      }
      _afterCursor = cursor;
    } else {
      _afterCursor = null;
    }
    _page = normalizedPage;
    _pageSize = normalizedPageSize;
  }

  void applyTake(int count) {
    _pageSize = count < 1 ? 1 : (count > 100 ? 100 : count);
  }

  void advancePage([int? pageSize]) {
    final cursor = _latestCursor;
    if (cursor == null || cursor.isEmpty) {
      throw DomainClientError(
        'nextPage() 缺少上一页游标：请先成功执行当前页（executePage）并确认 pageInfo.endCursor 非空；若已无下一页请勿调用 nextPage()。',
        TkwfErrorCodes.invalidArgument,
      );
    }
    _page++;
    if (pageSize != null && pageSize != 0) {
      _pageSize = pageSize < 1 ? 1 : (pageSize > 100 ? 100 : pageSize);
    }
    _afterCursor = cursor;
  }

  void retreatPage([int? pageSize]) {
    if (_page > 1) _page--;
    if (pageSize != null && pageSize != 0) {
      _pageSize = pageSize < 1 ? 1 : (pageSize > 100 ? 100 : pageSize);
    }
    _afterCursor = (_page > 0 && _cursorCache.containsKey(_page - 1))
        ? _cursorCache[_page - 1]
        : null;
  }

  // ── Execution ──

  Future<List<TEntity>> executeList([TkwfCallOptions? options]) async {
    final result = await _executeAsync(options);
    if (result == null) {
      await _failInvalid(
        "QueryBuilder: GraphQL response returned null for resolver field "
        "'$resolverField' (expected { nodes: [...] }).",
      );
    }
    if (result is! Map) {
      await _failInvalid(
        "QueryBuilder: expected an object for resolver field '$resolverField', "
        'got ${result.runtimeType}.',
      );
    }
    final nodes = result['nodes'];
    if (nodes is! List) {
      await _failInvalid(
        "QueryBuilder: expected 'nodes' array in GraphQL response for "
        "'$resolverField'.",
      );
    }
    return _runWithDispatch(
      () => nodes.map<TEntity>((node) => _decodeEntity(node)).toList(),
      "QueryBuilder: invalid entity in '$resolverField'",
    );
  }

  Future<TkwfPagedResponse<TEntity>> executePage(
      [TkwfCallOptions? options]) async {
    final raw = await _executeAsync(options);
    if (raw == null || raw is! Map) {
      await _failInvalid(
        "QueryBuilder: GraphQL response missing resolver field "
        "'$resolverField'.",
      );
    }
    final rawNodes = raw['nodes'];
    List<TEntity>? nodes;
    if (rawNodes != null) {
      if (rawNodes is! List) {
        await _failInvalid(
          "QueryBuilder: expected 'nodes' array in GraphQL response for "
          "'$resolverField'.",
        );
      }
      nodes = await _runWithDispatch(
        () => rawNodes.map<TEntity>((n) => _decodeEntity(n)).toList(),
        "QueryBuilder: invalid entity in '$resolverField'",
      );
    }
    final rawTotal = raw['totalCount'];
    if (rawTotal is! num) {
      await _failInvalid(
        "QueryBuilder: expected numeric 'totalCount' in GraphQL response for "
        "'$resolverField'.",
      );
    }
    TkwfPageInfoData? pageInfo;
    final rawPageInfo = raw['pageInfo'];
    if (rawPageInfo != null) {
      pageInfo = await _runWithDispatch(
        () {
          if (rawPageInfo is! Map) {
            throw const FormatException('pageInfo must be an object.');
          }
          return TkwfPageInfoData.fromJson(
            Map<String, dynamic>.from(rawPageInfo),
          );
        },
        "QueryBuilder: invalid 'pageInfo' in GraphQL response for "
        "'$resolverField'",
      );
    }
    final result = TkwfPagedResponse<TEntity>(
      nodes: nodes,
      totalCount: rawTotal.toInt(),
      pageNumber: _page,
      pageSize: _pageSize,
      pageInfo: pageInfo,
    );
    cacheCursor(result);
    return result;
  }

  Future<int> executeCount([TkwfCallOptions? options]) async {
    final query = await _compileWithDispatch(compileGraphQLCountMode);
    final body = await context.executeRawGraphQL(query, options: options);
    final data = body['data'];
    if (data is! Map || !data.containsKey(resolverField)) {
      final available = data is Map ? data.keys.join(', ') : 'none';
      await _failInvalid(
        "QueryBuilder: GraphQL response missing resolver field "
        "'$resolverField'. Available fields: $available.",
      );
    }
    final result = data[resolverField];
    if (result is! Map) {
      await _failInvalid(
        "QueryBuilder: expected an object for resolver field '$resolverField' "
        'in count response, got ${result.runtimeType}.',
      );
    }
    final total = result['totalCount'];
    if (total is! num) {
      await _failInvalid(
        "QueryBuilder: expected numeric 'totalCount' in count response for "
        "'$resolverField'.",
      );
    }
    return total.toInt();
  }

  /// Deep-copies builder state; the returned builder is independent.
  QueryBuilderBase<TEntity> cloneBuilder() {
    final cloned = newInstance();
    cloned._filters.addAll(_filters.map((f) => _deepCopyMap(f)));
    cloned._sorts.addAll(_sorts.map((s) => _SortEntry(s.field, s.desc)));
    cloned._fields = List<String>.from(_fields);
    cloned._page = _page;
    cloned._pageSize = _pageSize;
    cloned._afterCursor = _afterCursor;
    cloned._latestCursor = _latestCursor;
    cloned._cursorCache.addAll(_cursorCache);
    return cloned;
  }

  TEntity _decodeEntity(Object? node) {
    try {
      return _decode(node);
    } on DomainClientError {
      rethrow;
    } catch (err) {
      throw DomainClientError(
        'Invalid "$resolverField" entity: '
        '${err is FormatException ? err.message : err}',
        TkwfErrorCodes.invalidArgument,
        cause: err,
      );
    }
  }

  // ── Internals ──

  Future<Never> _failInvalid(String message, {Object? cause}) async {
    final error = DomainClientError(
      message,
      TkwfErrorCodes.invalidArgument,
      cause: cause,
    );
    await context.dispatchError(error);
    throw error;
  }

  /// Runs [action], normalising decode/shape failures to
  /// `DomainClientError(INVALID_ARGUMENT)` and routing them through
  /// `handleError` once before rethrowing.
  Future<T> _runWithDispatch<T>(
    T Function() action,
    String errorMessage,
  ) async {
    try {
      return action();
    } on DomainClientError catch (err) {
      await context.dispatchError(err);
      rethrow;
    } catch (err) {
      final wrapped = DomainClientError(
        '$errorMessage: ${err is FormatException ? err.message : err}',
        TkwfErrorCodes.invalidArgument,
        cause: err,
      );
      await context.dispatchError(wrapped);
      throw wrapped;
    }
  }

  Future<String> _compileWithDispatch(String Function() compile) async {
    try {
      return compile();
    } on DomainClientError catch (err) {
      await context.dispatchError(err);
      rethrow;
    } catch (err) {
      final wrapped = DomainClientError(
        'QueryBuilder: $err',
        TkwfErrorCodes.invalidArgument,
        cause: err,
      );
      await context.dispatchError(wrapped);
      throw wrapped;
    }
  }

  Future<Object?> _executeAsync([TkwfCallOptions? options]) async {
    final query = await _compileWithDispatch(compileGraphQL);
    final body = await context.executeRawGraphQL(query, options: options);
    final data = body['data'];
    if (data is! Map || !data.containsKey(resolverField)) {
      final available = data is Map ? data.keys.join(', ') : 'none';
      await _failInvalid(
        "QueryBuilder: GraphQL response missing resolver field "
        "'$resolverField'. Available fields: $available.",
      );
    }
    return data[resolverField];
  }

  void cacheCursor(TkwfPagedResponse<TEntity> result) {
    final endCursor = result.pageInfo?.endCursor;
    if (endCursor != null && endCursor.isNotEmpty) {
      _cursorCache[_page] = endCursor;
      _latestCursor = endCursor;
      _cursorCache.removeWhere((key, _) => key > _page);
    } else {
      // 响应缺/空 endCursor：不缓存，且清除前进游标，令 advancePage() fail-loud。
      _cursorCache.remove(_page);
      _latestCursor = null;
    }
  }

  void invalidateCursor() {
    _cursorCache.clear();
    _afterCursor = null;
    _latestCursor = null;
  }

  // ── GraphQL compilation ──

  String buildWhereClause() {
    if (_filters.isEmpty) return '';
    final conditions = _filters.map(toHCWhereCondition).toList();
    return _filters.length == 1
        ? ' where: ${conditions[0]}'
        : ' where: { and: [${conditions.join(', ')}] }';
  }

  String buildOrderClause() {
    if (_sorts.isEmpty) return '';
    final entries = _sorts.map((s) => '${s.field}: ${s.desc ? 'DESC' : 'ASC'}');
    return ' order: { ${entries.join(' ')} }';
  }

  static String toHCWhereCondition(Map<String, dynamic> condition) {
    final parts = <String>[];
    condition.forEach((key, value) {
      if (value is Map) {
        parts.add(
            '$key: ${toHCWhereCondition(Map<String, dynamic>.from(value))}');
      } else if (value is List) {
        final items = value.map((v) {
          if (v is Map) return toHCWhereCondition(Map<String, dynamic>.from(v));
          return formatScalar(v);
        }).join(', ');
        parts.add('$key: [$items]');
      } else {
        parts.add('$key: ${formatScalar(value)}');
      }
    });
    return '{ ${parts.join(', ')} }';
  }

  static String formatScalar(Object? value) {
    if (value == null) return 'null';
    if (value is TkwfGraphQLRawLiteral) {
      // Re-validate as defence in depth; unknown kind must never fall through
      // to `value.toString()`.
      TkwfGraphQLRawLiteral.validate(value.kind, value.value);
      return value.value;
    }
    if (value is String) return jsonEncode(value);
    if (value is bool) return value ? 'true' : 'false';
    if (value is num) {
      if (!value.isFinite || (value == 0 && value.isNegative)) {
        throw DomainClientError(
          'QueryBuilder: unsupported filter value $value. '
          'NaN, Infinity, and -0 are not valid GraphQL values.',
          TkwfErrorCodes.invalidArgument,
        );
      }
      return value.toString();
    }
    if (value is DateTime) {
      return jsonEncode(value.toUtc().toIso8601String());
    }
    return value.toString();
  }

  String compileGraphQL() {
    final selected =
        _fields.isNotEmpty ? _fields.join(' ') : _defaultFields.join(' ');
    final whereClause = buildWhereClause();
    final orderClause = buildOrderClause();
    final afterClause = (_afterCursor != null && _afterCursor!.isNotEmpty)
        ? ', after: "$_afterCursor"'
        : '';
    // ADR152 G18: 首页起即请求 pageInfo，保证 advancePage() 始终有权威游标。
    return 'query { $resolverField(first: $_pageSize$afterClause$whereClause$orderClause) '
        '{ totalCount nodes { $selected } pageInfo { endCursor hasNextPage } } }';
  }

  String compileGraphQLCountMode() {
    final whereClause = buildWhereClause();
    return 'query { $resolverField(first: 1$whereClause) { totalCount } }';
  }

  static Map<String, dynamic> _deepCopyMap(Map<String, dynamic> source) {
    final out = <String, dynamic>{};
    source.forEach((key, value) {
      out[key] = _deepCopyValue(value);
    });
    return out;
  }

  static Object? _deepCopyValue(Object? value) {
    if (value is Map) {
      return _deepCopyMap(Map<String, dynamic>.from(value));
    }
    if (value is List) {
      return value.map<Object?>((item) => _deepCopyValue(item)).toList();
    }
    return value;
  }
}
