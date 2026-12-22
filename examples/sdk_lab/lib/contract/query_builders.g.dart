// GENERATED — DO NOT EDIT. schemaHash=sha256:3df9b30303c3990a7be296295d553430fee96880abd2a1e3c2be976745436827 contractHash=sha256:d6ac02997acfeac5fb7934426579ade9845f1581abc2511f1b5547e1e24a6ec7 generator=tkwf_dart_codegen v0.1.0
// ignore_for_file: use_super_parameters

import 'enums.g.dart';
import 'models.g.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

class ChannelConfigFields {
  NumberFieldOperators<ChannelConfigFields> get id => NumberFieldOperators<ChannelConfigFields>('id', this);
  StringFieldOperators<ChannelConfigFields> get labels => StringFieldOperators<ChannelConfigFields>('labels', this);
  StringFieldOperators<ChannelConfigFields> get tags => StringFieldOperators<ChannelConfigFields>('tags', this);
  StringFieldOperators<ChannelConfigFields> get notes => StringFieldOperators<ChannelConfigFields>('notes', this);
  StringFieldOperators<ChannelConfigFields> get regions => StringFieldOperators<ChannelConfigFields>('regions', this);
  BooleanFieldOperators<ChannelConfigFields> get enabled => BooleanFieldOperators<ChannelConfigFields>('enabled', this);
}

class ChannelConfigSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get labels => const SelectFieldToken('labels');
  SelectFieldToken get tags => const SelectFieldToken('tags');
  SelectFieldToken get notes => const SelectFieldToken('notes');
  SelectFieldToken get regions => const SelectFieldToken('regions');
  SelectFieldToken get enabled => const SelectFieldToken('enabled');
}

class ChannelConfigQueryBuilder extends QueryBuilderBase<ChannelConfig> {
  ChannelConfigQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'channelConfig',
          defaultFields: const <String>['id', 'labels', 'tags', 'notes', 'regions', 'enabled'],
          decodeEntity: (json) => ChannelConfig.fromJson(tkwfDecodeMap(json, 'ChannelConfig')),
        );

  @override
  QueryBuilderBase<ChannelConfig> newInstance() => ChannelConfigQueryBuilder(context);
}

extension ChannelConfigQueryBuilderApi on QueryBuilderBase<ChannelConfig> {
  QueryBuilderBase<ChannelConfig> where(
    PredicateNode<ChannelConfigFields> Function(ChannelConfigFields f) predicate,
  ) {
    addPredicateFilter(predicate(ChannelConfigFields()).toFilter());
    return this;
  }

  QueryBuilderBase<ChannelConfig> whereGroup(
    void Function(GroupBuilder<ChannelConfigFields> g) build,
  ) {
    final fields = ChannelConfigFields();
    final group = GroupBuilder<ChannelConfigFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<ChannelConfig> orderBy(
    SortNode Function(ChannelConfigFields f) selector,
  ) {
    final node = selector(ChannelConfigFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<ChannelConfig> thenBy(
    SortNode Function(ChannelConfigFields f) selector,
  ) {
    final node = selector(ChannelConfigFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<ChannelConfig> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<ChannelConfig> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<ChannelConfig> select(
    List<SelectFieldToken> Function(ChannelConfigSelectFields s) selector,
  ) {
    final tokens = selector(ChannelConfigSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<ChannelConfig> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<ChannelConfig> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<ChannelConfig> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<ChannelConfig> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<ChannelConfig> clone() => cloneBuilder();

  Future<TkwfPagedResponse<ChannelConfig>> toPage([TkwfCallOptions? options]) => executePage(options);

  Future<List<ChannelConfig>> toList([TkwfCallOptions? options]) => executeList(options);

  Future<int> count([TkwfCallOptions? options]) => executeCount(options);
}

class PaymentLogFields {
  NumberFieldOperators<PaymentLogFields> get id => NumberFieldOperators<PaymentLogFields>('id', this);
  DecimalFieldOperators<PaymentLogFields> get amount => DecimalFieldOperators<PaymentLogFields>('amount', this);
  DateFieldOperators<PaymentLogFields> get paymentTime => DateFieldOperators<PaymentLogFields>('paymentTime', this);
  EnumFieldOperators<PaymentLogFields, PaymentLogStatus> get status =>
      EnumFieldOperators<PaymentLogFields, PaymentLogStatus>('status', this, (e) => e.wireValue);
  StringFieldOperators<PaymentLogFields> get remark => StringFieldOperators<PaymentLogFields>('remark', this);
  StringFieldOperators<PaymentLogFields> get tags => StringFieldOperators<PaymentLogFields>('tags', this);
}

class PaymentLogSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get amount => const SelectFieldToken('amount');
  SelectFieldToken get paymentTime => const SelectFieldToken('paymentTime');
  SelectFieldToken get status => const SelectFieldToken('status');
  SelectFieldToken get remark => const SelectFieldToken('remark');
  SelectFieldToken get tags => const SelectFieldToken('tags');
}

class PaymentLogQueryBuilder extends QueryBuilderBase<PaymentLog> {
  PaymentLogQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'paymentLog',
          defaultFields: const <String>['id', 'amount', 'paymentTime', 'status', 'remark', 'tags'],
          decodeEntity: (json) => PaymentLog.fromJson(tkwfDecodeMap(json, 'PaymentLog')),
        );

  @override
  QueryBuilderBase<PaymentLog> newInstance() => PaymentLogQueryBuilder(context);
}

extension PaymentLogQueryBuilderApi on QueryBuilderBase<PaymentLog> {
  QueryBuilderBase<PaymentLog> where(
    PredicateNode<PaymentLogFields> Function(PaymentLogFields f) predicate,
  ) {
    addPredicateFilter(predicate(PaymentLogFields()).toFilter());
    return this;
  }

  QueryBuilderBase<PaymentLog> whereGroup(
    void Function(GroupBuilder<PaymentLogFields> g) build,
  ) {
    final fields = PaymentLogFields();
    final group = GroupBuilder<PaymentLogFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<PaymentLog> orderBy(
    SortNode Function(PaymentLogFields f) selector,
  ) {
    final node = selector(PaymentLogFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<PaymentLog> thenBy(
    SortNode Function(PaymentLogFields f) selector,
  ) {
    final node = selector(PaymentLogFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<PaymentLog> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<PaymentLog> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<PaymentLog> select(
    List<SelectFieldToken> Function(PaymentLogSelectFields s) selector,
  ) {
    final tokens = selector(PaymentLogSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<PaymentLog> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLog> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLog> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLog> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<PaymentLog> clone() => cloneBuilder();

  Future<TkwfPagedResponse<PaymentLog>> toPage([TkwfCallOptions? options]) => executePage(options);

  Future<List<PaymentLog>> toList([TkwfCallOptions? options]) => executeList(options);

  Future<int> count([TkwfCallOptions? options]) => executeCount(options);
}
