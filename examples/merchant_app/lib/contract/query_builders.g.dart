// GENERATED — DO NOT EDIT. schemaHash=sha256:074663c3e645cf630c6eaf53eb459d8ce3571087a5ad5810e58b2558335a986b contractHash=sha256:bbb0659b027324cf57d29f7884fdf7222ccd0d8b697136973adad266659f16a8 generator=tkwf_dart_codegen v0.1.0
// ignore_for_file: use_super_parameters

import 'enums.g.dart';
import 'models.g.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

class ActivityParticipationCountFields {
  BooleanFieldOperators<ActivityParticipationCountFields> get isFromPersistentSource => BooleanFieldOperators<ActivityParticipationCountFields>('isFromPersistentSource', this);
  NumberFieldOperators<ActivityParticipationCountFields> get id => NumberFieldOperators<ActivityParticipationCountFields>('id', this);
  StringFieldOperators<ActivityParticipationCountFields> get merchantUId => StringFieldOperators<ActivityParticipationCountFields>('merchantUId', this);
  NumberFieldOperators<ActivityParticipationCountFields> get activityId => NumberFieldOperators<ActivityParticipationCountFields>('activityId', this);
  DateFieldOperators<ActivityParticipationCountFields> get participationDate => DateFieldOperators<ActivityParticipationCountFields>('participationDate', this);
  NumberFieldOperators<ActivityParticipationCountFields> get participantCount => NumberFieldOperators<ActivityParticipationCountFields>('participantCount', this);
}

class ActivityParticipationCountSelectFields {
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get merchantUId => const SelectFieldToken('merchantUId');
  SelectFieldToken get activityId => const SelectFieldToken('activityId');
  SelectFieldToken get participationDate => const SelectFieldToken('participationDate');
  SelectFieldToken get participantCount => const SelectFieldToken('participantCount');
}

class ActivityParticipationCountQueryBuilder extends QueryBuilderBase<ActivityParticipationCount> {
  ActivityParticipationCountQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'activityParticipationCount',
          defaultFields: const <String>['isFromPersistentSource', 'id', 'merchantUId', 'activityId', 'participationDate', 'participantCount'],
          decodeEntity: (json) => ActivityParticipationCount.fromJson(tkwfDecodeMap(json, 'ActivityParticipationCount')),
        );

  @override
  QueryBuilderBase<ActivityParticipationCount> newInstance() => ActivityParticipationCountQueryBuilder(context);
}

extension ActivityParticipationCountQueryBuilderApi on QueryBuilderBase<ActivityParticipationCount> {
  QueryBuilderBase<ActivityParticipationCount> where(
    PredicateNode<ActivityParticipationCountFields> Function(ActivityParticipationCountFields f) predicate,
  ) {
    addPredicateFilter(predicate(ActivityParticipationCountFields()).toFilter());
    return this;
  }

  QueryBuilderBase<ActivityParticipationCount> whereGroup(
    void Function(GroupBuilder<ActivityParticipationCountFields> g) build,
  ) {
    final fields = ActivityParticipationCountFields();
    final group = GroupBuilder<ActivityParticipationCountFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<ActivityParticipationCount> orderBy(
    SortNode Function(ActivityParticipationCountFields f) selector,
  ) {
    final node = selector(ActivityParticipationCountFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<ActivityParticipationCount> thenBy(
    SortNode Function(ActivityParticipationCountFields f) selector,
  ) {
    final node = selector(ActivityParticipationCountFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<ActivityParticipationCount> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<ActivityParticipationCount> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<ActivityParticipationCount> select(
    List<SelectFieldToken> Function(ActivityParticipationCountSelectFields s) selector,
  ) {
    final tokens = selector(ActivityParticipationCountSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<ActivityParticipationCount> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<ActivityParticipationCount> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<ActivityParticipationCount> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<ActivityParticipationCount> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<ActivityParticipationCount> clone() => cloneBuilder();

  Future<TkwfPagedResponse<ActivityParticipationCount>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<ActivityParticipationCount>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class CategorySalesViewFields {
  NumberFieldOperators<CategorySalesViewFields> get id => NumberFieldOperators<CategorySalesViewFields>('id', this);
  DateFieldOperators<CategorySalesViewFields> get bizDate => DateFieldOperators<CategorySalesViewFields>('bizDate', this);
  StringFieldOperators<CategorySalesViewFields> get projectName => StringFieldOperators<CategorySalesViewFields>('projectName', this);
  StringFieldOperators<CategorySalesViewFields> get groupName => StringFieldOperators<CategorySalesViewFields>('groupName', this);
  NumberFieldOperators<CategorySalesViewFields> get totalAmount => NumberFieldOperators<CategorySalesViewFields>('totalAmount', this);
  NumberFieldOperators<CategorySalesViewFields> get orderCount => NumberFieldOperators<CategorySalesViewFields>('orderCount', this);
  BooleanFieldOperators<CategorySalesViewFields> get isFromPersistentSource => BooleanFieldOperators<CategorySalesViewFields>('isFromPersistentSource', this);
}

class CategorySalesViewSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get bizDate => const SelectFieldToken('bizDate');
  SelectFieldToken get projectName => const SelectFieldToken('projectName');
  SelectFieldToken get groupName => const SelectFieldToken('groupName');
  SelectFieldToken get totalAmount => const SelectFieldToken('totalAmount');
  SelectFieldToken get orderCount => const SelectFieldToken('orderCount');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class CategorySalesViewQueryBuilder extends QueryBuilderBase<CategorySalesView> {
  CategorySalesViewQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'categorySalesView',
          defaultFields: const <String>['id', 'bizDate', 'projectName', 'groupName', 'totalAmount', 'orderCount', 'isFromPersistentSource'],
          decodeEntity: (json) => CategorySalesView.fromJson(tkwfDecodeMap(json, 'CategorySalesView')),
        );

  @override
  QueryBuilderBase<CategorySalesView> newInstance() => CategorySalesViewQueryBuilder(context);
}

extension CategorySalesViewQueryBuilderApi on QueryBuilderBase<CategorySalesView> {
  QueryBuilderBase<CategorySalesView> where(
    PredicateNode<CategorySalesViewFields> Function(CategorySalesViewFields f) predicate,
  ) {
    addPredicateFilter(predicate(CategorySalesViewFields()).toFilter());
    return this;
  }

  QueryBuilderBase<CategorySalesView> whereGroup(
    void Function(GroupBuilder<CategorySalesViewFields> g) build,
  ) {
    final fields = CategorySalesViewFields();
    final group = GroupBuilder<CategorySalesViewFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<CategorySalesView> orderBy(
    SortNode Function(CategorySalesViewFields f) selector,
  ) {
    final node = selector(CategorySalesViewFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<CategorySalesView> thenBy(
    SortNode Function(CategorySalesViewFields f) selector,
  ) {
    final node = selector(CategorySalesViewFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<CategorySalesView> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<CategorySalesView> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<CategorySalesView> select(
    List<SelectFieldToken> Function(CategorySalesViewSelectFields s) selector,
  ) {
    final tokens = selector(CategorySalesViewSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<CategorySalesView> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<CategorySalesView> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<CategorySalesView> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<CategorySalesView> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<CategorySalesView> clone() => cloneBuilder();

  Future<TkwfPagedResponse<CategorySalesView>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<CategorySalesView>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class CouponReconLogFields {
  NumberFieldOperators<CouponReconLogFields> get id => NumberFieldOperators<CouponReconLogFields>('id', this);
  StringFieldOperators<CouponReconLogFields> get uId => StringFieldOperators<CouponReconLogFields>('uId', this);
  StringFieldOperators<CouponReconLogFields> get accountName => StringFieldOperators<CouponReconLogFields>('accountName', this);
  EnumFieldOperators<CouponReconLogFields, CouponVerificationStatusEnum> get verificationStatus =>
      EnumFieldOperators<CouponReconLogFields, CouponVerificationStatusEnum>('verificationStatus', this, (e) => e.wireValue);
  StringFieldOperators<CouponReconLogFields> get billingPaymentNumber => StringFieldOperators<CouponReconLogFields>('billingPaymentNumber', this);
  StringFieldOperators<CouponReconLogFields> get billingPaymentStatus => StringFieldOperators<CouponReconLogFields>('billingPaymentStatus', this);
  StringFieldOperators<CouponReconLogFields> get businessType => StringFieldOperators<CouponReconLogFields>('businessType', this);
  StringFieldOperators<CouponReconLogFields> get couponNumber => StringFieldOperators<CouponReconLogFields>('couponNumber', this);
  DateFieldOperators<CouponReconLogFields> get orderTime => DateFieldOperators<CouponReconLogFields>('orderTime', this);
  DateFieldOperators<CouponReconLogFields> get verificationTime => DateFieldOperators<CouponReconLogFields>('verificationTime', this);
  DateFieldOperators<CouponReconLogFields> get postingTime => DateFieldOperators<CouponReconLogFields>('postingTime', this);
  StringFieldOperators<CouponReconLogFields> get groupIdOrVoucherId => StringFieldOperators<CouponReconLogFields>('groupIdOrVoucherId', this);
  StringFieldOperators<CouponReconLogFields> get packageName => StringFieldOperators<CouponReconLogFields>('packageName', this);
  StringFieldOperators<CouponReconLogFields> get consumptionStoreId => StringFieldOperators<CouponReconLogFields>('consumptionStoreId', this);
  StringFieldOperators<CouponReconLogFields> get consumptionStoreName => StringFieldOperators<CouponReconLogFields>('consumptionStoreName', this);
  StringFieldOperators<CouponReconLogFields> get orderType => StringFieldOperators<CouponReconLogFields>('orderType', this);
  NumberFieldOperators<CouponReconLogFields> get totalIncome => NumberFieldOperators<CouponReconLogFields>('totalIncome', this);
  NumberFieldOperators<CouponReconLogFields> get technicalServiceFeeRate => NumberFieldOperators<CouponReconLogFields>('technicalServiceFeeRate', this);
  NumberFieldOperators<CouponReconLogFields> get technicalServiceFee => NumberFieldOperators<CouponReconLogFields>('technicalServiceFee', this);
  NumberFieldOperators<CouponReconLogFields> get merchantMarketingFee => NumberFieldOperators<CouponReconLogFields>('merchantMarketingFee', this);
  NumberFieldOperators<CouponReconLogFields> get otherAdjustments => NumberFieldOperators<CouponReconLogFields>('otherAdjustments', this);
  NumberFieldOperators<CouponReconLogFields> get packingFee => NumberFieldOperators<CouponReconLogFields>('packingFee', this);
  NumberFieldOperators<CouponReconLogFields> get deliveryFee => NumberFieldOperators<CouponReconLogFields>('deliveryFee', this);
  NumberFieldOperators<CouponReconLogFields> get settlementPrice => NumberFieldOperators<CouponReconLogFields>('settlementPrice', this);
  StringFieldOperators<CouponReconLogFields> get remarks => StringFieldOperators<CouponReconLogFields>('remarks', this);
  StringFieldOperators<CouponReconLogFields> get billingCycle => StringFieldOperators<CouponReconLogFields>('billingCycle', this);
  StringFieldOperators<CouponReconLogFields> get billingPeriodIdentifier => StringFieldOperators<CouponReconLogFields>('billingPeriodIdentifier', this);
  StringFieldOperators<CouponReconLogFields> get batchId => StringFieldOperators<CouponReconLogFields>('batchId', this);
  DateFieldOperators<CouponReconLogFields> get createTime => DateFieldOperators<CouponReconLogFields>('createTime', this);
  DateFieldOperators<CouponReconLogFields> get updateTime => DateFieldOperators<CouponReconLogFields>('updateTime', this);
  BooleanFieldOperators<CouponReconLogFields> get isDeleted => BooleanFieldOperators<CouponReconLogFields>('isDeleted', this);
  BooleanFieldOperators<CouponReconLogFields> get isFromPersistentSource => BooleanFieldOperators<CouponReconLogFields>('isFromPersistentSource', this);
}

class CouponReconLogSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get uId => const SelectFieldToken('uId');
  SelectFieldToken get accountName => const SelectFieldToken('accountName');
  SelectFieldToken get verificationStatus => const SelectFieldToken('verificationStatus');
  SelectFieldToken get billingPaymentNumber => const SelectFieldToken('billingPaymentNumber');
  SelectFieldToken get billingPaymentStatus => const SelectFieldToken('billingPaymentStatus');
  SelectFieldToken get businessType => const SelectFieldToken('businessType');
  SelectFieldToken get couponNumber => const SelectFieldToken('couponNumber');
  SelectFieldToken get orderTime => const SelectFieldToken('orderTime');
  SelectFieldToken get verificationTime => const SelectFieldToken('verificationTime');
  SelectFieldToken get postingTime => const SelectFieldToken('postingTime');
  SelectFieldToken get groupIdOrVoucherId => const SelectFieldToken('groupIdOrVoucherId');
  SelectFieldToken get packageName => const SelectFieldToken('packageName');
  SelectFieldToken get consumptionStoreId => const SelectFieldToken('consumptionStoreId');
  SelectFieldToken get consumptionStoreName => const SelectFieldToken('consumptionStoreName');
  SelectFieldToken get orderType => const SelectFieldToken('orderType');
  SelectFieldToken get totalIncome => const SelectFieldToken('totalIncome');
  SelectFieldToken get technicalServiceFeeRate => const SelectFieldToken('technicalServiceFeeRate');
  SelectFieldToken get technicalServiceFee => const SelectFieldToken('technicalServiceFee');
  SelectFieldToken get merchantMarketingFee => const SelectFieldToken('merchantMarketingFee');
  SelectFieldToken get otherAdjustments => const SelectFieldToken('otherAdjustments');
  SelectFieldToken get packingFee => const SelectFieldToken('packingFee');
  SelectFieldToken get deliveryFee => const SelectFieldToken('deliveryFee');
  SelectFieldToken get settlementPrice => const SelectFieldToken('settlementPrice');
  SelectFieldToken get remarks => const SelectFieldToken('remarks');
  SelectFieldToken get billingCycle => const SelectFieldToken('billingCycle');
  SelectFieldToken get billingPeriodIdentifier => const SelectFieldToken('billingPeriodIdentifier');
  SelectFieldToken get batchId => const SelectFieldToken('batchId');
  SelectFieldToken get createTime => const SelectFieldToken('createTime');
  SelectFieldToken get updateTime => const SelectFieldToken('updateTime');
  SelectFieldToken get isDeleted => const SelectFieldToken('isDeleted');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class CouponReconLogQueryBuilder extends QueryBuilderBase<CouponReconLog> {
  CouponReconLogQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'couponReconLog',
          defaultFields: const <String>['id', 'uId', 'accountName', 'verificationStatus', 'billingPaymentNumber', 'billingPaymentStatus', 'businessType', 'couponNumber', 'orderTime', 'verificationTime', 'postingTime', 'groupIdOrVoucherId', 'packageName', 'consumptionStoreId', 'consumptionStoreName', 'orderType', 'totalIncome', 'technicalServiceFeeRate', 'technicalServiceFee', 'merchantMarketingFee', 'otherAdjustments', 'packingFee', 'deliveryFee', 'settlementPrice', 'remarks', 'billingCycle', 'billingPeriodIdentifier', 'batchId', 'createTime', 'updateTime', 'isDeleted', 'isFromPersistentSource'],
          decodeEntity: (json) => CouponReconLog.fromJson(tkwfDecodeMap(json, 'CouponReconLog')),
        );

  @override
  QueryBuilderBase<CouponReconLog> newInstance() => CouponReconLogQueryBuilder(context);
}

extension CouponReconLogQueryBuilderApi on QueryBuilderBase<CouponReconLog> {
  QueryBuilderBase<CouponReconLog> where(
    PredicateNode<CouponReconLogFields> Function(CouponReconLogFields f) predicate,
  ) {
    addPredicateFilter(predicate(CouponReconLogFields()).toFilter());
    return this;
  }

  QueryBuilderBase<CouponReconLog> whereGroup(
    void Function(GroupBuilder<CouponReconLogFields> g) build,
  ) {
    final fields = CouponReconLogFields();
    final group = GroupBuilder<CouponReconLogFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<CouponReconLog> orderBy(
    SortNode Function(CouponReconLogFields f) selector,
  ) {
    final node = selector(CouponReconLogFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<CouponReconLog> thenBy(
    SortNode Function(CouponReconLogFields f) selector,
  ) {
    final node = selector(CouponReconLogFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<CouponReconLog> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<CouponReconLog> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<CouponReconLog> select(
    List<SelectFieldToken> Function(CouponReconLogSelectFields s) selector,
  ) {
    final tokens = selector(CouponReconLogSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<CouponReconLog> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<CouponReconLog> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<CouponReconLog> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<CouponReconLog> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<CouponReconLog> clone() => cloneBuilder();

  Future<TkwfPagedResponse<CouponReconLog>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<CouponReconLog>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class CouponReconRecordFields {
  NumberFieldOperators<CouponReconRecordFields> get id => NumberFieldOperators<CouponReconRecordFields>('id', this);
  StringFieldOperators<CouponReconRecordFields> get uId => StringFieldOperators<CouponReconRecordFields>('uId', this);
  StringFieldOperators<CouponReconRecordFields> get reconBatchNos => StringFieldOperators<CouponReconRecordFields>('reconBatchNos', this);
  NumberFieldOperators<CouponReconRecordFields> get matchedPaymentLogId => NumberFieldOperators<CouponReconRecordFields>('matchedPaymentLogId', this);
  EnumFieldOperators<CouponReconRecordFields, CouponMatchTypeEnum> get matchType =>
      EnumFieldOperators<CouponReconRecordFields, CouponMatchTypeEnum>('matchType', this, (e) => e.wireValue);
  EnumFieldOperators<CouponReconRecordFields, CouponMatchStatusEnum> get matchStatus =>
      EnumFieldOperators<CouponReconRecordFields, CouponMatchStatusEnum>('matchStatus', this, (e) => e.wireValue);
  EnumFieldOperators<CouponReconRecordFields, CouponReconStatusEnum> get reconStatus =>
      EnumFieldOperators<CouponReconRecordFields, CouponReconStatusEnum>('reconStatus', this, (e) => e.wireValue);
  EnumFieldOperators<CouponReconRecordFields, CouponReconRiskLevelEnum> get reconRiskLevel =>
      EnumFieldOperators<CouponReconRecordFields, CouponReconRiskLevelEnum>('reconRiskLevel', this, (e) => e.wireValue);
  StringFieldOperators<CouponReconRecordFields> get matchedPaymentBillNumber => StringFieldOperators<CouponReconRecordFields>('matchedPaymentBillNumber', this);
  StringFieldOperators<CouponReconRecordFields> get reconRemark => StringFieldOperators<CouponReconRecordFields>('reconRemark', this);
  DateFieldOperators<CouponReconRecordFields> get reconTime => DateFieldOperators<CouponReconRecordFields>('reconTime', this);
  StringFieldOperators<CouponReconRecordFields> get reviewer => StringFieldOperators<CouponReconRecordFields>('reviewer', this);
  DateFieldOperators<CouponReconRecordFields> get reviewTime => DateFieldOperators<CouponReconRecordFields>('reviewTime', this);
  StringFieldOperators<CouponReconRecordFields> get lastOperatorUid => StringFieldOperators<CouponReconRecordFields>('lastOperatorUid', this);
  StringFieldOperators<CouponReconRecordFields> get lastOperatorName => StringFieldOperators<CouponReconRecordFields>('lastOperatorName', this);
  DateFieldOperators<CouponReconRecordFields> get createTime => DateFieldOperators<CouponReconRecordFields>('createTime', this);
  DateFieldOperators<CouponReconRecordFields> get updateTime => DateFieldOperators<CouponReconRecordFields>('updateTime', this);
  BooleanFieldOperators<CouponReconRecordFields> get isDeleted => BooleanFieldOperators<CouponReconRecordFields>('isDeleted', this);
  NumberFieldOperators<CouponReconRecordFields> get amountDifference => NumberFieldOperators<CouponReconRecordFields>('amountDifference', this);
  StringFieldOperators<CouponReconRecordFields> get matchedDisplay => StringFieldOperators<CouponReconRecordFields>('matchedDisplay', this);
  BooleanFieldOperators<CouponReconRecordFields> get isFromPersistentSource => BooleanFieldOperators<CouponReconRecordFields>('isFromPersistentSource', this);
}

class CouponReconRecordSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get uId => const SelectFieldToken('uId');
  SelectFieldToken get reconBatchNos => const SelectFieldToken('reconBatchNos');
  SelectFieldToken get matchedPaymentLogId => const SelectFieldToken('matchedPaymentLogId');
  SelectFieldToken get matchType => const SelectFieldToken('matchType');
  SelectFieldToken get matchStatus => const SelectFieldToken('matchStatus');
  SelectFieldToken get reconStatus => const SelectFieldToken('reconStatus');
  SelectFieldToken get reconRiskLevel => const SelectFieldToken('reconRiskLevel');
  SelectFieldToken get matchedPaymentBillNumber => const SelectFieldToken('matchedPaymentBillNumber');
  SelectFieldToken get reconRemark => const SelectFieldToken('reconRemark');
  SelectFieldToken get reconTime => const SelectFieldToken('reconTime');
  SelectFieldToken get reviewer => const SelectFieldToken('reviewer');
  SelectFieldToken get reviewTime => const SelectFieldToken('reviewTime');
  SelectFieldToken get lastOperatorUid => const SelectFieldToken('lastOperatorUid');
  SelectFieldToken get lastOperatorName => const SelectFieldToken('lastOperatorName');
  SelectFieldToken get createTime => const SelectFieldToken('createTime');
  SelectFieldToken get updateTime => const SelectFieldToken('updateTime');
  SelectFieldToken get isDeleted => const SelectFieldToken('isDeleted');
  SelectFieldToken get amountDifference => const SelectFieldToken('amountDifference');
  SelectFieldToken get matchedDisplay => const SelectFieldToken('matchedDisplay');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class CouponReconRecordQueryBuilder extends QueryBuilderBase<CouponReconRecord> {
  CouponReconRecordQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'couponReconRecord',
          defaultFields: const <String>['id', 'uId', 'reconBatchNos', 'matchedPaymentLogId', 'matchType', 'matchStatus', 'reconStatus', 'reconRiskLevel', 'matchedPaymentBillNumber', 'reconRemark', 'reconTime', 'reviewer', 'reviewTime', 'lastOperatorUid', 'lastOperatorName', 'createTime', 'updateTime', 'isDeleted', 'amountDifference', 'matchedDisplay', 'isFromPersistentSource'],
          decodeEntity: (json) => CouponReconRecord.fromJson(tkwfDecodeMap(json, 'CouponReconRecord')),
        );

  @override
  QueryBuilderBase<CouponReconRecord> newInstance() => CouponReconRecordQueryBuilder(context);
}

extension CouponReconRecordQueryBuilderApi on QueryBuilderBase<CouponReconRecord> {
  QueryBuilderBase<CouponReconRecord> where(
    PredicateNode<CouponReconRecordFields> Function(CouponReconRecordFields f) predicate,
  ) {
    addPredicateFilter(predicate(CouponReconRecordFields()).toFilter());
    return this;
  }

  QueryBuilderBase<CouponReconRecord> whereGroup(
    void Function(GroupBuilder<CouponReconRecordFields> g) build,
  ) {
    final fields = CouponReconRecordFields();
    final group = GroupBuilder<CouponReconRecordFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<CouponReconRecord> orderBy(
    SortNode Function(CouponReconRecordFields f) selector,
  ) {
    final node = selector(CouponReconRecordFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<CouponReconRecord> thenBy(
    SortNode Function(CouponReconRecordFields f) selector,
  ) {
    final node = selector(CouponReconRecordFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<CouponReconRecord> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<CouponReconRecord> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<CouponReconRecord> select(
    List<SelectFieldToken> Function(CouponReconRecordSelectFields s) selector,
  ) {
    final tokens = selector(CouponReconRecordSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<CouponReconRecord> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<CouponReconRecord> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<CouponReconRecord> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<CouponReconRecord> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<CouponReconRecord> clone() => cloneBuilder();

  Future<TkwfPagedResponse<CouponReconRecord>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<CouponReconRecord>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class ImportBatchFields {
  NumberFieldOperators<ImportBatchFields> get id => NumberFieldOperators<ImportBatchFields>('id', this);
  StringFieldOperators<ImportBatchFields> get uId => StringFieldOperators<ImportBatchFields>('uId', this);
  StringFieldOperators<ImportBatchFields> get storeUid => StringFieldOperators<ImportBatchFields>('storeUid', this);
  StringFieldOperators<ImportBatchFields> get storeName => StringFieldOperators<ImportBatchFields>('storeName', this);
  StringFieldOperators<ImportBatchFields> get fileHash => StringFieldOperators<ImportBatchFields>('fileHash', this);
  StringFieldOperators<ImportBatchFields> get fileName => StringFieldOperators<ImportBatchFields>('fileName', this);
  NumberFieldOperators<ImportBatchFields> get totalCount => NumberFieldOperators<ImportBatchFields>('totalCount', this);
  NumberFieldOperators<ImportBatchFields> get successCount => NumberFieldOperators<ImportBatchFields>('successCount', this);
  NumberFieldOperators<ImportBatchFields> get failCount => NumberFieldOperators<ImportBatchFields>('failCount', this);
  StringFieldOperators<ImportBatchFields> get errorMessageJson => StringFieldOperators<ImportBatchFields>('errorMessageJson', this);
  EnumFieldOperators<ImportBatchFields, BatchStatusEnum> get batchStatus =>
      EnumFieldOperators<ImportBatchFields, BatchStatusEnum>('batchStatus', this, (e) => e.wireValue);
  StringFieldOperators<ImportBatchFields> get operatorUid => StringFieldOperators<ImportBatchFields>('operatorUid', this);
  StringFieldOperators<ImportBatchFields> get operatorName => StringFieldOperators<ImportBatchFields>('operatorName', this);
  DateFieldOperators<ImportBatchFields> get operateTime => DateFieldOperators<ImportBatchFields>('operateTime', this);
  StringFieldOperators<ImportBatchFields> get remark => StringFieldOperators<ImportBatchFields>('remark', this);
  DateFieldOperators<ImportBatchFields> get startDate => DateFieldOperators<ImportBatchFields>('startDate', this);
  DateFieldOperators<ImportBatchFields> get endDate => DateFieldOperators<ImportBatchFields>('endDate', this);
  DateFieldOperators<ImportBatchFields> get createTime => DateFieldOperators<ImportBatchFields>('createTime', this);
  DateFieldOperators<ImportBatchFields> get updateTime => DateFieldOperators<ImportBatchFields>('updateTime', this);
  BooleanFieldOperators<ImportBatchFields> get isDeleted => BooleanFieldOperators<ImportBatchFields>('isDeleted', this);
  BooleanFieldOperators<ImportBatchFields> get isFromPersistentSource => BooleanFieldOperators<ImportBatchFields>('isFromPersistentSource', this);
}

class ImportBatchSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get uId => const SelectFieldToken('uId');
  SelectFieldToken get storeUid => const SelectFieldToken('storeUid');
  SelectFieldToken get storeName => const SelectFieldToken('storeName');
  SelectFieldToken get fileHash => const SelectFieldToken('fileHash');
  SelectFieldToken get fileName => const SelectFieldToken('fileName');
  SelectFieldToken get totalCount => const SelectFieldToken('totalCount');
  SelectFieldToken get successCount => const SelectFieldToken('successCount');
  SelectFieldToken get failCount => const SelectFieldToken('failCount');
  SelectFieldToken get errorMessageJson => const SelectFieldToken('errorMessageJson');
  SelectFieldToken get batchStatus => const SelectFieldToken('batchStatus');
  SelectFieldToken get operatorUid => const SelectFieldToken('operatorUid');
  SelectFieldToken get operatorName => const SelectFieldToken('operatorName');
  SelectFieldToken get operateTime => const SelectFieldToken('operateTime');
  SelectFieldToken get remark => const SelectFieldToken('remark');
  SelectFieldToken get startDate => const SelectFieldToken('startDate');
  SelectFieldToken get endDate => const SelectFieldToken('endDate');
  SelectFieldToken get createTime => const SelectFieldToken('createTime');
  SelectFieldToken get updateTime => const SelectFieldToken('updateTime');
  SelectFieldToken get isDeleted => const SelectFieldToken('isDeleted');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class ImportBatchQueryBuilder extends QueryBuilderBase<ImportBatch> {
  ImportBatchQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'importBatch',
          defaultFields: const <String>['id', 'uId', 'storeUid', 'storeName', 'fileHash', 'fileName', 'totalCount', 'successCount', 'failCount', 'errorMessageJson', 'batchStatus', 'operatorUid', 'operatorName', 'operateTime', 'remark', 'startDate', 'endDate', 'createTime', 'updateTime', 'isDeleted', 'isFromPersistentSource'],
          decodeEntity: (json) => ImportBatch.fromJson(tkwfDecodeMap(json, 'ImportBatch')),
        );

  @override
  QueryBuilderBase<ImportBatch> newInstance() => ImportBatchQueryBuilder(context);
}

extension ImportBatchQueryBuilderApi on QueryBuilderBase<ImportBatch> {
  QueryBuilderBase<ImportBatch> where(
    PredicateNode<ImportBatchFields> Function(ImportBatchFields f) predicate,
  ) {
    addPredicateFilter(predicate(ImportBatchFields()).toFilter());
    return this;
  }

  QueryBuilderBase<ImportBatch> whereGroup(
    void Function(GroupBuilder<ImportBatchFields> g) build,
  ) {
    final fields = ImportBatchFields();
    final group = GroupBuilder<ImportBatchFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<ImportBatch> orderBy(
    SortNode Function(ImportBatchFields f) selector,
  ) {
    final node = selector(ImportBatchFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<ImportBatch> thenBy(
    SortNode Function(ImportBatchFields f) selector,
  ) {
    final node = selector(ImportBatchFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<ImportBatch> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<ImportBatch> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<ImportBatch> select(
    List<SelectFieldToken> Function(ImportBatchSelectFields s) selector,
  ) {
    final tokens = selector(ImportBatchSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<ImportBatch> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<ImportBatch> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<ImportBatch> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<ImportBatch> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<ImportBatch> clone() => cloneBuilder();

  Future<TkwfPagedResponse<ImportBatch>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<ImportBatch>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class MemberCountFields {
  NumberFieldOperators<MemberCountFields> get id => NumberFieldOperators<MemberCountFields>('id', this);
  NumberFieldOperators<MemberCountFields> get totalMemberCount => NumberFieldOperators<MemberCountFields>('totalMemberCount', this);
  BooleanFieldOperators<MemberCountFields> get isFromPersistentSource => BooleanFieldOperators<MemberCountFields>('isFromPersistentSource', this);
}

class MemberCountSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get totalMemberCount => const SelectFieldToken('totalMemberCount');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class MemberCountQueryBuilder extends QueryBuilderBase<MemberCount> {
  MemberCountQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'memberCount',
          defaultFields: const <String>['id', 'totalMemberCount', 'isFromPersistentSource'],
          decodeEntity: (json) => MemberCount.fromJson(tkwfDecodeMap(json, 'MemberCount')),
        );

  @override
  QueryBuilderBase<MemberCount> newInstance() => MemberCountQueryBuilder(context);
}

extension MemberCountQueryBuilderApi on QueryBuilderBase<MemberCount> {
  QueryBuilderBase<MemberCount> where(
    PredicateNode<MemberCountFields> Function(MemberCountFields f) predicate,
  ) {
    addPredicateFilter(predicate(MemberCountFields()).toFilter());
    return this;
  }

  QueryBuilderBase<MemberCount> whereGroup(
    void Function(GroupBuilder<MemberCountFields> g) build,
  ) {
    final fields = MemberCountFields();
    final group = GroupBuilder<MemberCountFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<MemberCount> orderBy(
    SortNode Function(MemberCountFields f) selector,
  ) {
    final node = selector(MemberCountFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<MemberCount> thenBy(
    SortNode Function(MemberCountFields f) selector,
  ) {
    final node = selector(MemberCountFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<MemberCount> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<MemberCount> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<MemberCount> select(
    List<SelectFieldToken> Function(MemberCountSelectFields s) selector,
  ) {
    final tokens = selector(MemberCountSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<MemberCount> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<MemberCount> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<MemberCount> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<MemberCount> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<MemberCount> clone() => cloneBuilder();

  Future<TkwfPagedResponse<MemberCount>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<MemberCount>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class MemberNewByDateViewFields {
  NumberFieldOperators<MemberNewByDateViewFields> get id => NumberFieldOperators<MemberNewByDateViewFields>('id', this);
  StringFieldOperators<MemberNewByDateViewFields> get merchantUId => StringFieldOperators<MemberNewByDateViewFields>('merchantUId', this);
  DateFieldOperators<MemberNewByDateViewFields> get registerDate => DateFieldOperators<MemberNewByDateViewFields>('registerDate', this);
  NumberFieldOperators<MemberNewByDateViewFields> get memberCount => NumberFieldOperators<MemberNewByDateViewFields>('memberCount', this);
  BooleanFieldOperators<MemberNewByDateViewFields> get isFromPersistentSource => BooleanFieldOperators<MemberNewByDateViewFields>('isFromPersistentSource', this);
}

class MemberNewByDateViewSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get merchantUId => const SelectFieldToken('merchantUId');
  SelectFieldToken get registerDate => const SelectFieldToken('registerDate');
  SelectFieldToken get memberCount => const SelectFieldToken('memberCount');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class MemberNewByDateViewQueryBuilder extends QueryBuilderBase<MemberNewByDateView> {
  MemberNewByDateViewQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'memberNewByDateView',
          defaultFields: const <String>['id', 'merchantUId', 'registerDate', 'memberCount', 'isFromPersistentSource'],
          decodeEntity: (json) => MemberNewByDateView.fromJson(tkwfDecodeMap(json, 'MemberNewByDateView')),
        );

  @override
  QueryBuilderBase<MemberNewByDateView> newInstance() => MemberNewByDateViewQueryBuilder(context);
}

extension MemberNewByDateViewQueryBuilderApi on QueryBuilderBase<MemberNewByDateView> {
  QueryBuilderBase<MemberNewByDateView> where(
    PredicateNode<MemberNewByDateViewFields> Function(MemberNewByDateViewFields f) predicate,
  ) {
    addPredicateFilter(predicate(MemberNewByDateViewFields()).toFilter());
    return this;
  }

  QueryBuilderBase<MemberNewByDateView> whereGroup(
    void Function(GroupBuilder<MemberNewByDateViewFields> g) build,
  ) {
    final fields = MemberNewByDateViewFields();
    final group = GroupBuilder<MemberNewByDateViewFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<MemberNewByDateView> orderBy(
    SortNode Function(MemberNewByDateViewFields f) selector,
  ) {
    final node = selector(MemberNewByDateViewFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<MemberNewByDateView> thenBy(
    SortNode Function(MemberNewByDateViewFields f) selector,
  ) {
    final node = selector(MemberNewByDateViewFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<MemberNewByDateView> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<MemberNewByDateView> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<MemberNewByDateView> select(
    List<SelectFieldToken> Function(MemberNewByDateViewSelectFields s) selector,
  ) {
    final tokens = selector(MemberNewByDateViewSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<MemberNewByDateView> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<MemberNewByDateView> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<MemberNewByDateView> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<MemberNewByDateView> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<MemberNewByDateView> clone() => cloneBuilder();

  Future<TkwfPagedResponse<MemberNewByDateView>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<MemberNewByDateView>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class MemberSourceDistViewFields {
  NumberFieldOperators<MemberSourceDistViewFields> get id => NumberFieldOperators<MemberSourceDistViewFields>('id', this);
  StringFieldOperators<MemberSourceDistViewFields> get registerSource => StringFieldOperators<MemberSourceDistViewFields>('registerSource', this);
  NumberFieldOperators<MemberSourceDistViewFields> get memberCount => NumberFieldOperators<MemberSourceDistViewFields>('memberCount', this);
  BooleanFieldOperators<MemberSourceDistViewFields> get isFromPersistentSource => BooleanFieldOperators<MemberSourceDistViewFields>('isFromPersistentSource', this);
}

class MemberSourceDistViewSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get registerSource => const SelectFieldToken('registerSource');
  SelectFieldToken get memberCount => const SelectFieldToken('memberCount');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class MemberSourceDistViewQueryBuilder extends QueryBuilderBase<MemberSourceDistView> {
  MemberSourceDistViewQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'memberSourceDistView',
          defaultFields: const <String>['id', 'registerSource', 'memberCount', 'isFromPersistentSource'],
          decodeEntity: (json) => MemberSourceDistView.fromJson(tkwfDecodeMap(json, 'MemberSourceDistView')),
        );

  @override
  QueryBuilderBase<MemberSourceDistView> newInstance() => MemberSourceDistViewQueryBuilder(context);
}

extension MemberSourceDistViewQueryBuilderApi on QueryBuilderBase<MemberSourceDistView> {
  QueryBuilderBase<MemberSourceDistView> where(
    PredicateNode<MemberSourceDistViewFields> Function(MemberSourceDistViewFields f) predicate,
  ) {
    addPredicateFilter(predicate(MemberSourceDistViewFields()).toFilter());
    return this;
  }

  QueryBuilderBase<MemberSourceDistView> whereGroup(
    void Function(GroupBuilder<MemberSourceDistViewFields> g) build,
  ) {
    final fields = MemberSourceDistViewFields();
    final group = GroupBuilder<MemberSourceDistViewFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<MemberSourceDistView> orderBy(
    SortNode Function(MemberSourceDistViewFields f) selector,
  ) {
    final node = selector(MemberSourceDistViewFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<MemberSourceDistView> thenBy(
    SortNode Function(MemberSourceDistViewFields f) selector,
  ) {
    final node = selector(MemberSourceDistViewFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<MemberSourceDistView> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<MemberSourceDistView> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<MemberSourceDistView> select(
    List<SelectFieldToken> Function(MemberSourceDistViewSelectFields s) selector,
  ) {
    final tokens = selector(MemberSourceDistViewSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<MemberSourceDistView> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<MemberSourceDistView> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<MemberSourceDistView> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<MemberSourceDistView> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<MemberSourceDistView> clone() => cloneBuilder();

  Future<TkwfPagedResponse<MemberSourceDistView>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<MemberSourceDistView>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class MerchantInfoFields {
  NumberFieldOperators<MerchantInfoFields> get id => NumberFieldOperators<MerchantInfoFields>('id', this);
  StringFieldOperators<MerchantInfoFields> get uId => StringFieldOperators<MerchantInfoFields>('uId', this);
  StringFieldOperators<MerchantInfoFields> get code => StringFieldOperators<MerchantInfoFields>('code', this);
  StringFieldOperators<MerchantInfoFields> get name => StringFieldOperators<MerchantInfoFields>('name', this);
  StringFieldOperators<MerchantInfoFields> get shortName => StringFieldOperators<MerchantInfoFields>('shortName', this);
  StringFieldOperators<MerchantInfoFields> get creditCode => StringFieldOperators<MerchantInfoFields>('creditCode', this);
  StringFieldOperators<MerchantInfoFields> get address => StringFieldOperators<MerchantInfoFields>('address', this);
  StringFieldOperators<MerchantInfoFields> get contactPhone => StringFieldOperators<MerchantInfoFields>('contactPhone', this);
  StringFieldOperators<MerchantInfoFields> get contactPerson => StringFieldOperators<MerchantInfoFields>('contactPerson', this);
  StringFieldOperators<MerchantInfoFields> get contactEmail => StringFieldOperators<MerchantInfoFields>('contactEmail', this);
  EnumFieldOperators<MerchantInfoFields, MerchantStatusEnum> get status =>
      EnumFieldOperators<MerchantInfoFields, MerchantStatusEnum>('status', this, (e) => e.wireValue);
  StringFieldOperators<MerchantInfoFields> get platformTypes => StringFieldOperators<MerchantInfoFields>('platformTypes', this);
  BooleanFieldOperators<MerchantInfoFields> get enableAutoReconciliation => BooleanFieldOperators<MerchantInfoFields>('enableAutoReconciliation', this);
  DateFieldOperators<MerchantInfoFields> get auditPassTime => DateFieldOperators<MerchantInfoFields>('auditPassTime', this);
  StringFieldOperators<MerchantInfoFields> get externalChannelType => StringFieldOperators<MerchantInfoFields>('externalChannelType', this);
  StringFieldOperators<MerchantInfoFields> get externalChannelId => StringFieldOperators<MerchantInfoFields>('externalChannelId', this);
  DateFieldOperators<MerchantInfoFields> get createTime => DateFieldOperators<MerchantInfoFields>('createTime', this);
  DateFieldOperators<MerchantInfoFields> get updateTime => DateFieldOperators<MerchantInfoFields>('updateTime', this);
  StringFieldOperators<MerchantInfoFields> get lastOperatorUid => StringFieldOperators<MerchantInfoFields>('lastOperatorUid', this);
  BooleanFieldOperators<MerchantInfoFields> get isDeleted => BooleanFieldOperators<MerchantInfoFields>('isDeleted', this);
  BooleanFieldOperators<MerchantInfoFields> get isFromPersistentSource => BooleanFieldOperators<MerchantInfoFields>('isFromPersistentSource', this);
}

class MerchantInfoSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get uId => const SelectFieldToken('uId');
  SelectFieldToken get code => const SelectFieldToken('code');
  SelectFieldToken get name => const SelectFieldToken('name');
  SelectFieldToken get shortName => const SelectFieldToken('shortName');
  SelectFieldToken get creditCode => const SelectFieldToken('creditCode');
  SelectFieldToken get address => const SelectFieldToken('address');
  SelectFieldToken get contactPhone => const SelectFieldToken('contactPhone');
  SelectFieldToken get contactPerson => const SelectFieldToken('contactPerson');
  SelectFieldToken get contactEmail => const SelectFieldToken('contactEmail');
  SelectFieldToken get status => const SelectFieldToken('status');
  SelectFieldToken get platformTypes => const SelectFieldToken('platformTypes');
  SelectFieldToken get enableAutoReconciliation => const SelectFieldToken('enableAutoReconciliation');
  SelectFieldToken get auditPassTime => const SelectFieldToken('auditPassTime');
  SelectFieldToken get externalChannelType => const SelectFieldToken('externalChannelType');
  SelectFieldToken get externalChannelId => const SelectFieldToken('externalChannelId');
  SelectFieldToken get createTime => const SelectFieldToken('createTime');
  SelectFieldToken get updateTime => const SelectFieldToken('updateTime');
  SelectFieldToken get lastOperatorUid => const SelectFieldToken('lastOperatorUid');
  SelectFieldToken get isDeleted => const SelectFieldToken('isDeleted');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class MerchantInfoQueryBuilder extends QueryBuilderBase<MerchantInfo> {
  MerchantInfoQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'merchantInfo',
          defaultFields: const <String>['id', 'uId', 'code', 'name', 'shortName', 'creditCode', 'address', 'contactPhone', 'contactPerson', 'contactEmail', 'status', 'platformTypes', 'enableAutoReconciliation', 'auditPassTime', 'externalChannelType', 'externalChannelId', 'createTime', 'updateTime', 'lastOperatorUid', 'isDeleted', 'isFromPersistentSource'],
          decodeEntity: (json) => MerchantInfo.fromJson(tkwfDecodeMap(json, 'MerchantInfo')),
        );

  @override
  QueryBuilderBase<MerchantInfo> newInstance() => MerchantInfoQueryBuilder(context);
}

extension MerchantInfoQueryBuilderApi on QueryBuilderBase<MerchantInfo> {
  QueryBuilderBase<MerchantInfo> where(
    PredicateNode<MerchantInfoFields> Function(MerchantInfoFields f) predicate,
  ) {
    addPredicateFilter(predicate(MerchantInfoFields()).toFilter());
    return this;
  }

  QueryBuilderBase<MerchantInfo> whereGroup(
    void Function(GroupBuilder<MerchantInfoFields> g) build,
  ) {
    final fields = MerchantInfoFields();
    final group = GroupBuilder<MerchantInfoFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<MerchantInfo> orderBy(
    SortNode Function(MerchantInfoFields f) selector,
  ) {
    final node = selector(MerchantInfoFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<MerchantInfo> thenBy(
    SortNode Function(MerchantInfoFields f) selector,
  ) {
    final node = selector(MerchantInfoFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<MerchantInfo> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<MerchantInfo> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<MerchantInfo> select(
    List<SelectFieldToken> Function(MerchantInfoSelectFields s) selector,
  ) {
    final tokens = selector(MerchantInfoSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<MerchantInfo> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<MerchantInfo> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<MerchantInfo> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<MerchantInfo> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<MerchantInfo> clone() => cloneBuilder();

  Future<TkwfPagedResponse<MerchantInfo>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<MerchantInfo>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class MerchantUserInfoFields {
  NumberFieldOperators<MerchantUserInfoFields> get id => NumberFieldOperators<MerchantUserInfoFields>('id', this);
  StringFieldOperators<MerchantUserInfoFields> get uId => StringFieldOperators<MerchantUserInfoFields>('uId', this);
  StringFieldOperators<MerchantUserInfoFields> get platformUserUId => StringFieldOperators<MerchantUserInfoFields>('platformUserUId', this);
  StringFieldOperators<MerchantUserInfoFields> get userName => StringFieldOperators<MerchantUserInfoFields>('userName', this);
  StringFieldOperators<MerchantUserInfoFields> get passwordHashed => StringFieldOperators<MerchantUserInfoFields>('passwordHashed', this);
  StringFieldOperators<MerchantUserInfoFields> get passwordSalt => StringFieldOperators<MerchantUserInfoFields>('passwordSalt', this);
  StringFieldOperators<MerchantUserInfoFields> get wxUnionId => StringFieldOperators<MerchantUserInfoFields>('wxUnionId', this);
  StringFieldOperators<MerchantUserInfoFields> get wxOpenId => StringFieldOperators<MerchantUserInfoFields>('wxOpenId', this);
  BooleanFieldOperators<MerchantUserInfoFields> get isWxBound => BooleanFieldOperators<MerchantUserInfoFields>('isWxBound', this);
  StringFieldOperators<MerchantUserInfoFields> get nickName => StringFieldOperators<MerchantUserInfoFields>('nickName', this);
  StringFieldOperators<MerchantUserInfoFields> get mobile => StringFieldOperators<MerchantUserInfoFields>('mobile', this);
  StringFieldOperators<MerchantUserInfoFields> get email => StringFieldOperators<MerchantUserInfoFields>('email', this);
  StringFieldOperators<MerchantUserInfoFields> get avatar => StringFieldOperators<MerchantUserInfoFields>('avatar', this);
  EnumFieldOperators<MerchantUserInfoFields, GenderEnum> get gender =>
      EnumFieldOperators<MerchantUserInfoFields, GenderEnum>('gender', this, (e) => e.wireValue);
  DateFieldOperators<MerchantUserInfoFields> get birthdayDate => DateFieldOperators<MerchantUserInfoFields>('birthdayDate', this);
  NumberFieldOperators<MerchantUserInfoFields> get age => NumberFieldOperators<MerchantUserInfoFields>('age', this);
  StringFieldOperators<MerchantUserInfoFields> get description => StringFieldOperators<MerchantUserInfoFields>('description', this);
  StringFieldOperators<MerchantUserInfoFields> get merchantUid => StringFieldOperators<MerchantUserInfoFields>('merchantUid', this);
  StringFieldOperators<MerchantUserInfoFields> get department => StringFieldOperators<MerchantUserInfoFields>('department', this);
  StringFieldOperators<MerchantUserInfoFields> get roles => StringFieldOperators<MerchantUserInfoFields>('roles', this);
  EnumFieldOperators<MerchantUserInfoFields, UserStatusEnum> get userStatus =>
      EnumFieldOperators<MerchantUserInfoFields, UserStatusEnum>('userStatus', this, (e) => e.wireValue);
  BooleanFieldOperators<MerchantUserInfoFields> get isLocked => BooleanFieldOperators<MerchantUserInfoFields>('isLocked', this);
  DateFieldOperators<MerchantUserInfoFields> get createTime => DateFieldOperators<MerchantUserInfoFields>('createTime', this);
  DateFieldOperators<MerchantUserInfoFields> get updateTime => DateFieldOperators<MerchantUserInfoFields>('updateTime', this);
  DateFieldOperators<MerchantUserInfoFields> get lastLoginTime => DateFieldOperators<MerchantUserInfoFields>('lastLoginTime', this);
  StringFieldOperators<MerchantUserInfoFields> get lastLoginIp => StringFieldOperators<MerchantUserInfoFields>('lastLoginIp', this);
  BooleanFieldOperators<MerchantUserInfoFields> get isDeleted => BooleanFieldOperators<MerchantUserInfoFields>('isDeleted', this);
  BooleanFieldOperators<MerchantUserInfoFields> get isFromPersistentSource => BooleanFieldOperators<MerchantUserInfoFields>('isFromPersistentSource', this);
}

class MerchantUserInfoSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get uId => const SelectFieldToken('uId');
  SelectFieldToken get platformUserUId => const SelectFieldToken('platformUserUId');
  SelectFieldToken get userName => const SelectFieldToken('userName');
  SelectFieldToken get passwordHashed => const SelectFieldToken('passwordHashed');
  SelectFieldToken get passwordSalt => const SelectFieldToken('passwordSalt');
  SelectFieldToken get wxUnionId => const SelectFieldToken('wxUnionId');
  SelectFieldToken get wxOpenId => const SelectFieldToken('wxOpenId');
  SelectFieldToken get isWxBound => const SelectFieldToken('isWxBound');
  SelectFieldToken get nickName => const SelectFieldToken('nickName');
  SelectFieldToken get mobile => const SelectFieldToken('mobile');
  SelectFieldToken get email => const SelectFieldToken('email');
  SelectFieldToken get avatar => const SelectFieldToken('avatar');
  SelectFieldToken get gender => const SelectFieldToken('gender');
  SelectFieldToken get birthdayDate => const SelectFieldToken('birthdayDate');
  SelectFieldToken get age => const SelectFieldToken('age');
  SelectFieldToken get description => const SelectFieldToken('description');
  SelectFieldToken get merchantUid => const SelectFieldToken('merchantUid');
  SelectFieldToken get department => const SelectFieldToken('department');
  SelectFieldToken get roles => const SelectFieldToken('roles');
  SelectFieldToken get userStatus => const SelectFieldToken('userStatus');
  SelectFieldToken get isLocked => const SelectFieldToken('isLocked');
  SelectFieldToken get createTime => const SelectFieldToken('createTime');
  SelectFieldToken get updateTime => const SelectFieldToken('updateTime');
  SelectFieldToken get lastLoginTime => const SelectFieldToken('lastLoginTime');
  SelectFieldToken get lastLoginIp => const SelectFieldToken('lastLoginIp');
  SelectFieldToken get isDeleted => const SelectFieldToken('isDeleted');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class MerchantUserInfoQueryBuilder extends QueryBuilderBase<MerchantUserInfo> {
  MerchantUserInfoQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'merchantUserInfo',
          defaultFields: const <String>['id', 'uId', 'platformUserUId', 'userName', 'passwordHashed', 'passwordSalt', 'wxUnionId', 'wxOpenId', 'isWxBound', 'nickName', 'mobile', 'email', 'avatar', 'gender', 'birthdayDate', 'age', 'description', 'merchantUid', 'department', 'roles', 'userStatus', 'isLocked', 'createTime', 'updateTime', 'lastLoginTime', 'lastLoginIp', 'isDeleted', 'isFromPersistentSource'],
          decodeEntity: (json) => MerchantUserInfo.fromJson(tkwfDecodeMap(json, 'MerchantUserInfo')),
        );

  @override
  QueryBuilderBase<MerchantUserInfo> newInstance() => MerchantUserInfoQueryBuilder(context);
}

extension MerchantUserInfoQueryBuilderApi on QueryBuilderBase<MerchantUserInfo> {
  QueryBuilderBase<MerchantUserInfo> where(
    PredicateNode<MerchantUserInfoFields> Function(MerchantUserInfoFields f) predicate,
  ) {
    addPredicateFilter(predicate(MerchantUserInfoFields()).toFilter());
    return this;
  }

  QueryBuilderBase<MerchantUserInfo> whereGroup(
    void Function(GroupBuilder<MerchantUserInfoFields> g) build,
  ) {
    final fields = MerchantUserInfoFields();
    final group = GroupBuilder<MerchantUserInfoFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<MerchantUserInfo> orderBy(
    SortNode Function(MerchantUserInfoFields f) selector,
  ) {
    final node = selector(MerchantUserInfoFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<MerchantUserInfo> thenBy(
    SortNode Function(MerchantUserInfoFields f) selector,
  ) {
    final node = selector(MerchantUserInfoFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<MerchantUserInfo> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<MerchantUserInfo> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<MerchantUserInfo> select(
    List<SelectFieldToken> Function(MerchantUserInfoSelectFields s) selector,
  ) {
    final tokens = selector(MerchantUserInfoSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<MerchantUserInfo> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<MerchantUserInfo> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<MerchantUserInfo> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<MerchantUserInfo> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<MerchantUserInfo> clone() => cloneBuilder();

  Future<TkwfPagedResponse<MerchantUserInfo>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<MerchantUserInfo>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class PaymentLogFields {
  NumberFieldOperators<PaymentLogFields> get id => NumberFieldOperators<PaymentLogFields>('id', this);
  StringFieldOperators<PaymentLogFields> get uId => StringFieldOperators<PaymentLogFields>('uId', this);
  StringFieldOperators<PaymentLogFields> get storeUid => StringFieldOperators<PaymentLogFields>('storeUid', this);
  StringFieldOperators<PaymentLogFields> get storeName => StringFieldOperators<PaymentLogFields>('storeName', this);
  NumberFieldOperators<PaymentLogFields> get portfolioGroupId => NumberFieldOperators<PaymentLogFields>('portfolioGroupId', this);
  NumberFieldOperators<PaymentLogFields> get portfolioItemId => NumberFieldOperators<PaymentLogFields>('portfolioItemId', this);
  StringFieldOperators<PaymentLogFields> get projectName => StringFieldOperators<PaymentLogFields>('projectName', this);
  StringFieldOperators<PaymentLogFields> get groupName => StringFieldOperators<PaymentLogFields>('groupName', this);
  NumberFieldOperators<PaymentLogFields> get quantity => NumberFieldOperators<PaymentLogFields>('quantity', this);
  StringFieldOperators<PaymentLogFields> get comboName => StringFieldOperators<PaymentLogFields>('comboName', this);
  EnumFieldOperators<PaymentLogFields, OrderChannelEnum> get orderFromChannel =>
      EnumFieldOperators<PaymentLogFields, OrderChannelEnum>('orderFromChannel', this, (e) => e.wireValue);
  DateFieldOperators<PaymentLogFields> get orderTime => DateFieldOperators<PaymentLogFields>('orderTime', this);
  StringFieldOperators<PaymentLogFields> get orderPerson => StringFieldOperators<PaymentLogFields>('orderPerson', this);
  StringFieldOperators<PaymentLogFields> get recommender => StringFieldOperators<PaymentLogFields>('recommender', this);
  EnumFieldOperators<PaymentLogFields, OrderStatusTypeEnum> get orderStatus =>
      EnumFieldOperators<PaymentLogFields, OrderStatusTypeEnum>('orderStatus', this, (e) => e.wireValue);
  StringFieldOperators<PaymentLogFields> get orderRemark => StringFieldOperators<PaymentLogFields>('orderRemark', this);
  NumberFieldOperators<PaymentLogFields> get totalAmount => NumberFieldOperators<PaymentLogFields>('totalAmount', this);
  NumberFieldOperators<PaymentLogFields> get discountAmount => NumberFieldOperators<PaymentLogFields>('discountAmount', this);
  NumberFieldOperators<PaymentLogFields> get actualAmount => NumberFieldOperators<PaymentLogFields>('actualAmount', this);
  StringFieldOperators<PaymentLogFields> get discountRemark => StringFieldOperators<PaymentLogFields>('discountRemark', this);
  EnumFieldOperators<PaymentLogFields, TradeTypeEnum> get tradeType =>
      EnumFieldOperators<PaymentLogFields, TradeTypeEnum>('tradeType', this, (e) => e.wireValue);
  StringFieldOperators<PaymentLogFields> get paymentMethod => StringFieldOperators<PaymentLogFields>('paymentMethod', this);
  EnumFieldOperators<PaymentLogFields, PaymentStatusTypeEnum> get paymentStatus =>
      EnumFieldOperators<PaymentLogFields, PaymentStatusTypeEnum>('paymentStatus', this, (e) => e.wireValue);
  DateFieldOperators<PaymentLogFields> get paymentTime => DateFieldOperators<PaymentLogFields>('paymentTime', this);
  StringFieldOperators<PaymentLogFields> get channelTradeNo => StringFieldOperators<PaymentLogFields>('channelTradeNo', this);
  DateFieldOperators<PaymentLogFields> get checkoutTime => DateFieldOperators<PaymentLogFields>('checkoutTime', this);
  StringFieldOperators<PaymentLogFields> get cashierRemark => StringFieldOperators<PaymentLogFields>('cashierRemark', this);
  StringFieldOperators<PaymentLogFields> get billNumber => StringFieldOperators<PaymentLogFields>('billNumber', this);
  StringFieldOperators<PaymentLogFields> get unmappedColumns => StringFieldOperators<PaymentLogFields>('unmappedColumns', this);
  StringFieldOperators<PaymentLogFields> get billCodes => StringFieldOperators<PaymentLogFields>('billCodes', this);
  StringFieldOperators<PaymentLogFields> get batchId => StringFieldOperators<PaymentLogFields>('batchId', this);
  DateFieldOperators<PaymentLogFields> get createTime => DateFieldOperators<PaymentLogFields>('createTime', this);
  DateFieldOperators<PaymentLogFields> get bizDateOnCheckout => DateFieldOperators<PaymentLogFields>('bizDateOnCheckout', this);
  StringFieldOperators<PaymentLogFields> get paymentMethodsLogJson => StringFieldOperators<PaymentLogFields>('paymentMethodsLogJson', this);
  BooleanFieldOperators<PaymentLogFields> get isFromPersistentSource => BooleanFieldOperators<PaymentLogFields>('isFromPersistentSource', this);
}

class PaymentLogSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get uId => const SelectFieldToken('uId');
  SelectFieldToken get storeUid => const SelectFieldToken('storeUid');
  SelectFieldToken get storeName => const SelectFieldToken('storeName');
  SelectFieldToken get portfolioGroupId => const SelectFieldToken('portfolioGroupId');
  SelectFieldToken get portfolioItemId => const SelectFieldToken('portfolioItemId');
  SelectFieldToken get projectName => const SelectFieldToken('projectName');
  SelectFieldToken get groupName => const SelectFieldToken('groupName');
  SelectFieldToken get quantity => const SelectFieldToken('quantity');
  SelectFieldToken get comboName => const SelectFieldToken('comboName');
  SelectFieldToken get orderFromChannel => const SelectFieldToken('orderFromChannel');
  SelectFieldToken get orderTime => const SelectFieldToken('orderTime');
  SelectFieldToken get orderPerson => const SelectFieldToken('orderPerson');
  SelectFieldToken get recommender => const SelectFieldToken('recommender');
  SelectFieldToken get orderStatus => const SelectFieldToken('orderStatus');
  SelectFieldToken get orderRemark => const SelectFieldToken('orderRemark');
  SelectFieldToken get totalAmount => const SelectFieldToken('totalAmount');
  SelectFieldToken get discountAmount => const SelectFieldToken('discountAmount');
  SelectFieldToken get actualAmount => const SelectFieldToken('actualAmount');
  SelectFieldToken get discountRemark => const SelectFieldToken('discountRemark');
  SelectFieldToken get tradeType => const SelectFieldToken('tradeType');
  SelectFieldToken get paymentMethod => const SelectFieldToken('paymentMethod');
  SelectFieldToken get paymentStatus => const SelectFieldToken('paymentStatus');
  SelectFieldToken get paymentTime => const SelectFieldToken('paymentTime');
  SelectFieldToken get channelTradeNo => const SelectFieldToken('channelTradeNo');
  SelectFieldToken get checkoutTime => const SelectFieldToken('checkoutTime');
  SelectFieldToken get cashierRemark => const SelectFieldToken('cashierRemark');
  SelectFieldToken get billNumber => const SelectFieldToken('billNumber');
  SelectFieldToken get unmappedColumns => const SelectFieldToken('unmappedColumns');
  SelectFieldToken get billCodes => const SelectFieldToken('billCodes');
  SelectFieldToken get batchId => const SelectFieldToken('batchId');
  SelectFieldToken get createTime => const SelectFieldToken('createTime');
  SelectFieldToken get bizDateOnCheckout => const SelectFieldToken('bizDateOnCheckout');
  SelectFieldToken get paymentMethodsLogJson => const SelectFieldToken('paymentMethodsLogJson');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class PaymentLogQueryBuilder extends QueryBuilderBase<PaymentLog> {
  PaymentLogQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'paymentLog',
          defaultFields: const <String>['id', 'uId', 'storeUid', 'storeName', 'portfolioGroupId', 'portfolioItemId', 'projectName', 'groupName', 'quantity', 'comboName', 'orderFromChannel', 'orderTime', 'orderPerson', 'recommender', 'orderStatus', 'orderRemark', 'totalAmount', 'discountAmount', 'actualAmount', 'discountRemark', 'tradeType', 'paymentMethod', 'paymentStatus', 'paymentTime', 'channelTradeNo', 'checkoutTime', 'cashierRemark', 'billNumber', 'unmappedColumns', 'billCodes', 'batchId', 'createTime', 'bizDateOnCheckout', 'paymentMethodsLogJson', 'isFromPersistentSource'],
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

  Future<TkwfPagedResponse<PaymentLog>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<PaymentLog>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class PaymentLogDailyStatViewFields {
  NumberFieldOperators<PaymentLogDailyStatViewFields> get id => NumberFieldOperators<PaymentLogDailyStatViewFields>('id', this);
  DateFieldOperators<PaymentLogDailyStatViewFields> get bizDate => DateFieldOperators<PaymentLogDailyStatViewFields>('bizDate', this);
  NumberFieldOperators<PaymentLogDailyStatViewFields> get totalAmount => NumberFieldOperators<PaymentLogDailyStatViewFields>('totalAmount', this);
  NumberFieldOperators<PaymentLogDailyStatViewFields> get discountAmount => NumberFieldOperators<PaymentLogDailyStatViewFields>('discountAmount', this);
  NumberFieldOperators<PaymentLogDailyStatViewFields> get actualAmount => NumberFieldOperators<PaymentLogDailyStatViewFields>('actualAmount', this);
  NumberFieldOperators<PaymentLogDailyStatViewFields> get paidActualAmount => NumberFieldOperators<PaymentLogDailyStatViewFields>('paidActualAmount', this);
  NumberFieldOperators<PaymentLogDailyStatViewFields> get totalCount => NumberFieldOperators<PaymentLogDailyStatViewFields>('totalCount', this);
  NumberFieldOperators<PaymentLogDailyStatViewFields> get paidCount => NumberFieldOperators<PaymentLogDailyStatViewFields>('paidCount', this);
  NumberFieldOperators<PaymentLogDailyStatViewFields> get unpaidCount => NumberFieldOperators<PaymentLogDailyStatViewFields>('unpaidCount', this);
  NumberFieldOperators<PaymentLogDailyStatViewFields> get refundCount => NumberFieldOperators<PaymentLogDailyStatViewFields>('refundCount', this);
  BooleanFieldOperators<PaymentLogDailyStatViewFields> get isFromPersistentSource => BooleanFieldOperators<PaymentLogDailyStatViewFields>('isFromPersistentSource', this);
}

class PaymentLogDailyStatViewSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get bizDate => const SelectFieldToken('bizDate');
  SelectFieldToken get totalAmount => const SelectFieldToken('totalAmount');
  SelectFieldToken get discountAmount => const SelectFieldToken('discountAmount');
  SelectFieldToken get actualAmount => const SelectFieldToken('actualAmount');
  SelectFieldToken get paidActualAmount => const SelectFieldToken('paidActualAmount');
  SelectFieldToken get totalCount => const SelectFieldToken('totalCount');
  SelectFieldToken get paidCount => const SelectFieldToken('paidCount');
  SelectFieldToken get unpaidCount => const SelectFieldToken('unpaidCount');
  SelectFieldToken get refundCount => const SelectFieldToken('refundCount');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class PaymentLogDailyStatViewQueryBuilder extends QueryBuilderBase<PaymentLogDailyStatView> {
  PaymentLogDailyStatViewQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'paymentLogDailyStatView',
          defaultFields: const <String>['id', 'bizDate', 'totalAmount', 'discountAmount', 'actualAmount', 'paidActualAmount', 'totalCount', 'paidCount', 'unpaidCount', 'refundCount', 'isFromPersistentSource'],
          decodeEntity: (json) => PaymentLogDailyStatView.fromJson(tkwfDecodeMap(json, 'PaymentLogDailyStatView')),
        );

  @override
  QueryBuilderBase<PaymentLogDailyStatView> newInstance() => PaymentLogDailyStatViewQueryBuilder(context);
}

extension PaymentLogDailyStatViewQueryBuilderApi on QueryBuilderBase<PaymentLogDailyStatView> {
  QueryBuilderBase<PaymentLogDailyStatView> where(
    PredicateNode<PaymentLogDailyStatViewFields> Function(PaymentLogDailyStatViewFields f) predicate,
  ) {
    addPredicateFilter(predicate(PaymentLogDailyStatViewFields()).toFilter());
    return this;
  }

  QueryBuilderBase<PaymentLogDailyStatView> whereGroup(
    void Function(GroupBuilder<PaymentLogDailyStatViewFields> g) build,
  ) {
    final fields = PaymentLogDailyStatViewFields();
    final group = GroupBuilder<PaymentLogDailyStatViewFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<PaymentLogDailyStatView> orderBy(
    SortNode Function(PaymentLogDailyStatViewFields f) selector,
  ) {
    final node = selector(PaymentLogDailyStatViewFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<PaymentLogDailyStatView> thenBy(
    SortNode Function(PaymentLogDailyStatViewFields f) selector,
  ) {
    final node = selector(PaymentLogDailyStatViewFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<PaymentLogDailyStatView> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<PaymentLogDailyStatView> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<PaymentLogDailyStatView> select(
    List<SelectFieldToken> Function(PaymentLogDailyStatViewSelectFields s) selector,
  ) {
    final tokens = selector(PaymentLogDailyStatViewSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<PaymentLogDailyStatView> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLogDailyStatView> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLogDailyStatView> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLogDailyStatView> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<PaymentLogDailyStatView> clone() => cloneBuilder();

  Future<TkwfPagedResponse<PaymentLogDailyStatView>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<PaymentLogDailyStatView>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class PaymentLogFinanceFields {
  NumberFieldOperators<PaymentLogFinanceFields> get id => NumberFieldOperators<PaymentLogFinanceFields>('id', this);
  NumberFieldOperators<PaymentLogFinanceFields> get totalSalesAmount => NumberFieldOperators<PaymentLogFinanceFields>('totalSalesAmount', this);
  NumberFieldOperators<PaymentLogFinanceFields> get totalOrderCount => NumberFieldOperators<PaymentLogFinanceFields>('totalOrderCount', this);
  BooleanFieldOperators<PaymentLogFinanceFields> get isFromPersistentSource => BooleanFieldOperators<PaymentLogFinanceFields>('isFromPersistentSource', this);
}

class PaymentLogFinanceSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get totalSalesAmount => const SelectFieldToken('totalSalesAmount');
  SelectFieldToken get totalOrderCount => const SelectFieldToken('totalOrderCount');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class PaymentLogFinanceQueryBuilder extends QueryBuilderBase<PaymentLogFinance> {
  PaymentLogFinanceQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'paymentLogFinance',
          defaultFields: const <String>['id', 'totalSalesAmount', 'totalOrderCount', 'isFromPersistentSource'],
          decodeEntity: (json) => PaymentLogFinance.fromJson(tkwfDecodeMap(json, 'PaymentLogFinance')),
        );

  @override
  QueryBuilderBase<PaymentLogFinance> newInstance() => PaymentLogFinanceQueryBuilder(context);
}

extension PaymentLogFinanceQueryBuilderApi on QueryBuilderBase<PaymentLogFinance> {
  QueryBuilderBase<PaymentLogFinance> where(
    PredicateNode<PaymentLogFinanceFields> Function(PaymentLogFinanceFields f) predicate,
  ) {
    addPredicateFilter(predicate(PaymentLogFinanceFields()).toFilter());
    return this;
  }

  QueryBuilderBase<PaymentLogFinance> whereGroup(
    void Function(GroupBuilder<PaymentLogFinanceFields> g) build,
  ) {
    final fields = PaymentLogFinanceFields();
    final group = GroupBuilder<PaymentLogFinanceFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<PaymentLogFinance> orderBy(
    SortNode Function(PaymentLogFinanceFields f) selector,
  ) {
    final node = selector(PaymentLogFinanceFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<PaymentLogFinance> thenBy(
    SortNode Function(PaymentLogFinanceFields f) selector,
  ) {
    final node = selector(PaymentLogFinanceFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<PaymentLogFinance> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<PaymentLogFinance> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<PaymentLogFinance> select(
    List<SelectFieldToken> Function(PaymentLogFinanceSelectFields s) selector,
  ) {
    final tokens = selector(PaymentLogFinanceSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<PaymentLogFinance> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLogFinance> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLogFinance> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLogFinance> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<PaymentLogFinance> clone() => cloneBuilder();

  Future<TkwfPagedResponse<PaymentLogFinance>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<PaymentLogFinance>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class PaymentLogStatViewFields {
  NumberFieldOperators<PaymentLogStatViewFields> get id => NumberFieldOperators<PaymentLogStatViewFields>('id', this);
  DateFieldOperators<PaymentLogStatViewFields> get orderTime => DateFieldOperators<PaymentLogStatViewFields>('orderTime', this);
  DateFieldOperators<PaymentLogStatViewFields> get bizDate => DateFieldOperators<PaymentLogStatViewFields>('bizDate', this);
  StringFieldOperators<PaymentLogStatViewFields> get storeUid => StringFieldOperators<PaymentLogStatViewFields>('storeUid', this);
  StringFieldOperators<PaymentLogStatViewFields> get storeName => StringFieldOperators<PaymentLogStatViewFields>('storeName', this);
  StringFieldOperators<PaymentLogStatViewFields> get paymentMethod => StringFieldOperators<PaymentLogStatViewFields>('paymentMethod', this);
  StringFieldOperators<PaymentLogStatViewFields> get projectName => StringFieldOperators<PaymentLogStatViewFields>('projectName', this);
  StringFieldOperators<PaymentLogStatViewFields> get groupName => StringFieldOperators<PaymentLogStatViewFields>('groupName', this);
  StringFieldOperators<PaymentLogStatViewFields> get tags => StringFieldOperators<PaymentLogStatViewFields>('tags', this);
  NumberFieldOperators<PaymentLogStatViewFields> get totalAmount => NumberFieldOperators<PaymentLogStatViewFields>('totalAmount', this);
  NumberFieldOperators<PaymentLogStatViewFields> get discountAmount => NumberFieldOperators<PaymentLogStatViewFields>('discountAmount', this);
  NumberFieldOperators<PaymentLogStatViewFields> get actualAmount => NumberFieldOperators<PaymentLogStatViewFields>('actualAmount', this);
  NumberFieldOperators<PaymentLogStatViewFields> get paidActualAmount => NumberFieldOperators<PaymentLogStatViewFields>('paidActualAmount', this);
  NumberFieldOperators<PaymentLogStatViewFields> get totalCount => NumberFieldOperators<PaymentLogStatViewFields>('totalCount', this);
  NumberFieldOperators<PaymentLogStatViewFields> get paidCount => NumberFieldOperators<PaymentLogStatViewFields>('paidCount', this);
  NumberFieldOperators<PaymentLogStatViewFields> get unpaidCount => NumberFieldOperators<PaymentLogStatViewFields>('unpaidCount', this);
  NumberFieldOperators<PaymentLogStatViewFields> get refundCount => NumberFieldOperators<PaymentLogStatViewFields>('refundCount', this);
  BooleanFieldOperators<PaymentLogStatViewFields> get isFromPersistentSource => BooleanFieldOperators<PaymentLogStatViewFields>('isFromPersistentSource', this);
}

class PaymentLogStatViewSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get orderTime => const SelectFieldToken('orderTime');
  SelectFieldToken get bizDate => const SelectFieldToken('bizDate');
  SelectFieldToken get storeUid => const SelectFieldToken('storeUid');
  SelectFieldToken get storeName => const SelectFieldToken('storeName');
  SelectFieldToken get paymentMethod => const SelectFieldToken('paymentMethod');
  SelectFieldToken get projectName => const SelectFieldToken('projectName');
  SelectFieldToken get groupName => const SelectFieldToken('groupName');
  SelectFieldToken get tags => const SelectFieldToken('tags');
  SelectFieldToken get totalAmount => const SelectFieldToken('totalAmount');
  SelectFieldToken get discountAmount => const SelectFieldToken('discountAmount');
  SelectFieldToken get actualAmount => const SelectFieldToken('actualAmount');
  SelectFieldToken get paidActualAmount => const SelectFieldToken('paidActualAmount');
  SelectFieldToken get totalCount => const SelectFieldToken('totalCount');
  SelectFieldToken get paidCount => const SelectFieldToken('paidCount');
  SelectFieldToken get unpaidCount => const SelectFieldToken('unpaidCount');
  SelectFieldToken get refundCount => const SelectFieldToken('refundCount');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class PaymentLogStatViewQueryBuilder extends QueryBuilderBase<PaymentLogStatView> {
  PaymentLogStatViewQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'paymentLogStatView',
          defaultFields: const <String>['id', 'orderTime', 'bizDate', 'storeUid', 'storeName', 'paymentMethod', 'projectName', 'groupName', 'tags', 'totalAmount', 'discountAmount', 'actualAmount', 'paidActualAmount', 'totalCount', 'paidCount', 'unpaidCount', 'refundCount', 'isFromPersistentSource'],
          decodeEntity: (json) => PaymentLogStatView.fromJson(tkwfDecodeMap(json, 'PaymentLogStatView')),
        );

  @override
  QueryBuilderBase<PaymentLogStatView> newInstance() => PaymentLogStatViewQueryBuilder(context);
}

extension PaymentLogStatViewQueryBuilderApi on QueryBuilderBase<PaymentLogStatView> {
  QueryBuilderBase<PaymentLogStatView> where(
    PredicateNode<PaymentLogStatViewFields> Function(PaymentLogStatViewFields f) predicate,
  ) {
    addPredicateFilter(predicate(PaymentLogStatViewFields()).toFilter());
    return this;
  }

  QueryBuilderBase<PaymentLogStatView> whereGroup(
    void Function(GroupBuilder<PaymentLogStatViewFields> g) build,
  ) {
    final fields = PaymentLogStatViewFields();
    final group = GroupBuilder<PaymentLogStatViewFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<PaymentLogStatView> orderBy(
    SortNode Function(PaymentLogStatViewFields f) selector,
  ) {
    final node = selector(PaymentLogStatViewFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<PaymentLogStatView> thenBy(
    SortNode Function(PaymentLogStatViewFields f) selector,
  ) {
    final node = selector(PaymentLogStatViewFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<PaymentLogStatView> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<PaymentLogStatView> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<PaymentLogStatView> select(
    List<SelectFieldToken> Function(PaymentLogStatViewSelectFields s) selector,
  ) {
    final tokens = selector(PaymentLogStatViewSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<PaymentLogStatView> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLogStatView> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLogStatView> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLogStatView> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<PaymentLogStatView> clone() => cloneBuilder();

  Future<TkwfPagedResponse<PaymentLogStatView>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<PaymentLogStatView>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class PaymentLogViewFields {
  NumberFieldOperators<PaymentLogViewFields> get id => NumberFieldOperators<PaymentLogViewFields>('id', this);
  StringFieldOperators<PaymentLogViewFields> get storeUid => StringFieldOperators<PaymentLogViewFields>('storeUid', this);
  StringFieldOperators<PaymentLogViewFields> get storeName => StringFieldOperators<PaymentLogViewFields>('storeName', this);
  NumberFieldOperators<PaymentLogViewFields> get portfolioGroupId => NumberFieldOperators<PaymentLogViewFields>('portfolioGroupId', this);
  NumberFieldOperators<PaymentLogViewFields> get portfolioItemId => NumberFieldOperators<PaymentLogViewFields>('portfolioItemId', this);
  StringFieldOperators<PaymentLogViewFields> get projectName => StringFieldOperators<PaymentLogViewFields>('projectName', this);
  StringFieldOperators<PaymentLogViewFields> get groupName => StringFieldOperators<PaymentLogViewFields>('groupName', this);
  NumberFieldOperators<PaymentLogViewFields> get quantity => NumberFieldOperators<PaymentLogViewFields>('quantity', this);
  StringFieldOperators<PaymentLogViewFields> get comboName => StringFieldOperators<PaymentLogViewFields>('comboName', this);
  DateFieldOperators<PaymentLogViewFields> get paymentTime => DateFieldOperators<PaymentLogViewFields>('paymentTime', this);
  StringFieldOperators<PaymentLogViewFields> get orderPerson => StringFieldOperators<PaymentLogViewFields>('orderPerson', this);
  NumberFieldOperators<PaymentLogViewFields> get totalAmount => NumberFieldOperators<PaymentLogViewFields>('totalAmount', this);
  NumberFieldOperators<PaymentLogViewFields> get discountAmount => NumberFieldOperators<PaymentLogViewFields>('discountAmount', this);
  NumberFieldOperators<PaymentLogViewFields> get actualAmount => NumberFieldOperators<PaymentLogViewFields>('actualAmount', this);
  StringFieldOperators<PaymentLogViewFields> get orderRemark => StringFieldOperators<PaymentLogViewFields>('orderRemark', this);
  StringFieldOperators<PaymentLogViewFields> get paymentMethod => StringFieldOperators<PaymentLogViewFields>('paymentMethod', this);
  EnumFieldOperators<PaymentLogViewFields, PaymentStatusTypeEnum> get paymentStatus =>
      EnumFieldOperators<PaymentLogViewFields, PaymentStatusTypeEnum>('paymentStatus', this, (e) => e.wireValue);
  StringFieldOperators<PaymentLogViewFields> get billNumber => StringFieldOperators<PaymentLogViewFields>('billNumber', this);
  StringFieldOperators<PaymentLogViewFields> get billCodes => StringFieldOperators<PaymentLogViewFields>('billCodes', this);
  StringFieldOperators<PaymentLogViewFields> get batchId => StringFieldOperators<PaymentLogViewFields>('batchId', this);
  DateFieldOperators<PaymentLogViewFields> get createTime => DateFieldOperators<PaymentLogViewFields>('createTime', this);
  DateFieldOperators<PaymentLogViewFields> get bizDateOnCheckout => DateFieldOperators<PaymentLogViewFields>('bizDateOnCheckout', this);
  StringFieldOperators<PaymentLogViewFields> get tags => StringFieldOperators<PaymentLogViewFields>('tags', this);
  BooleanFieldOperators<PaymentLogViewFields> get isFromPersistentSource => BooleanFieldOperators<PaymentLogViewFields>('isFromPersistentSource', this);
}

class PaymentLogViewSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get storeUid => const SelectFieldToken('storeUid');
  SelectFieldToken get storeName => const SelectFieldToken('storeName');
  SelectFieldToken get portfolioGroupId => const SelectFieldToken('portfolioGroupId');
  SelectFieldToken get portfolioItemId => const SelectFieldToken('portfolioItemId');
  SelectFieldToken get projectName => const SelectFieldToken('projectName');
  SelectFieldToken get groupName => const SelectFieldToken('groupName');
  SelectFieldToken get quantity => const SelectFieldToken('quantity');
  SelectFieldToken get comboName => const SelectFieldToken('comboName');
  SelectFieldToken get paymentTime => const SelectFieldToken('paymentTime');
  SelectFieldToken get orderPerson => const SelectFieldToken('orderPerson');
  SelectFieldToken get totalAmount => const SelectFieldToken('totalAmount');
  SelectFieldToken get discountAmount => const SelectFieldToken('discountAmount');
  SelectFieldToken get actualAmount => const SelectFieldToken('actualAmount');
  SelectFieldToken get orderRemark => const SelectFieldToken('orderRemark');
  SelectFieldToken get paymentMethod => const SelectFieldToken('paymentMethod');
  SelectFieldToken get paymentStatus => const SelectFieldToken('paymentStatus');
  SelectFieldToken get billNumber => const SelectFieldToken('billNumber');
  SelectFieldToken get billCodes => const SelectFieldToken('billCodes');
  SelectFieldToken get batchId => const SelectFieldToken('batchId');
  SelectFieldToken get createTime => const SelectFieldToken('createTime');
  SelectFieldToken get bizDateOnCheckout => const SelectFieldToken('bizDateOnCheckout');
  SelectFieldToken get tags => const SelectFieldToken('tags');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class PaymentLogViewQueryBuilder extends QueryBuilderBase<PaymentLogView> {
  PaymentLogViewQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'paymentLogView',
          defaultFields: const <String>['id', 'storeUid', 'storeName', 'portfolioGroupId', 'portfolioItemId', 'projectName', 'groupName', 'quantity', 'comboName', 'paymentTime', 'orderPerson', 'totalAmount', 'discountAmount', 'actualAmount', 'orderRemark', 'paymentMethod', 'paymentStatus', 'billNumber', 'billCodes', 'batchId', 'createTime', 'bizDateOnCheckout', 'tags', 'isFromPersistentSource'],
          decodeEntity: (json) => PaymentLogView.fromJson(tkwfDecodeMap(json, 'PaymentLogView')),
        );

  @override
  QueryBuilderBase<PaymentLogView> newInstance() => PaymentLogViewQueryBuilder(context);
}

extension PaymentLogViewQueryBuilderApi on QueryBuilderBase<PaymentLogView> {
  QueryBuilderBase<PaymentLogView> where(
    PredicateNode<PaymentLogViewFields> Function(PaymentLogViewFields f) predicate,
  ) {
    addPredicateFilter(predicate(PaymentLogViewFields()).toFilter());
    return this;
  }

  QueryBuilderBase<PaymentLogView> whereGroup(
    void Function(GroupBuilder<PaymentLogViewFields> g) build,
  ) {
    final fields = PaymentLogViewFields();
    final group = GroupBuilder<PaymentLogViewFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<PaymentLogView> orderBy(
    SortNode Function(PaymentLogViewFields f) selector,
  ) {
    final node = selector(PaymentLogViewFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<PaymentLogView> thenBy(
    SortNode Function(PaymentLogViewFields f) selector,
  ) {
    final node = selector(PaymentLogViewFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<PaymentLogView> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<PaymentLogView> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<PaymentLogView> select(
    List<SelectFieldToken> Function(PaymentLogViewSelectFields s) selector,
  ) {
    final tokens = selector(PaymentLogViewSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<PaymentLogView> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLogView> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLogView> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<PaymentLogView> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<PaymentLogView> clone() => cloneBuilder();

  Future<TkwfPagedResponse<PaymentLogView>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<PaymentLogView>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class ShareInviteRankingFields {
  BooleanFieldOperators<ShareInviteRankingFields> get isFromPersistentSource => BooleanFieldOperators<ShareInviteRankingFields>('isFromPersistentSource', this);
  NumberFieldOperators<ShareInviteRankingFields> get id => NumberFieldOperators<ShareInviteRankingFields>('id', this);
  NumberFieldOperators<ShareInviteRankingFields> get shareActivityId => NumberFieldOperators<ShareInviteRankingFields>('shareActivityId', this);
  StringFieldOperators<ShareInviteRankingFields> get inviterMemberUId => StringFieldOperators<ShareInviteRankingFields>('inviterMemberUId', this);
  NumberFieldOperators<ShareInviteRankingFields> get inviteCount => NumberFieldOperators<ShareInviteRankingFields>('inviteCount', this);
  NumberFieldOperators<ShareInviteRankingFields> get rank => NumberFieldOperators<ShareInviteRankingFields>('rank', this);
}

class ShareInviteRankingSelectFields {
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get shareActivityId => const SelectFieldToken('shareActivityId');
  SelectFieldToken get inviterMemberUId => const SelectFieldToken('inviterMemberUId');
  SelectFieldToken get inviteCount => const SelectFieldToken('inviteCount');
  SelectFieldToken get rank => const SelectFieldToken('rank');
}

class ShareInviteRankingQueryBuilder extends QueryBuilderBase<ShareInviteRanking> {
  ShareInviteRankingQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'shareInviteRanking',
          defaultFields: const <String>['isFromPersistentSource', 'id', 'shareActivityId', 'inviterMemberUId', 'inviteCount', 'rank'],
          decodeEntity: (json) => ShareInviteRanking.fromJson(tkwfDecodeMap(json, 'ShareInviteRanking')),
        );

  @override
  QueryBuilderBase<ShareInviteRanking> newInstance() => ShareInviteRankingQueryBuilder(context);
}

extension ShareInviteRankingQueryBuilderApi on QueryBuilderBase<ShareInviteRanking> {
  QueryBuilderBase<ShareInviteRanking> where(
    PredicateNode<ShareInviteRankingFields> Function(ShareInviteRankingFields f) predicate,
  ) {
    addPredicateFilter(predicate(ShareInviteRankingFields()).toFilter());
    return this;
  }

  QueryBuilderBase<ShareInviteRanking> whereGroup(
    void Function(GroupBuilder<ShareInviteRankingFields> g) build,
  ) {
    final fields = ShareInviteRankingFields();
    final group = GroupBuilder<ShareInviteRankingFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<ShareInviteRanking> orderBy(
    SortNode Function(ShareInviteRankingFields f) selector,
  ) {
    final node = selector(ShareInviteRankingFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<ShareInviteRanking> thenBy(
    SortNode Function(ShareInviteRankingFields f) selector,
  ) {
    final node = selector(ShareInviteRankingFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<ShareInviteRanking> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<ShareInviteRanking> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<ShareInviteRanking> select(
    List<SelectFieldToken> Function(ShareInviteRankingSelectFields s) selector,
  ) {
    final tokens = selector(ShareInviteRankingSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<ShareInviteRanking> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<ShareInviteRanking> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<ShareInviteRanking> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<ShareInviteRanking> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<ShareInviteRanking> clone() => cloneBuilder();

  Future<TkwfPagedResponse<ShareInviteRanking>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<ShareInviteRanking>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class StoreCountFields {
  NumberFieldOperators<StoreCountFields> get id => NumberFieldOperators<StoreCountFields>('id', this);
  NumberFieldOperators<StoreCountFields> get totalStoreCount => NumberFieldOperators<StoreCountFields>('totalStoreCount', this);
  BooleanFieldOperators<StoreCountFields> get isFromPersistentSource => BooleanFieldOperators<StoreCountFields>('isFromPersistentSource', this);
}

class StoreCountSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get totalStoreCount => const SelectFieldToken('totalStoreCount');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class StoreCountQueryBuilder extends QueryBuilderBase<StoreCount> {
  StoreCountQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'storeCount',
          defaultFields: const <String>['id', 'totalStoreCount', 'isFromPersistentSource'],
          decodeEntity: (json) => StoreCount.fromJson(tkwfDecodeMap(json, 'StoreCount')),
        );

  @override
  QueryBuilderBase<StoreCount> newInstance() => StoreCountQueryBuilder(context);
}

extension StoreCountQueryBuilderApi on QueryBuilderBase<StoreCount> {
  QueryBuilderBase<StoreCount> where(
    PredicateNode<StoreCountFields> Function(StoreCountFields f) predicate,
  ) {
    addPredicateFilter(predicate(StoreCountFields()).toFilter());
    return this;
  }

  QueryBuilderBase<StoreCount> whereGroup(
    void Function(GroupBuilder<StoreCountFields> g) build,
  ) {
    final fields = StoreCountFields();
    final group = GroupBuilder<StoreCountFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<StoreCount> orderBy(
    SortNode Function(StoreCountFields f) selector,
  ) {
    final node = selector(StoreCountFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<StoreCount> thenBy(
    SortNode Function(StoreCountFields f) selector,
  ) {
    final node = selector(StoreCountFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<StoreCount> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<StoreCount> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<StoreCount> select(
    List<SelectFieldToken> Function(StoreCountSelectFields s) selector,
  ) {
    final tokens = selector(StoreCountSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<StoreCount> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<StoreCount> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<StoreCount> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<StoreCount> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<StoreCount> clone() => cloneBuilder();

  Future<TkwfPagedResponse<StoreCount>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<StoreCount>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}

class StoreRankingViewFields {
  NumberFieldOperators<StoreRankingViewFields> get id => NumberFieldOperators<StoreRankingViewFields>('id', this);
  DateFieldOperators<StoreRankingViewFields> get bizDate => DateFieldOperators<StoreRankingViewFields>('bizDate', this);
  StringFieldOperators<StoreRankingViewFields> get storeUid => StringFieldOperators<StoreRankingViewFields>('storeUid', this);
  StringFieldOperators<StoreRankingViewFields> get storeName => StringFieldOperators<StoreRankingViewFields>('storeName', this);
  NumberFieldOperators<StoreRankingViewFields> get salesAmount => NumberFieldOperators<StoreRankingViewFields>('salesAmount', this);
  NumberFieldOperators<StoreRankingViewFields> get orderCount => NumberFieldOperators<StoreRankingViewFields>('orderCount', this);
  BooleanFieldOperators<StoreRankingViewFields> get isFromPersistentSource => BooleanFieldOperators<StoreRankingViewFields>('isFromPersistentSource', this);
}

class StoreRankingViewSelectFields {
  SelectFieldToken get id => const SelectFieldToken('id');
  SelectFieldToken get bizDate => const SelectFieldToken('bizDate');
  SelectFieldToken get storeUid => const SelectFieldToken('storeUid');
  SelectFieldToken get storeName => const SelectFieldToken('storeName');
  SelectFieldToken get salesAmount => const SelectFieldToken('salesAmount');
  SelectFieldToken get orderCount => const SelectFieldToken('orderCount');
  SelectFieldToken get isFromPersistentSource => const SelectFieldToken('isFromPersistentSource');
}

class StoreRankingViewQueryBuilder extends QueryBuilderBase<StoreRankingView> {
  StoreRankingViewQueryBuilder(TkwfContext context)
      : super(
          context,
          resolverField: 'storeRankingView',
          defaultFields: const <String>['id', 'bizDate', 'storeUid', 'storeName', 'salesAmount', 'orderCount', 'isFromPersistentSource'],
          decodeEntity: (json) => StoreRankingView.fromJson(tkwfDecodeMap(json, 'StoreRankingView')),
        );

  @override
  QueryBuilderBase<StoreRankingView> newInstance() => StoreRankingViewQueryBuilder(context);
}

extension StoreRankingViewQueryBuilderApi on QueryBuilderBase<StoreRankingView> {
  QueryBuilderBase<StoreRankingView> where(
    PredicateNode<StoreRankingViewFields> Function(StoreRankingViewFields f) predicate,
  ) {
    addPredicateFilter(predicate(StoreRankingViewFields()).toFilter());
    return this;
  }

  QueryBuilderBase<StoreRankingView> whereGroup(
    void Function(GroupBuilder<StoreRankingViewFields> g) build,
  ) {
    final fields = StoreRankingViewFields();
    final group = GroupBuilder<StoreRankingViewFields>();
    build(group);
    final filter = group.build(fields);
    if (filter.isNotEmpty) addPredicateFilter(filter);
    return this;
  }

  QueryBuilderBase<StoreRankingView> orderBy(
    SortNode Function(StoreRankingViewFields f) selector,
  ) {
    final node = selector(StoreRankingViewFields());
    setSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<StoreRankingView> thenBy(
    SortNode Function(StoreRankingViewFields f) selector,
  ) {
    final node = selector(StoreRankingViewFields());
    addSort(node.field, desc: node.isDesc);
    return this;
  }

  QueryBuilderBase<StoreRankingView> orderByField(String field, [String direction = 'ASC']) {
    applyOrderByField(field, direction);
    return this;
  }

  QueryBuilderBase<StoreRankingView> thenByField(String field, [String direction = 'ASC']) {
    applyThenByField(field, direction);
    return this;
  }

  QueryBuilderBase<StoreRankingView> select(
    List<SelectFieldToken> Function(StoreRankingViewSelectFields s) selector,
  ) {
    final tokens = selector(StoreRankingViewSelectFields());
    setSelectedFields(tokens.map((token) => token.name));
    return this;
  }

  QueryBuilderBase<StoreRankingView> page(int page, [int pageSize = 20]) {
    applyPage(page, pageSize);
    return this;
  }

  QueryBuilderBase<StoreRankingView> nextPage([int? pageSize]) {
    advancePage(pageSize);
    return this;
  }

  QueryBuilderBase<StoreRankingView> prevPage([int? pageSize]) {
    retreatPage(pageSize);
    return this;
  }

  QueryBuilderBase<StoreRankingView> take(int count) {
    applyTake(count);
    return this;
  }

  QueryBuilderBase<StoreRankingView> clone() => cloneBuilder();

  Future<TkwfPagedResponse<StoreRankingView>> toPage([TkwfCancelToken? cancelToken]) => executePage(cancelToken);

  Future<List<StoreRankingView>> toList([TkwfCancelToken? cancelToken]) => executeList(cancelToken);

  Future<int> count([TkwfCancelToken? cancelToken]) => executeCount(cancelToken);
}
