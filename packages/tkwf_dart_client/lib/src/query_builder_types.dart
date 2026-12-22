library;

import 'error.dart';

/// Explicit raw GraphQL literal token (emitted unquoted in a `where` clause).
///
/// Only typed operator families (currently `EnumFieldOperators`) create these;
/// ordinary strings continue to be JSON-quoted by `QueryBuilderBase.formatScalar`.
/// Construction validates the literal immediately so invalid values fail at
/// predicate-construction time, with `formatScalar` re-validating as defence
/// in depth. Not `const` so validation cannot be bypassed at compile time.
class TkwfGraphQLRawLiteral {
  TkwfGraphQLRawLiteral(this.kind, this.value) {
    validate(kind, value);
  }

  factory TkwfGraphQLRawLiteral.enumValue(String value) =>
      TkwfGraphQLRawLiteral('enum', value);

  factory TkwfGraphQLRawLiteral.decimalValue(String value) =>
      TkwfGraphQLRawLiteral('decimal', value);

  /// GraphQL Name token (`^[_A-Za-z][_0-9A-Za-z]*$`).
  static final RegExp _enumName = RegExp(r'^[_A-Za-z][_0-9A-Za-z]*$');

  /// GraphQL decimal number token (same strict grammar as ts-client/ArkTS).
  static final RegExp _decimal =
      RegExp(r'^-?(?:0|[1-9]\d*)(?:\.\d+)?(?:[eE][+-]?\d+)?$');

  final String kind;
  final String value;

  /// Validates [value] for [kind]; unknown kinds fail loud.
  static void validate(String kind, String value) {
    final RegExp? pattern = switch (kind) {
      'enum' => _enumName,
      'decimal' => _decimal,
      _ => null,
    };
    if (pattern == null) {
      throw DomainClientError(
        'QueryBuilder: unknown GraphQL raw literal kind "$kind".',
        TkwfErrorCodes.invalidArgument,
      );
    }
    if (!pattern.hasMatch(value)) {
      throw DomainClientError(
        'QueryBuilder: invalid GraphQL $kind literal "$value".',
        TkwfErrorCodes.invalidArgument,
      );
    }
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TkwfGraphQLRawLiteral &&
          other.kind == kind &&
          other.value == value);

  @override
  int get hashCode => Object.hash(kind, value);

  @override
  String toString() => 'TkwfGraphQLRawLiteral($kind: $value)';
}

/// Predicate node compiled into a GraphQL `where` filter fragment.
///
/// [and]/[or] accept either another node or a callback `(fields) => node`,
/// mirroring ts-client `PredicateNode`.
abstract class PredicateNode<TFields> {
  Map<String, dynamic> toFilter();

  PredicateNode<TFields> and(Object other);

  PredicateNode<TFields> or(Object other);
}

PredicateNode<TFields> _resolvePredicate<TFields>(
  Object other,
  TFields fields,
) {
  if (other is PredicateNode<TFields>) return other;
  if (other is PredicateNode<TFields> Function(TFields)) return other(fields);
  throw ArgumentError.value(
    other,
    'other',
    'Expected PredicateNode or PredicateNode Function(TFields)',
  );
}

/// Leaf predicate: `{ field: { op: value } }`.
class LeafNode<TFields> implements PredicateNode<TFields> {
  LeafNode(this.field, this.operator, this.value, this.fields);

  final String field;
  final String operator;
  final Object? value;
  final TFields fields;

  @override
  Map<String, dynamic> toFilter() => {
        field: {operator: value},
      };

  @override
  PredicateNode<TFields> and(Object other) => CompoundNode<TFields>(
        'and',
        [this, _resolvePredicate(other, fields)],
        fields,
      );

  @override
  PredicateNode<TFields> or(Object other) => CompoundNode<TFields>(
        'or',
        [this, _resolvePredicate(other, fields)],
        fields,
      );
}

/// Compound predicate: `{ and|or: [...] }`.
class CompoundNode<TFields> implements PredicateNode<TFields> {
  CompoundNode(this.combinator, this.children, this.fields);

  final String combinator;
  final List<PredicateNode<TFields>> children;
  final TFields fields;

  @override
  Map<String, dynamic> toFilter() => {
        combinator: children.map((c) => c.toFilter()).toList(),
      };

  @override
  PredicateNode<TFields> and(Object other) => CompoundNode<TFields>(
        'and',
        [...children, _resolvePredicate(other, fields)],
        fields,
      );

  @override
  PredicateNode<TFields> or(Object other) => CompoundNode<TFields>(
        'or',
        [...children, _resolvePredicate(other, fields)],
        fields,
      );
}

/// AND-only group builder (OR grouping is P2, intentionally not stubbed).
class GroupBuilder<TFields> {
  final List<PredicateNode<TFields> Function(TFields)> _predicateFns = [];

  GroupBuilder<TFields> and(
      PredicateNode<TFields> Function(TFields) predicate) {
    _predicateFns.add(predicate);
    return this;
  }

  Map<String, dynamic> build(TFields fields) {
    if (_predicateFns.isEmpty) return <String, dynamic>{};
    final nodes = _predicateFns.map((fn) => fn(fields)).toList();
    if (nodes.length == 1) return nodes.single.toFilter();
    return {
      'and': nodes.map((n) => n.toFilter()).toList(),
    };
  }
}

/// Typed field operator base.
abstract class FieldOperators<TFields, TSelf> {
  FieldOperators(this.field, this.fields);

  final String field;
  final TFields fields;

  /// Sort ascending by this field (`orderBy((f) => f.name.asc())`).
  SortNode asc() => SortNode(field);

  /// Sort descending by this field (`orderBy((f) => f.name.desc())`).
  SortNode desc() => SortNode(field, isDesc: true);
}

class StringFieldOperators<TFields>
    extends FieldOperators<TFields, StringFieldOperators<TFields>> {
  StringFieldOperators(super.field, super.fields);

  PredicateNode<TFields> eq(String value) =>
      LeafNode(field, 'eq', value, fields);
  PredicateNode<TFields> neq(String value) =>
      LeafNode(field, 'neq', value, fields);
  PredicateNode<TFields> contains(String value) =>
      LeafNode(field, 'contains', value, fields);
  PredicateNode<TFields> startsWith(String value) =>
      LeafNode(field, 'startsWith', value, fields);
  PredicateNode<TFields> endsWith(String value) =>
      LeafNode(field, 'endsWith', value, fields);
  PredicateNode<TFields> inList(List<String> values) =>
      LeafNode(field, 'in', values, fields);
  PredicateNode<TFields> notInList(List<String> values) =>
      LeafNode(field, 'nin', values, fields);
  PredicateNode<TFields> isNull() => LeafNode(field, 'eq', null, fields);
  PredicateNode<TFields> isNotNull() => LeafNode(field, 'neq', null, fields);
  PredicateNode<TFields> ncontains(String value) =>
      LeafNode(field, 'ncontains', value, fields);
  PredicateNode<TFields> nstartsWith(String value) =>
      LeafNode(field, 'nstartsWith', value, fields);
  PredicateNode<TFields> nendsWith(String value) =>
      LeafNode(field, 'nendsWith', value, fields);
}

/// v4.10.180 (ADR162): Decimal field operators (Decimal wire = string).
/// Inputs are decimal strings validated at construction time and wrapped as
/// `TkwfGraphQLRawLiteral.decimalValue` so output is an unquoted token.
class DecimalFieldOperators<TFields>
    extends FieldOperators<TFields, DecimalFieldOperators<TFields>> {
  DecimalFieldOperators(super.field, super.fields);

  PredicateNode<TFields> eq(String value) => LeafNode(
        field,
        'eq',
        TkwfGraphQLRawLiteral.decimalValue(value),
        fields,
      );
  PredicateNode<TFields> neq(String value) => LeafNode(
        field,
        'neq',
        TkwfGraphQLRawLiteral.decimalValue(value),
        fields,
      );
  PredicateNode<TFields> gt(String value) => LeafNode(
        field,
        'gt',
        TkwfGraphQLRawLiteral.decimalValue(value),
        fields,
      );
  PredicateNode<TFields> gte(String value) => LeafNode(
        field,
        'gte',
        TkwfGraphQLRawLiteral.decimalValue(value),
        fields,
      );
  PredicateNode<TFields> lt(String value) => LeafNode(
        field,
        'lt',
        TkwfGraphQLRawLiteral.decimalValue(value),
        fields,
      );
  PredicateNode<TFields> lte(String value) => LeafNode(
        field,
        'lte',
        TkwfGraphQLRawLiteral.decimalValue(value),
        fields,
      );
  PredicateNode<TFields> inList(List<String> values) => LeafNode(
        field,
        'in',
        values.map((v) => TkwfGraphQLRawLiteral.decimalValue(v)).toList(),
        fields,
      );
  PredicateNode<TFields> notInList(List<String> values) => LeafNode(
        field,
        'nin',
        values.map((v) => TkwfGraphQLRawLiteral.decimalValue(v)).toList(),
        fields,
      );
  PredicateNode<TFields> isNull() => LeafNode(field, 'eq', null, fields);
  PredicateNode<TFields> isNotNull() => LeafNode(field, 'neq', null, fields);
}

class NumberFieldOperators<TFields>
    extends FieldOperators<TFields, NumberFieldOperators<TFields>> {
  NumberFieldOperators(super.field, super.fields);

  PredicateNode<TFields> eq(num value) => LeafNode(field, 'eq', value, fields);
  PredicateNode<TFields> neq(num value) =>
      LeafNode(field, 'neq', value, fields);
  PredicateNode<TFields> gt(num value) => LeafNode(field, 'gt', value, fields);
  PredicateNode<TFields> gte(num value) =>
      LeafNode(field, 'gte', value, fields);
  PredicateNode<TFields> lt(num value) => LeafNode(field, 'lt', value, fields);
  PredicateNode<TFields> lte(num value) =>
      LeafNode(field, 'lte', value, fields);
  PredicateNode<TFields> inList(List<num> values) =>
      LeafNode(field, 'in', values, fields);
  PredicateNode<TFields> notInList(List<num> values) =>
      LeafNode(field, 'nin', values, fields);
  PredicateNode<TFields> isNull() => LeafNode(field, 'eq', null, fields);
  PredicateNode<TFields> isNotNull() => LeafNode(field, 'neq', null, fields);
}

class DateFieldOperators<TFields>
    extends FieldOperators<TFields, DateFieldOperators<TFields>> {
  DateFieldOperators(super.field, super.fields);

  PredicateNode<TFields> eq(Object value) =>
      LeafNode(field, 'eq', value, fields);
  PredicateNode<TFields> neq(Object value) =>
      LeafNode(field, 'neq', value, fields);
  PredicateNode<TFields> gt(Object value) =>
      LeafNode(field, 'gt', value, fields);
  PredicateNode<TFields> gte(Object value) =>
      LeafNode(field, 'gte', value, fields);
  PredicateNode<TFields> lt(Object value) =>
      LeafNode(field, 'lt', value, fields);
  PredicateNode<TFields> lte(Object value) =>
      LeafNode(field, 'lte', value, fields);
  PredicateNode<TFields> isNull() => LeafNode(field, 'eq', null, fields);
  PredicateNode<TFields> isNotNull() => LeafNode(field, 'neq', null, fields);
}

class BooleanFieldOperators<TFields>
    extends FieldOperators<TFields, BooleanFieldOperators<TFields>> {
  BooleanFieldOperators(super.field, super.fields);

  PredicateNode<TFields> eq(bool value) => LeafNode(field, 'eq', value, fields);
  PredicateNode<TFields> neq(bool value) =>
      LeafNode(field, 'neq', value, fields);
  PredicateNode<TFields> isTrue() => LeafNode(field, 'eq', true, fields);
  PredicateNode<TFields> isFalse() => LeafNode(field, 'eq', false, fields);
}

class EnumFieldOperators<TFields, E>
    extends FieldOperators<TFields, EnumFieldOperators<TFields, E>> {
  EnumFieldOperators(super.field, super.fields, this.wireValue);

  final String Function(E value) wireValue;

  PredicateNode<TFields> eq(E value) => LeafNode(
        field,
        'eq',
        TkwfGraphQLRawLiteral.enumValue(wireValue(value)),
        fields,
      );
  PredicateNode<TFields> neq(E value) => LeafNode(
        field,
        'neq',
        TkwfGraphQLRawLiteral.enumValue(wireValue(value)),
        fields,
      );
  PredicateNode<TFields> inList(List<E> values) => LeafNode(
        field,
        'in',
        values
            .map((v) => TkwfGraphQLRawLiteral.enumValue(wireValue(v)))
            .toList(),
        fields,
      );
  PredicateNode<TFields> notInList(List<E> values) => LeafNode(
        field,
        'nin',
        values
            .map((v) => TkwfGraphQLRawLiteral.enumValue(wireValue(v)))
            .toList(),
        fields,
      );
  PredicateNode<TFields> isNull() => LeafNode(field, 'eq', null, fields);
  PredicateNode<TFields> isNotNull() => LeafNode(field, 'neq', null, fields);
}

/// Sort node; `.asc()` / `.desc()` return a new node with the direction set.
class SortNode {
  const SortNode(this.field, {this.isDesc = false});

  final String field;
  final bool isDesc;

  SortNode asc() => SortNode(field, isDesc: false);
  SortNode desc() => SortNode(field, isDesc: true);
}

/// Field token returned by generated `XxxSelectFields` getters.
class SelectFieldToken {
  const SelectFieldToken(this.name);

  final String name;
}

/// Connection pageInfo (subset requested by QueryBuilder).
class TkwfPageInfoData {
  const TkwfPageInfoData({this.hasNextPage = false, this.endCursor});

  final bool hasNextPage;
  final String? endCursor;

  factory TkwfPageInfoData.fromJson(Object? raw) {
    if (raw is! Map) return const TkwfPageInfoData();
    final hasNext = raw['hasNextPage'];
    final endCursor = raw['endCursor'];
    return TkwfPageInfoData(
      hasNextPage: hasNext is bool ? hasNext : false,
      endCursor: endCursor is String ? endCursor : null,
    );
  }
}

/// Paged query result returned by `QueryBuilderBase.toPage`.
class TkwfPagedResponse<T> {
  TkwfPagedResponse({
    this.nodes,
    this.totalCount = 0,
    this.pageNumber = 1,
    this.pageSize = 20,
    this.pageInfo,
  });

  List<T>? nodes;
  int totalCount;
  int pageNumber;
  int pageSize;
  TkwfPageInfoData? pageInfo;

  List<T> get items => nodes ?? const [];
}

/// Sort direction for dynamic field sorting.
enum TkwfSortDirection { asc, desc }
