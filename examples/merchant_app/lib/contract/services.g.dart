// GENERATED — DO NOT EDIT. schemaHash=sha256:074663c3e645cf630c6eaf53eb459d8ce3571087a5ad5810e58b2558335a986b contractHash=sha256:bbb0659b027324cf57d29f7884fdf7222ccd0d8b697136973adad266659f16a8 generator=tkwf_dart_codegen v0.1.0
// ignore_for_file: non_constant_identifier_names

import 'enums.g.dart';
import 'models.g.dart';
import 'operations.g.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

class ActivityManageService extends TkwfService {
  ActivityManageService(super.context);

  Future<ActivityDefinitionDto> activityDefinition({
    required int activityId,
    TkwfCallOptions? options,
  }) {
    return callOperation<ActivityDefinitionDto>(
      TkwfOperations.activityDefinition,
      variables: <String, dynamic>{
        'activityId': activityId,
      },
      decode: (data) => ActivityDefinitionDto.fromJson(tkwfDecodeMap(data, 'activityDefinition')),
      options: options,
    );
  }

  Future<ActivityDefinitionDto> createActivityDefinition({
    required String title,
    required ActivityCategoryEnum category,
    required ActivityTypeEnum type_,
    String? description,
    DateTime? startTime,
    DateTime? endTime,
    TkwfCallOptions? options,
  }) {
    return callOperation<ActivityDefinitionDto>(
      TkwfOperations.createActivityDefinition,
      variables: <String, dynamic>{
        'title': title,
        'category': category.toJson(),
        'type': type_.toJson(),
        if (description != null) 'description': description,
        if (startTime != null) 'startTime': tkwfEncodeDateTime(startTime),
        if (endTime != null) 'endTime': tkwfEncodeDateTime(endTime),
      },
      decode: (data) => ActivityDefinitionDto.fromJson(tkwfDecodeMap(data, 'createActivityDefinition')),
      options: options,
    );
  }

  Future<ActivityListResponseDto> listActivityDefinitions({
    ActivityStatusEnum? status,
    int? page,
    int? pageSize,
    TkwfCallOptions? options,
  }) {
    return callOperation<ActivityListResponseDto>(
      TkwfOperations.listActivityDefinitions,
      variables: <String, dynamic>{
        if (status != null) 'status': status.toJson(),
        if (page != null) 'page': page,
        if (pageSize != null) 'pageSize': pageSize,
      },
      decode: (data) => ActivityListResponseDto.fromJson(tkwfDecodeMap(data, 'listActivityDefinitions')),
      options: options,
    );
  }

  Future<ActivityDefinitionDto> updateActivityDefinition({
    required int activityId,
    String? title,
    String? description,
    DateTime? startTime,
    DateTime? endTime,
    ActivityCategoryEnum? category,
    ActivityTypeEnum? type_,
    ActivityStatusEnum? status,
    bool? isEnabled,
    TkwfCallOptions? options,
  }) {
    return callOperation<ActivityDefinitionDto>(
      TkwfOperations.updateActivityDefinition,
      variables: <String, dynamic>{
        'activityId': activityId,
        if (title != null) 'title': title,
        if (description != null) 'description': description,
        if (startTime != null) 'startTime': tkwfEncodeDateTime(startTime),
        if (endTime != null) 'endTime': tkwfEncodeDateTime(endTime),
        if (category != null) 'category': category.toJson(),
        if (type_ != null) 'type': type_.toJson(),
        if (status != null) 'status': status.toJson(),
        if (isEnabled != null) 'isEnabled': isEnabled,
      },
      decode: (data) => ActivityDefinitionDto.fromJson(tkwfDecodeMap(data, 'updateActivityDefinition')),
      options: options,
    );
  }
}

class ActivityParticipationCountService extends TkwfService {
  ActivityParticipationCountService(super.context);

  Future<ActivityParticipationCountAggregate?> activityParticipationCount_aggregate({
    ActivityParticipationCountFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<ActivityParticipationCountAggregate?>(
      TkwfOperations.ActivityParticipationCount_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : ActivityParticipationCountAggregate.fromJson(tkwfDecodeMap(data, 'ActivityParticipationCount_aggregate')),
      options: options,
    );
  }

  Future<ActivityParticipationCountConnection?> activityParticipationCount({
    int? first,
    String? after,
    int? last,
    String? before,
    ActivityParticipationCountFilterInput? where,
    List<ActivityParticipationCountSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<ActivityParticipationCountConnection?>(
      TkwfOperations.activityParticipationCount,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : ActivityParticipationCountConnection.fromJson(tkwfDecodeMap(data, 'activityParticipationCount')),
      options: options,
    );
  }
}

class ActivityQueryService extends TkwfService {
  ActivityQueryService(super.context);

  Future<GetActivityDetailResponseDto> activityDetail({
    required GetActivityDetailRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<GetActivityDetailResponseDto>(
      TkwfOperations.activityDetail,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetActivityDetailResponseDto.fromJson(tkwfDecodeMap(data, 'activityDetail')),
      options: options,
    );
  }

  Future<GetActivityListResponseDto> listMemberActivities({
    required GetActivityListRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<GetActivityListResponseDto>(
      TkwfOperations.listMemberActivities,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetActivityListResponseDto.fromJson(tkwfDecodeMap(data, 'listMemberActivities')),
      options: options,
    );
  }
}

class AuditLogEntityDataService extends TkwfService {
  AuditLogEntityDataService(super.context);

  Future<int> cleanup({TkwfCallOptions? options}) {
    return callOperation<int>(
      TkwfOperations.cleanup,
      decode: (data) => tkwfDecodeInt(data, 'cleanup'),
      options: options,
    );
  }

  Future<List<AuditLogDimensionCount>> countByService({
    DateTime? fromUtc,
    DateTime? toUtc,
    required int topN,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<AuditLogDimensionCount>>(
      TkwfOperations.countByService,
      variables: <String, dynamic>{
        if (fromUtc != null) 'fromUtc': tkwfEncodeDateTime(fromUtc),
        if (toUtc != null) 'toUtc': tkwfEncodeDateTime(toUtc),
        'topN': topN,
      },
      decode: (data) => tkwfDecodeListOf<AuditLogDimensionCount>(data, 'countByService', (item, itemPath) => AuditLogDimensionCount.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<List<AuditLogDimensionCount>> countByUser({
    DateTime? fromUtc,
    DateTime? toUtc,
    required int topN,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<AuditLogDimensionCount>>(
      TkwfOperations.countByUser,
      variables: <String, dynamic>{
        if (fromUtc != null) 'fromUtc': tkwfEncodeDateTime(fromUtc),
        if (toUtc != null) 'toUtc': tkwfEncodeDateTime(toUtc),
        'topN': topN,
      },
      decode: (data) => tkwfDecodeListOf<AuditLogDimensionCount>(data, 'countByUser', (item, itemPath) => AuditLogDimensionCount.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<AuditLogDetailDto?> detail({
    required int id,
    TkwfCallOptions? options,
  }) {
    return callOperation<AuditLogDetailDto?>(
      TkwfOperations.detail,
      variables: <String, dynamic>{
        'id': id,
      },
      decode: (data) => data == null ? null : AuditLogDetailDto.fromJson(tkwfDecodeMap(data, 'detail')),
      options: options,
    );
  }

  Future<AuditLogPagedResult> searchLogs({
    required AuditLogQueryInput query,
    TkwfCallOptions? options,
  }) {
    return callOperation<AuditLogPagedResult>(
      TkwfOperations.searchLogs,
      variables: <String, dynamic>{
        'query': query.toJson(),
      },
      decode: (data) => AuditLogPagedResult.fromJson(tkwfDecodeMap(data, 'searchLogs')),
      options: options,
    );
  }

  Future<AuditLogStats> stats({
    DateTime? fromUtc,
    DateTime? toUtc,
    TkwfCallOptions? options,
  }) {
    return callOperation<AuditLogStats>(
      TkwfOperations.stats,
      variables: <String, dynamic>{
        if (fromUtc != null) 'fromUtc': tkwfEncodeDateTime(fromUtc),
        if (toUtc != null) 'toUtc': tkwfEncodeDateTime(toUtc),
      },
      decode: (data) => AuditLogStats.fromJson(tkwfDecodeMap(data, 'stats')),
      options: options,
    );
  }
}

class AuthService extends TkwfService {
  AuthService(super.context);

  Future<RegisterResult> changePasswordSecure({
    required ChangePasswordSecureInput input,
    TkwfCallOptions? options,
  }) {
    return callOperation<RegisterResult>(
      TkwfOperations.changePasswordSecure,
      variables: <String, dynamic>{
        'input': input.toJson(),
      },
      decode: (data) => RegisterResult.fromJson(tkwfDecodeMap(data, 'changePasswordSecure')),
      options: options,
    );
  }

  Future<LoginPayload> loginByContext({
    required LoginContextInput input,
    TkwfCallOptions? options,
  }) {
    return callOperation<LoginPayload>(
      TkwfOperations.loginByContext,
      variables: <String, dynamic>{
        'input': input.toJson(),
      },
      decode: (data) => LoginPayload.fromJson(tkwfDecodeMap(data, 'loginByContext')),
      options: options,
    );
  }

  Future<LoginPayload> loginByPassword({
    required String userName,
    required String password,
    TkwfCallOptions? options,
  }) {
    return callOperation<LoginPayload>(
      TkwfOperations.loginByPassword,
      variables: <String, dynamic>{
        'userName': userName,
        'password': password,
      },
      decode: (data) => LoginPayload.fromJson(tkwfDecodeMap(data, 'loginByPassword')),
      options: options,
    );
  }

  Future<LoginPayload> logout({
    required bool broadcast,
    TkwfCallOptions? options,
  }) {
    return callOperation<LoginPayload>(
      TkwfOperations.logout,
      variables: <String, dynamic>{
        'broadcast': broadcast,
      },
      decode: (data) => LoginPayload.fromJson(tkwfDecodeMap(data, 'logout')),
      options: options,
    );
  }

  Future<RegisterResult> registerSecure({
    required RegisterSecureInput input,
    TkwfCallOptions? options,
  }) {
    return callOperation<RegisterResult>(
      TkwfOperations.registerSecure,
      variables: <String, dynamic>{
        'input': input.toJson(),
      },
      decode: (data) => RegisterResult.fromJson(tkwfDecodeMap(data, 'registerSecure')),
      options: options,
    );
  }

  Future<ChallengeResponse> requestChallenge({
    required String userName,
    TkwfCallOptions? options,
  }) {
    return callOperation<ChallengeResponse>(
      TkwfOperations.requestChallenge,
      variables: <String, dynamic>{
        'userName': userName,
      },
      decode: (data) => ChallengeResponse.fromJson(tkwfDecodeMap(data, 'requestChallenge')),
      options: options,
    );
  }
}

class AuthGrantQueryService extends TkwfService {
  AuthGrantQueryService(super.context);

  Future<GrantsResponse> grants({
    String? appId,
    TkwfCallOptions? options,
  }) {
    return callOperation<GrantsResponse>(
      TkwfOperations.grants,
      variables: <String, dynamic>{
        if (appId != null) 'appId': appId,
      },
      decode: (data) => GrantsResponse.fromJson(tkwfDecodeMap(data, 'grants')),
      options: options,
    );
  }
}

class BalanceActivityManageService extends TkwfService {
  BalanceActivityManageService(super.context);

  Future<BalanceActivityDto> activity({
    required int activityId,
    TkwfCallOptions? options,
  }) {
    return callOperation<BalanceActivityDto>(
      TkwfOperations.activity,
      variables: <String, dynamic>{
        'activityId': activityId,
      },
      decode: (data) => BalanceActivityDto.fromJson(tkwfDecodeMap(data, 'activity')),
      options: options,
    );
  }

  Future<BalanceActivityDto> createActivity({
    required String activityName,
    required double rechargeAmount,
    required double bonusAmount,
    required DateTime validStartTime,
    required DateTime validEndTime,
    String? description,
    int? totalQuantity,
    int? memberLimit,
    required int sortOrder,
    TkwfCallOptions? options,
  }) {
    return callOperation<BalanceActivityDto>(
      TkwfOperations.createActivity,
      variables: <String, dynamic>{
        'activityName': activityName,
        'rechargeAmount': rechargeAmount,
        'bonusAmount': bonusAmount,
        'validStartTime': tkwfEncodeDateTime(validStartTime),
        'validEndTime': tkwfEncodeDateTime(validEndTime),
        if (description != null) 'description': description,
        if (totalQuantity != null) 'totalQuantity': totalQuantity,
        if (memberLimit != null) 'memberLimit': memberLimit,
        'sortOrder': sortOrder,
      },
      decode: (data) => BalanceActivityDto.fromJson(tkwfDecodeMap(data, 'createActivity')),
      options: options,
    );
  }

  Future<bool> deleteActivity({
    required int activityId,
    TkwfCallOptions? options,
  }) {
    return callOperation<bool>(
      TkwfOperations.deleteActivity,
      variables: <String, dynamic>{
        'activityId': activityId,
      },
      decode: (data) => tkwfDecodeBool(data, 'deleteActivity'),
      options: options,
    );
  }

  Future<BalanceActivityListResponseDto> listActivities({
    String? keyword,
    BalanceActivityStatusEnum? status,
    int? page,
    int? pageSize,
    TkwfCallOptions? options,
  }) {
    return callOperation<BalanceActivityListResponseDto>(
      TkwfOperations.listActivities,
      variables: <String, dynamic>{
        if (keyword != null) 'keyword': keyword,
        if (status != null) 'status': status.toJson(),
        if (page != null) 'page': page,
        if (pageSize != null) 'pageSize': pageSize,
      },
      decode: (data) => BalanceActivityListResponseDto.fromJson(tkwfDecodeMap(data, 'listActivities')),
      options: options,
    );
  }

  Future<BalanceActivityDto> toggleActivityStatus({
    required int activityId,
    required bool isEnabled,
    TkwfCallOptions? options,
  }) {
    return callOperation<BalanceActivityDto>(
      TkwfOperations.toggleActivityStatus,
      variables: <String, dynamic>{
        'activityId': activityId,
        'isEnabled': isEnabled,
      },
      decode: (data) => BalanceActivityDto.fromJson(tkwfDecodeMap(data, 'toggleActivityStatus')),
      options: options,
    );
  }

  Future<BalanceActivityDto> updateActivity({
    required int activityId,
    String? activityName,
    double? rechargeAmount,
    double? bonusAmount,
    DateTime? validStartTime,
    DateTime? validEndTime,
    String? description,
    int? totalQuantity,
    int? memberLimit,
    int? sortOrder,
    TkwfCallOptions? options,
  }) {
    return callOperation<BalanceActivityDto>(
      TkwfOperations.updateActivity,
      variables: <String, dynamic>{
        'activityId': activityId,
        if (activityName != null) 'activityName': activityName,
        if (rechargeAmount != null) 'rechargeAmount': rechargeAmount,
        if (bonusAmount != null) 'bonusAmount': bonusAmount,
        if (validStartTime != null) 'validStartTime': tkwfEncodeDateTime(validStartTime),
        if (validEndTime != null) 'validEndTime': tkwfEncodeDateTime(validEndTime),
        if (description != null) 'description': description,
        if (totalQuantity != null) 'totalQuantity': totalQuantity,
        if (memberLimit != null) 'memberLimit': memberLimit,
        if (sortOrder != null) 'sortOrder': sortOrder,
      },
      decode: (data) => BalanceActivityDto.fromJson(tkwfDecodeMap(data, 'updateActivity')),
      options: options,
    );
  }
}

class BalanceLogQueryService extends TkwfService {
  BalanceLogQueryService(super.context);

  Future<GetBalanceLogsResponseDto> queryMemberBalanceLogs({
    required GetBalanceLogsRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<GetBalanceLogsResponseDto>(
      TkwfOperations.queryMemberBalanceLogs,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetBalanceLogsResponseDto.fromJson(tkwfDecodeMap(data, 'queryMemberBalanceLogs')),
      options: options,
    );
  }

  Future<GetMerchantBalanceLogsResponseDto> queryMerchantBalanceLogs({
    required GetMerchantBalanceLogsRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<GetMerchantBalanceLogsResponseDto>(
      TkwfOperations.queryMerchantBalanceLogs,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetMerchantBalanceLogsResponseDto.fromJson(tkwfDecodeMap(data, 'queryMerchantBalanceLogs')),
      options: options,
    );
  }
}

class CashierReconService extends TkwfService {
  CashierReconService(super.context);

  Future<ImportBatchDto?> batchSavePaymentLogs({
    required List<PaymentLogInput> items,
    required String storeUid,
    required int year,
    required int month,
    TkwfCallOptions? options,
  }) {
    return callOperation<ImportBatchDto?>(
      TkwfOperations.batchSavePaymentLogs,
      variables: <String, dynamic>{
        'items': items.map((e) => e.toJson()).toList(),
        'storeUid': storeUid,
        'year': year,
        'month': month,
      },
      decode: (data) => data == null ? null : ImportBatchDto.fromJson(tkwfDecodeMap(data, 'batchSavePaymentLogs')),
      options: options,
    );
  }

  Future<ImportResultOfPaymentLog> loadPayLogsFromExcelAsResultByMonth({
    required String monthStartDate,
    required String ownerName,
    required String ownerUid,
    required CashierSystemTypeEnum cashierSystemType,
    TkwfCallOptions? options,
  }) {
    return callOperation<ImportResultOfPaymentLog>(
      TkwfOperations.loadPayLogsFromExcelAsResultByMonth,
      variables: <String, dynamic>{
        'monthStartDate': monthStartDate,
        'ownerName': ownerName,
        'ownerUid': ownerUid,
        'cashierSystemType': cashierSystemType.toJson(),
      },
      decode: (data) => ImportResultOfPaymentLog.fromJson(tkwfDecodeMap(data, 'loadPayLogsFromExcelAsResultByMonth')),
      options: options,
    );
  }

  Future<List<PaymentLog>> loadPaymentLogs({
    required int year,
    required int month,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<PaymentLog>>(
      TkwfOperations.loadPaymentLogs,
      variables: <String, dynamic>{
        'year': year,
        'month': month,
      },
      decode: (data) => tkwfDecodeListOf<PaymentLog>(data, 'loadPaymentLogs', (item, itemPath) => PaymentLog.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<PaymentLogTemplateModel?> processMonthlyTemplateData({
    required List<PaymentLogInput> paymentLogs,
    required String month,
    required bool statByBusinessDay,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLogTemplateModel?>(
      TkwfOperations.processMonthlyTemplateData,
      variables: <String, dynamic>{
        'paymentLogs': paymentLogs.map((e) => e.toJson()).toList(),
        'month': month,
        'statByBusinessDay': statByBusinessDay,
      },
      decode: (data) => data == null ? null : PaymentLogTemplateModel.fromJson(tkwfDecodeMap(data, 'processMonthlyTemplateData')),
      options: options,
    );
  }
}

class CategorySalesViewService extends TkwfService {
  CategorySalesViewService(super.context);

  Future<CategorySalesViewAggregate?> categorySalesView_aggregate({
    CategorySalesViewFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<CategorySalesViewAggregate?>(
      TkwfOperations.CategorySalesView_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : CategorySalesViewAggregate.fromJson(tkwfDecodeMap(data, 'CategorySalesView_aggregate')),
      options: options,
    );
  }

  Future<CategorySalesViewConnection?> categorySalesView({
    int? first,
    String? after,
    int? last,
    String? before,
    CategorySalesViewFilterInput? where,
    List<CategorySalesViewSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<CategorySalesViewConnection?>(
      TkwfOperations.categorySalesView,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : CategorySalesViewConnection.fromJson(tkwfDecodeMap(data, 'categorySalesView')),
      options: options,
    );
  }
}

class ChannelConfigService extends TkwfService {
  ChannelConfigService(super.context);

  Future<List<WeChatChannelConfigDto>> listChannels({TkwfCallOptions? options}) {
    return callOperation<List<WeChatChannelConfigDto>>(
      TkwfOperations.listChannels,
      decode: (data) => tkwfDecodeListOf<WeChatChannelConfigDto>(data, 'listChannels', (item, itemPath) => WeChatChannelConfigDto.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<int> saveChannel({
    required SaveChannelRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<int>(
      TkwfOperations.saveChannel,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveChannel'),
      options: options,
    );
  }
}

class ClaimCouponService extends TkwfService {
  ClaimCouponService(super.context);

  Future<ClaimCouponResponseDto> claimCoupon({
    required ClaimCouponRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<ClaimCouponResponseDto>(
      TkwfOperations.claimCoupon,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => ClaimCouponResponseDto.fromJson(tkwfDecodeMap(data, 'claimCoupon')),
      options: options,
    );
  }
}

class CouponManageService extends TkwfService {
  CouponManageService(super.context);

  Future<CouponDefinitionDto> coupon({
    required int couponId,
    TkwfCallOptions? options,
  }) {
    return callOperation<CouponDefinitionDto>(
      TkwfOperations.coupon,
      variables: <String, dynamic>{
        'couponId': couponId,
      },
      decode: (data) => CouponDefinitionDto.fromJson(tkwfDecodeMap(data, 'coupon')),
      options: options,
    );
  }

  Future<CouponStatsResponseDto> couponStats({
    required int couponId,
    TkwfCallOptions? options,
  }) {
    return callOperation<CouponStatsResponseDto>(
      TkwfOperations.couponStats,
      variables: <String, dynamic>{
        'couponId': couponId,
      },
      decode: (data) => CouponStatsResponseDto.fromJson(tkwfDecodeMap(data, 'couponStats')),
      options: options,
    );
  }

  Future<CouponDefinitionDto> createCoupon({
    required String couponName,
    required CouponTypeEnum couponType,
    required double faceValue,
    String? description,
    double? discountRate,
    double? minConsumption,
    String? usageDescription,
    int? validDays,
    DateTime? validStartTime,
    DateTime? validEndTime,
    int? totalQuantity,
    int? claimLimit,
    required CouponSourceEnum source,
    required bool isExchangeable,
    required bool isEnabled,
    required int sortOrder,
    TkwfCallOptions? options,
  }) {
    return callOperation<CouponDefinitionDto>(
      TkwfOperations.createCoupon,
      variables: <String, dynamic>{
        'couponName': couponName,
        'couponType': couponType.toJson(),
        'faceValue': faceValue,
        if (description != null) 'description': description,
        if (discountRate != null) 'discountRate': discountRate,
        if (minConsumption != null) 'minConsumption': minConsumption,
        if (usageDescription != null) 'usageDescription': usageDescription,
        if (validDays != null) 'validDays': validDays,
        if (validStartTime != null) 'validStartTime': tkwfEncodeDateTime(validStartTime),
        if (validEndTime != null) 'validEndTime': tkwfEncodeDateTime(validEndTime),
        if (totalQuantity != null) 'totalQuantity': totalQuantity,
        if (claimLimit != null) 'claimLimit': claimLimit,
        'source': source.toJson(),
        'isExchangeable': isExchangeable,
        'isEnabled': isEnabled,
        'sortOrder': sortOrder,
      },
      decode: (data) => CouponDefinitionDto.fromJson(tkwfDecodeMap(data, 'createCoupon')),
      options: options,
    );
  }

  Future<CouponDefinitionListResponseDto> listCoupons({
    String? keyword,
    CouponTypeEnum? couponType,
    int? page,
    int? pageSize,
    TkwfCallOptions? options,
  }) {
    return callOperation<CouponDefinitionListResponseDto>(
      TkwfOperations.listCoupons,
      variables: <String, dynamic>{
        if (keyword != null) 'keyword': keyword,
        if (couponType != null) 'couponType': couponType.toJson(),
        if (page != null) 'page': page,
        if (pageSize != null) 'pageSize': pageSize,
      },
      decode: (data) => CouponDefinitionListResponseDto.fromJson(tkwfDecodeMap(data, 'listCoupons')),
      options: options,
    );
  }

  Future<CouponDefinitionDto> setCouponEnabled({
    required int couponId,
    required bool isEnabled,
    TkwfCallOptions? options,
  }) {
    return callOperation<CouponDefinitionDto>(
      TkwfOperations.setCouponEnabled,
      variables: <String, dynamic>{
        'couponId': couponId,
        'isEnabled': isEnabled,
      },
      decode: (data) => CouponDefinitionDto.fromJson(tkwfDecodeMap(data, 'setCouponEnabled')),
      options: options,
    );
  }

  Future<CouponDefinitionDto> updateCoupon({
    required int couponId,
    String? couponName,
    CouponTypeEnum? couponType,
    double? faceValue,
    String? description,
    double? discountRate,
    double? minConsumption,
    String? usageDescription,
    int? validDays,
    DateTime? validStartTime,
    DateTime? validEndTime,
    int? totalQuantity,
    int? claimLimit,
    bool? isExchangeable,
    int? sortOrder,
    TkwfCallOptions? options,
  }) {
    return callOperation<CouponDefinitionDto>(
      TkwfOperations.updateCoupon,
      variables: <String, dynamic>{
        'couponId': couponId,
        if (couponName != null) 'couponName': couponName,
        if (couponType != null) 'couponType': couponType.toJson(),
        if (faceValue != null) 'faceValue': faceValue,
        if (description != null) 'description': description,
        if (discountRate != null) 'discountRate': discountRate,
        if (minConsumption != null) 'minConsumption': minConsumption,
        if (usageDescription != null) 'usageDescription': usageDescription,
        if (validDays != null) 'validDays': validDays,
        if (validStartTime != null) 'validStartTime': tkwfEncodeDateTime(validStartTime),
        if (validEndTime != null) 'validEndTime': tkwfEncodeDateTime(validEndTime),
        if (totalQuantity != null) 'totalQuantity': totalQuantity,
        if (claimLimit != null) 'claimLimit': claimLimit,
        if (isExchangeable != null) 'isExchangeable': isExchangeable,
        if (sortOrder != null) 'sortOrder': sortOrder,
      },
      decode: (data) => CouponDefinitionDto.fromJson(tkwfDecodeMap(data, 'updateCoupon')),
      options: options,
    );
  }
}

class CouponReconService extends TkwfService {
  CouponReconService(super.context);

  Future<ImportBatchDto> batchSaveCouponReconLogs({
    required List<CouponReconLogInput> items,
    required String storeUid,
    required DateTime startDateTime,
    required DateTime endDateTime,
    TkwfCallOptions? options,
  }) {
    return callOperation<ImportBatchDto>(
      TkwfOperations.batchSaveCouponReconLogs,
      variables: <String, dynamic>{
        'items': items.map((e) => e.toJson()).toList(),
        'storeUid': storeUid,
        'startDateTime': tkwfEncodeDateTime(startDateTime),
        'endDateTime': tkwfEncodeDateTime(endDateTime),
      },
      decode: (data) => ImportBatchDto.fromJson(tkwfDecodeMap(data, 'batchSaveCouponReconLogs')),
      options: options,
    );
  }

  Future<ImportResultOfCouponReconLog> loadCouponReconLogsFromExcel({
    required String inputFilename,
    required String ownerName,
    required String ownerUid,
    required CouponPlatformEnum couponPlatform,
    TkwfCallOptions? options,
  }) {
    return callOperation<ImportResultOfCouponReconLog>(
      TkwfOperations.loadCouponReconLogsFromExcel,
      variables: <String, dynamic>{
        'inputFilename': inputFilename,
        'ownerName': ownerName,
        'ownerUid': ownerUid,
        'couponPlatform': couponPlatform.toJson(),
      },
      decode: (data) => ImportResultOfCouponReconLog.fromJson(tkwfDecodeMap(data, 'loadCouponReconLogsFromExcel')),
      options: options,
    );
  }

  Future<CouponReconTemplateModel> mainCouponRecon({
    required DateTime monthStartDate,
    required String ownerName,
    required String ownerUid,
    required CashierSystemTypeEnum cashierSystemType,
    required CouponPlatformEnum couponPlatform,
    TkwfCallOptions? options,
  }) {
    return callOperation<CouponReconTemplateModel>(
      TkwfOperations.mainCouponRecon,
      variables: <String, dynamic>{
        'monthStartDate': tkwfEncodeDateTime(monthStartDate),
        'ownerName': ownerName,
        'ownerUid': ownerUid,
        'cashierSystemType': cashierSystemType.toJson(),
        'couponPlatform': couponPlatform.toJson(),
      },
      decode: (data) => CouponReconTemplateModel.fromJson(tkwfDecodeMap(data, 'mainCouponRecon')),
      options: options,
    );
  }

  Future<CouponReconTemplateModel> mainCouponReconciliation({
    required List<PaymentLogInput> paymentLogs,
    required List<CouponReconLogInput> couponReconLogs,
    required String startDate,
    required String endDate,
    TkwfCallOptions? options,
  }) {
    return callOperation<CouponReconTemplateModel>(
      TkwfOperations.mainCouponReconciliation,
      variables: <String, dynamic>{
        'paymentLogs': paymentLogs.map((e) => e.toJson()).toList(),
        'couponReconLogs': couponReconLogs.map((e) => e.toJson()).toList(),
        'startDate': startDate,
        'endDate': endDate,
      },
      decode: (data) => CouponReconTemplateModel.fromJson(tkwfDecodeMap(data, 'mainCouponReconciliation')),
      options: options,
    );
  }
}

class CouponReconLogService extends TkwfService {
  CouponReconLogService(super.context);

  Future<CouponReconLogAggregate?> couponReconLog_aggregate({
    CouponReconLogFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<CouponReconLogAggregate?>(
      TkwfOperations.CouponReconLog_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : CouponReconLogAggregate.fromJson(tkwfDecodeMap(data, 'CouponReconLog_aggregate')),
      options: options,
    );
  }

  Future<CouponReconLogConnection?> couponReconLog({
    int? first,
    String? after,
    int? last,
    String? before,
    CouponReconLogFilterInput? where,
    List<CouponReconLogSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<CouponReconLogConnection?>(
      TkwfOperations.couponReconLog,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : CouponReconLogConnection.fromJson(tkwfDecodeMap(data, 'couponReconLog')),
      options: options,
    );
  }

  Future<List<CouponReconLogDto>> queryCouponReconLogs({
    required int first,
    String? after,
    CouponVerificationStatusEnum? status,
    String? keyword,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<CouponReconLogDto>>(
      TkwfOperations.queryCouponReconLogs,
      variables: <String, dynamic>{
        'first': first,
        if (after != null) 'after': after,
        if (status != null) 'status': status.toJson(),
        if (keyword != null) 'keyword': keyword,
      },
      decode: (data) => tkwfDecodeListOf<CouponReconLogDto>(data, 'queryCouponReconLogs', (item, itemPath) => CouponReconLogDto.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }
}

class CouponReconRecordService extends TkwfService {
  CouponReconRecordService(super.context);

  Future<CouponReconRecordAggregate?> couponReconRecord_aggregate({
    CouponReconRecordFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<CouponReconRecordAggregate?>(
      TkwfOperations.CouponReconRecord_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : CouponReconRecordAggregate.fromJson(tkwfDecodeMap(data, 'CouponReconRecord_aggregate')),
      options: options,
    );
  }

  Future<CouponReconRecordConnection?> couponReconRecord({
    int? first,
    String? after,
    int? last,
    String? before,
    CouponReconRecordFilterInput? where,
    List<CouponReconRecordSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<CouponReconRecordConnection?>(
      TkwfOperations.couponReconRecord,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : CouponReconRecordConnection.fromJson(tkwfDecodeMap(data, 'couponReconRecord')),
      options: options,
    );
  }
}

class DrawLotteryService extends TkwfService {
  DrawLotteryService(super.context);

  Future<DrawLotteryResponseDto> drawLottery({
    required DrawLotteryRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<DrawLotteryResponseDto>(
      TkwfOperations.drawLottery,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => DrawLotteryResponseDto.fromJson(tkwfDecodeMap(data, 'drawLottery')),
      options: options,
    );
  }
}

class ExchangeCouponService extends TkwfService {
  ExchangeCouponService(super.context);

  Future<ExchangeCouponResponseDto> exchangeCoupon({
    required ExchangeCouponRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<ExchangeCouponResponseDto>(
      TkwfOperations.exchangeCoupon,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => ExchangeCouponResponseDto.fromJson(tkwfDecodeMap(data, 'exchangeCoupon')),
      options: options,
    );
  }
}

class ExchangePointsService extends TkwfService {
  ExchangePointsService(super.context);

  Future<ExchangePointsResponseDto> exchangePoints({
    required ExchangePointsRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<ExchangePointsResponseDto>(
      TkwfOperations.exchangePoints,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => ExchangePointsResponseDto.fromJson(tkwfDecodeMap(data, 'exchangePoints')),
      options: options,
    );
  }
}

class ExternalTicketRedeemService extends TkwfService {
  ExternalTicketRedeemService(super.context);

  Future<FederatedTicketPayload> redeem({
    required ExternalTicketRedeemRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<FederatedTicketPayload>(
      TkwfOperations.redeem,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => FederatedTicketPayload.fromJson(tkwfDecodeMap(data, 'redeem')),
      options: options,
    );
  }
}

class FeatureManagementApiService extends TkwfService {
  FeatureManagementApiService(super.context);

  Future<List<FeatureDefinition>> featureDefinitions({TkwfCallOptions? options}) {
    return callOperation<List<FeatureDefinition>>(
      TkwfOperations.featureDefinitions,
      decode: (data) => tkwfDecodeListOf<FeatureDefinition>(data, 'featureDefinitions', (item, itemPath) => FeatureDefinition.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<List<FeatureValueEntity>> featureValues({
    String? providerName,
    String? providerKey,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<FeatureValueEntity>>(
      TkwfOperations.featureValues,
      variables: <String, dynamic>{
        if (providerName != null) 'providerName': providerName,
        if (providerKey != null) 'providerKey': providerKey,
      },
      decode: (data) => tkwfDecodeListOf<FeatureValueEntity>(data, 'featureValues', (item, itemPath) => FeatureValueEntity.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }
}

class GetBalanceActivitiesService extends TkwfService {
  GetBalanceActivitiesService(super.context);

  Future<GetBalanceActivitiesResponseDto> balanceActivities({
    required GetBalanceActivitiesRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<GetBalanceActivitiesResponseDto>(
      TkwfOperations.balanceActivities,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetBalanceActivitiesResponseDto.fromJson(tkwfDecodeMap(data, 'balanceActivities')),
      options: options,
    );
  }
}

class GetCouponDetailService extends TkwfService {
  GetCouponDetailService(super.context);

  Future<GetCouponDetailResponseDto> couponDetail({
    required GetCouponDetailRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<GetCouponDetailResponseDto>(
      TkwfOperations.couponDetail,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetCouponDetailResponseDto.fromJson(tkwfDecodeMap(data, 'couponDetail')),
      options: options,
    );
  }
}

class GetCouponListService extends TkwfService {
  GetCouponListService(super.context);

  Future<GetCouponDefinitionListResponseDto> claimCenter({
    required GetClaimCenterRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<GetCouponDefinitionListResponseDto>(
      TkwfOperations.claimCenter,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetCouponDefinitionListResponseDto.fromJson(tkwfDecodeMap(data, 'claimCenter')),
      options: options,
    );
  }

  Future<GetCouponDefinitionListResponseDto> exchangeableCoupons({
    required GetExchangeRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<GetCouponDefinitionListResponseDto>(
      TkwfOperations.exchangeableCoupons,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetCouponDefinitionListResponseDto.fromJson(tkwfDecodeMap(data, 'exchangeableCoupons')),
      options: options,
    );
  }

  Future<GetCouponListResponseDto> myCoupons({
    required GetMyCouponsRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<GetCouponListResponseDto>(
      TkwfOperations.myCoupons,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetCouponListResponseDto.fromJson(tkwfDecodeMap(data, 'myCoupons')),
      options: options,
    );
  }
}

class GetMembersService extends TkwfService {
  GetMembersService(super.context);

  Future<GetMembersResponseDto> listMembers({
    required GetMembersRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<GetMembersResponseDto>(
      TkwfOperations.listMembers,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetMembersResponseDto.fromJson(tkwfDecodeMap(data, 'listMembers')),
      options: options,
    );
  }
}

class GetPointsLogsService extends TkwfService {
  GetPointsLogsService(super.context);

  Future<GetPointsLogsResponseDto> pointsLogs({
    required GetPointsLogsRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<GetPointsLogsResponseDto>(
      TkwfOperations.pointsLogs,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetPointsLogsResponseDto.fromJson(tkwfDecodeMap(data, 'pointsLogs')),
      options: options,
    );
  }
}

class ImportBatchService extends TkwfService {
  ImportBatchService(super.context);

  Future<ImportBatchAggregate?> importBatch_aggregate({
    ImportBatchFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<ImportBatchAggregate?>(
      TkwfOperations.ImportBatch_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : ImportBatchAggregate.fromJson(tkwfDecodeMap(data, 'ImportBatch_aggregate')),
      options: options,
    );
  }

  Future<ImportBatchConnection?> importBatch({
    int? first,
    String? after,
    int? last,
    String? before,
    ImportBatchFilterInput? where,
    List<ImportBatchSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<ImportBatchConnection?>(
      TkwfOperations.importBatch,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : ImportBatchConnection.fromJson(tkwfDecodeMap(data, 'importBatch')),
      options: options,
    );
  }
}

class ImportBatchManageService extends TkwfService {
  ImportBatchManageService(super.context);

  Future<ImportBatchStatsDto> batchStats({TkwfCallOptions? options}) {
    return callOperation<ImportBatchStatsDto>(
      TkwfOperations.batchStats,
      decode: (data) => ImportBatchStatsDto.fromJson(tkwfDecodeMap(data, 'batchStats')),
      options: options,
    );
  }

  Future<bool> changeBatchStatus({
    required String batchId,
    required int newStatus,
    TkwfCallOptions? options,
  }) {
    return callOperation<bool>(
      TkwfOperations.changeBatchStatus,
      variables: <String, dynamic>{
        'batchId': batchId,
        'newStatus': newStatus,
      },
      decode: (data) => tkwfDecodeBool(data, 'changeBatchStatus'),
      options: options,
    );
  }

  Future<bool> deleteBatchWithData({
    required String batchId,
    TkwfCallOptions? options,
  }) {
    return callOperation<bool>(
      TkwfOperations.deleteBatchWithData,
      variables: <String, dynamic>{
        'batchId': batchId,
      },
      decode: (data) => tkwfDecodeBool(data, 'deleteBatchWithData'),
      options: options,
    );
  }

  Future<ImportBatchListResponseDto> listImportBatches({
    int? statusFilter,
    required int page,
    required int pageSize,
    TkwfCallOptions? options,
  }) {
    return callOperation<ImportBatchListResponseDto>(
      TkwfOperations.listImportBatches,
      variables: <String, dynamic>{
        if (statusFilter != null) 'statusFilter': statusFilter,
        'page': page,
        'pageSize': pageSize,
      },
      decode: (data) => ImportBatchListResponseDto.fromJson(tkwfDecodeMap(data, 'listImportBatches')),
      options: options,
    );
  }

  Future<bool> softDeleteBatch({
    required String batchId,
    TkwfCallOptions? options,
  }) {
    return callOperation<bool>(
      TkwfOperations.softDeleteBatch,
      variables: <String, dynamic>{
        'batchId': batchId,
      },
      decode: (data) => tkwfDecodeBool(data, 'softDeleteBatch'),
      options: options,
    );
  }
}

class LegacyPasswordMigrationAuditService extends TkwfService {
  LegacyPasswordMigrationAuditService(super.context);

  Future<LegacyPasswordMigrationAuditResult> audit({
    int? sampleLimit,
    TkwfCallOptions? options,
  }) {
    return callOperation<LegacyPasswordMigrationAuditResult>(
      TkwfOperations.audit,
      variables: <String, dynamic>{
        if (sampleLimit != null) 'sampleLimit': sampleLimit,
      },
      decode: (data) => LegacyPasswordMigrationAuditResult.fromJson(tkwfDecodeMap(data, 'audit')),
      options: options,
    );
  }
}

class LogQueryService extends TkwfService {
  LogQueryService(super.context);

  Future<List<InteractionLogEntity>> listInteractions({
    required String channelId,
    String? openId,
    DateTime? from,
    DateTime? to,
    int? triggerType,
    String? msgId,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<InteractionLogEntity>>(
      TkwfOperations.listInteractions,
      variables: <String, dynamic>{
        'channelId': channelId,
        if (openId != null) 'openId': openId,
        if (from != null) 'from': tkwfEncodeDateTime(from),
        if (to != null) 'to': tkwfEncodeDateTime(to),
        if (triggerType != null) 'triggerType': triggerType,
        if (msgId != null) 'msgId': msgId,
      },
      decode: (data) => tkwfDecodeListOf<InteractionLogEntity>(data, 'listInteractions', (item, itemPath) => InteractionLogEntity.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<List<MenuPublishLogEntity>> listPublishLogs({
    required String channelId,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<MenuPublishLogEntity>>(
      TkwfOperations.listPublishLogs,
      variables: <String, dynamic>{
        'channelId': channelId,
      },
      decode: (data) => tkwfDecodeListOf<MenuPublishLogEntity>(data, 'listPublishLogs', (item, itemPath) => MenuPublishLogEntity.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }
}

class LotteryActivityManageService extends TkwfService {
  LotteryActivityManageService(super.context);

  Future<LotteryActivityListResponseDto> listLotteryActivities({
    int? page,
    int? pageSize,
    TkwfCallOptions? options,
  }) {
    return callOperation<LotteryActivityListResponseDto>(
      TkwfOperations.listLotteryActivities,
      variables: <String, dynamic>{
        if (page != null) 'page': page,
        if (pageSize != null) 'pageSize': pageSize,
      },
      decode: (data) => LotteryActivityListResponseDto.fromJson(tkwfDecodeMap(data, 'listLotteryActivities')),
      options: options,
    );
  }

  Future<GetLotteryRecordsResponseDto> listLotteryRecords({
    required GetLotteryRecordsRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<GetLotteryRecordsResponseDto>(
      TkwfOperations.listLotteryRecords,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetLotteryRecordsResponseDto.fromJson(tkwfDecodeMap(data, 'listLotteryRecords')),
      options: options,
    );
  }

  Future<LotteryActivityDetailResponseDto> lotteryActivity({
    required int lotteryActivityId,
    TkwfCallOptions? options,
  }) {
    return callOperation<LotteryActivityDetailResponseDto>(
      TkwfOperations.lotteryActivity,
      variables: <String, dynamic>{
        'lotteryActivityId': lotteryActivityId,
      },
      decode: (data) => LotteryActivityDetailResponseDto.fromJson(tkwfDecodeMap(data, 'lotteryActivity')),
      options: options,
    );
  }

  Future<LotteryActivityStatsResponseDto> lotteryActivityStats({
    required int lotteryActivityId,
    TkwfCallOptions? options,
  }) {
    return callOperation<LotteryActivityStatsResponseDto>(
      TkwfOperations.lotteryActivityStats,
      variables: <String, dynamic>{
        'lotteryActivityId': lotteryActivityId,
      },
      decode: (data) => LotteryActivityStatsResponseDto.fromJson(tkwfDecodeMap(data, 'lotteryActivityStats')),
      options: options,
    );
  }

  Future<List<LotteryPrizeDto>> saveLotteryPrizes({
    required int lotteryActivityId,
    required List<SaveLotteryPrizeRequestDtoInput> prizes,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<LotteryPrizeDto>>(
      TkwfOperations.saveLotteryPrizes,
      variables: <String, dynamic>{
        'lotteryActivityId': lotteryActivityId,
        'prizes': prizes.map((e) => e.toJson()).toList(),
      },
      decode: (data) => tkwfDecodeListOf<LotteryPrizeDto>(data, 'saveLotteryPrizes', (item, itemPath) => LotteryPrizeDto.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<LotteryActivityDto> setLotteryActivityEnabled({
    required int lotteryActivityId,
    required bool isEnabled,
    TkwfCallOptions? options,
  }) {
    return callOperation<LotteryActivityDto>(
      TkwfOperations.setLotteryActivityEnabled,
      variables: <String, dynamic>{
        'lotteryActivityId': lotteryActivityId,
        'isEnabled': isEnabled,
      },
      decode: (data) => LotteryActivityDto.fromJson(tkwfDecodeMap(data, 'setLotteryActivityEnabled')),
      options: options,
    );
  }

  Future<LotteryActivityDto> updateLotteryActivity({
    required int lotteryActivityId,
    LotteryTemplateEnum? templateType,
    double? costPoints,
    String? costPointsType,
    int? dailyLimit,
    int? totalLimit,
    String? description,
    TkwfCallOptions? options,
  }) {
    return callOperation<LotteryActivityDto>(
      TkwfOperations.updateLotteryActivity,
      variables: <String, dynamic>{
        'lotteryActivityId': lotteryActivityId,
        if (templateType != null) 'templateType': templateType.toJson(),
        if (costPoints != null) 'costPoints': costPoints,
        if (costPointsType != null) 'costPointsType': costPointsType,
        if (dailyLimit != null) 'dailyLimit': dailyLimit,
        if (totalLimit != null) 'totalLimit': totalLimit,
        if (description != null) 'description': description,
      },
      decode: (data) => LotteryActivityDto.fromJson(tkwfDecodeMap(data, 'updateLotteryActivity')),
      options: options,
    );
  }
}

class MaterialService extends TkwfService {
  MaterialService(super.context);

  Future<List<MaterialEntity>> listMaterials({
    int? kind,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<MaterialEntity>>(
      TkwfOperations.listMaterials,
      variables: <String, dynamic>{
        if (kind != null) 'kind': kind,
      },
      decode: (data) => tkwfDecodeListOf<MaterialEntity>(data, 'listMaterials', (item, itemPath) => MaterialEntity.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<int> saveMaterial({
    required MaterialEntityInput material,
    TkwfCallOptions? options,
  }) {
    return callOperation<int>(
      TkwfOperations.saveMaterial,
      variables: <String, dynamic>{
        'material': material.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveMaterial'),
      options: options,
    );
  }
}

class MemberService extends TkwfService {
  MemberService(super.context);

  Future<List<MemberLevelConfig>> levelConfig({
    required String merchantUId,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<MemberLevelConfig>>(
      TkwfOperations.levelConfig,
      variables: <String, dynamic>{
        'merchantUId': merchantUId,
      },
      decode: (data) => tkwfDecodeListOf<MemberLevelConfig>(data, 'levelConfig', (item, itemPath) => MemberLevelConfig.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<int> myPoints({
    required String memberUId,
    TkwfCallOptions? options,
  }) {
    return callOperation<int>(
      TkwfOperations.myPoints,
      variables: <String, dynamic>{
        'memberUId': memberUId,
      },
      decode: (data) => tkwfDecodeInt(data, 'myPoints'),
      options: options,
    );
  }

  Future<MemberInfoDto> myPointsDetail({
    required String memberUId,
    TkwfCallOptions? options,
  }) {
    return callOperation<MemberInfoDto>(
      TkwfOperations.myPointsDetail,
      variables: <String, dynamic>{
        'memberUId': memberUId,
      },
      decode: (data) => MemberInfoDto.fromJson(tkwfDecodeMap(data, 'myPointsDetail')),
      options: options,
    );
  }

  Future<MemberInfoDto> myProfile({
    required String memberUId,
    TkwfCallOptions? options,
  }) {
    return callOperation<MemberInfoDto>(
      TkwfOperations.myProfile,
      variables: <String, dynamic>{
        'memberUId': memberUId,
      },
      decode: (data) => MemberInfoDto.fromJson(tkwfDecodeMap(data, 'myProfile')),
      options: options,
    );
  }

  Future<List<MemberPointsLogDto>> pointsLog({
    required String memberUId,
    required int first,
    int? afterId,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<MemberPointsLogDto>>(
      TkwfOperations.pointsLog,
      variables: <String, dynamic>{
        'memberUId': memberUId,
        'first': first,
        if (afterId != null) 'afterId': afterId,
      },
      decode: (data) => tkwfDecodeListOf<MemberPointsLogDto>(data, 'pointsLog', (item, itemPath) => MemberPointsLogDto.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<MemberInfoDto> updateProfile({
    required String memberUId,
    String? nickName,
    String? avatar,
    GenderEnum? gender,
    DateTime? birthdayDate,
    TkwfCallOptions? options,
  }) {
    return callOperation<MemberInfoDto>(
      TkwfOperations.updateProfile,
      variables: <String, dynamic>{
        'memberUId': memberUId,
        if (nickName != null) 'nickName': nickName,
        if (avatar != null) 'avatar': avatar,
        if (gender != null) 'gender': gender.toJson(),
        if (birthdayDate != null) 'birthdayDate': tkwfEncodeDateTime(birthdayDate),
      },
      decode: (data) => MemberInfoDto.fromJson(tkwfDecodeMap(data, 'updateProfile')),
      options: options,
    );
  }
}

class MemberCountService extends TkwfService {
  MemberCountService(super.context);

  Future<MemberCountAggregate?> memberCount_aggregate({
    MemberCountFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<MemberCountAggregate?>(
      TkwfOperations.MemberCount_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : MemberCountAggregate.fromJson(tkwfDecodeMap(data, 'MemberCount_aggregate')),
      options: options,
    );
  }

  Future<MemberCountConnection?> memberCount({
    int? first,
    String? after,
    int? last,
    String? before,
    MemberCountFilterInput? where,
    List<MemberCountSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<MemberCountConnection?>(
      TkwfOperations.memberCount,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : MemberCountConnection.fromJson(tkwfDecodeMap(data, 'memberCount')),
      options: options,
    );
  }
}

class MemberNewByDateViewService extends TkwfService {
  MemberNewByDateViewService(super.context);

  Future<MemberNewByDateViewAggregate?> memberNewByDateView_aggregate({
    MemberNewByDateViewFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<MemberNewByDateViewAggregate?>(
      TkwfOperations.MemberNewByDateView_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : MemberNewByDateViewAggregate.fromJson(tkwfDecodeMap(data, 'MemberNewByDateView_aggregate')),
      options: options,
    );
  }

  Future<MemberNewByDateViewConnection?> memberNewByDateView({
    int? first,
    String? after,
    int? last,
    String? before,
    MemberNewByDateViewFilterInput? where,
    List<MemberNewByDateViewSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<MemberNewByDateViewConnection?>(
      TkwfOperations.memberNewByDateView,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : MemberNewByDateViewConnection.fromJson(tkwfDecodeMap(data, 'memberNewByDateView')),
      options: options,
    );
  }
}

class MemberSourceDistViewService extends TkwfService {
  MemberSourceDistViewService(super.context);

  Future<MemberSourceDistViewAggregate?> memberSourceDistView_aggregate({
    MemberSourceDistViewFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<MemberSourceDistViewAggregate?>(
      TkwfOperations.MemberSourceDistView_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : MemberSourceDistViewAggregate.fromJson(tkwfDecodeMap(data, 'MemberSourceDistView_aggregate')),
      options: options,
    );
  }

  Future<MemberSourceDistViewConnection?> memberSourceDistView({
    int? first,
    String? after,
    int? last,
    String? before,
    MemberSourceDistViewFilterInput? where,
    List<MemberSourceDistViewSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<MemberSourceDistViewConnection?>(
      TkwfOperations.memberSourceDistView,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : MemberSourceDistViewConnection.fromJson(tkwfDecodeMap(data, 'memberSourceDistView')),
      options: options,
    );
  }
}

class MenuService extends TkwfService {
  MenuService(super.context);

  Future<WeChatSelfMenuInfoResult?> current({
    required String channelId,
    TkwfCallOptions? options,
  }) {
    return callOperation<WeChatSelfMenuInfoResult?>(
      TkwfOperations.current,
      variables: <String, dynamic>{
        'channelId': channelId,
      },
      decode: (data) => data == null ? null : WeChatSelfMenuInfoResult.fromJson(tkwfDecodeMap(data, 'current')),
      options: options,
    );
  }

  Future<List<MenuVersionEntity>> listVersions({
    required String channelId,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<MenuVersionEntity>>(
      TkwfOperations.listVersions,
      variables: <String, dynamic>{
        'channelId': channelId,
      },
      decode: (data) => tkwfDecodeListOf<MenuVersionEntity>(data, 'listVersions', (item, itemPath) => MenuVersionEntity.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<WeChatSelfMenuInfoResult?> publish({
    required String channelId,
    required PublishMenuRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<WeChatSelfMenuInfoResult?>(
      TkwfOperations.publish,
      variables: <String, dynamic>{
        'channelId': channelId,
        'request': request.toJson(),
      },
      decode: (data) => data == null ? null : WeChatSelfMenuInfoResult.fromJson(tkwfDecodeMap(data, 'publish')),
      options: options,
    );
  }

  Future<WeChatSelfMenuInfoResult?> rollback({
    required String channelId,
    required RollbackMenuRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<WeChatSelfMenuInfoResult?>(
      TkwfOperations.rollback,
      variables: <String, dynamic>{
        'channelId': channelId,
        'request': request.toJson(),
      },
      decode: (data) => data == null ? null : WeChatSelfMenuInfoResult.fromJson(tkwfDecodeMap(data, 'rollback')),
      options: options,
    );
  }
}

class MerchantInfoService extends TkwfService {
  MerchantInfoService(super.context);

  Future<MerchantInfoAggregate?> merchantInfo_aggregate({
    MerchantInfoFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<MerchantInfoAggregate?>(
      TkwfOperations.MerchantInfo_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : MerchantInfoAggregate.fromJson(tkwfDecodeMap(data, 'MerchantInfo_aggregate')),
      options: options,
    );
  }

  Future<MerchantInfoConnection?> merchantInfo({
    int? first,
    String? after,
    int? last,
    String? before,
    MerchantInfoFilterInput? where,
    List<MerchantInfoSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<MerchantInfoConnection?>(
      TkwfOperations.merchantInfo,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : MerchantInfoConnection.fromJson(tkwfDecodeMap(data, 'merchantInfo')),
      options: options,
    );
  }
}

class MerchantInfoListService extends TkwfService {
  MerchantInfoListService(super.context);

  Future<MerchantListResponseDto> listMerchantInfos({
    int? status,
    String? keyword,
    required int page,
    required int pageSize,
    TkwfCallOptions? options,
  }) {
    return callOperation<MerchantListResponseDto>(
      TkwfOperations.listMerchantInfos,
      variables: <String, dynamic>{
        if (status != null) 'status': status,
        if (keyword != null) 'keyword': keyword,
        'page': page,
        'pageSize': pageSize,
      },
      decode: (data) => MerchantListResponseDto.fromJson(tkwfDecodeMap(data, 'listMerchantInfos')),
      options: options,
    );
  }
}

class MerchantProfileService extends TkwfService {
  MerchantProfileService(super.context);

  Future<MerchantFinanceSummaryDto> merchantFinanceSummary({TkwfCallOptions? options}) {
    return callOperation<MerchantFinanceSummaryDto>(
      TkwfOperations.merchantFinanceSummary,
      decode: (data) => MerchantFinanceSummaryDto.fromJson(tkwfDecodeMap(data, 'merchantFinanceSummary')),
      options: options,
    );
  }

  Future<MerchantProfileDto> myMerchantInfo({TkwfCallOptions? options}) {
    return callOperation<MerchantProfileDto>(
      TkwfOperations.myMerchantInfo,
      decode: (data) => MerchantProfileDto.fromJson(tkwfDecodeMap(data, 'myMerchantInfo')),
      options: options,
    );
  }
}

class MerchantUserService extends TkwfService {
  MerchantUserService(super.context);

  Future<MerchantUserInfoDto> createMerchantUser({
    required String merchantUid,
    required String userName,
    required String nickName,
    required String mobile,
    String? email,
    String? department,
    String? roles,
    TkwfCallOptions? options,
  }) {
    return callOperation<MerchantUserInfoDto>(
      TkwfOperations.createMerchantUser,
      variables: <String, dynamic>{
        'merchantUid': merchantUid,
        'userName': userName,
        'nickName': nickName,
        'mobile': mobile,
        if (email != null) 'email': email,
        if (department != null) 'department': department,
        if (roles != null) 'roles': roles,
      },
      decode: (data) => MerchantUserInfoDto.fromJson(tkwfDecodeMap(data, 'createMerchantUser')),
      options: options,
    );
  }

  Future<MerchantUserListResponseDto> listMerchantUsers({
    String? keyword,
    required int page,
    required int pageSize,
    TkwfCallOptions? options,
  }) {
    return callOperation<MerchantUserListResponseDto>(
      TkwfOperations.listMerchantUsers,
      variables: <String, dynamic>{
        if (keyword != null) 'keyword': keyword,
        'page': page,
        'pageSize': pageSize,
      },
      decode: (data) => MerchantUserListResponseDto.fromJson(tkwfDecodeMap(data, 'listMerchantUsers')),
      options: options,
    );
  }

  Future<MerchantUserInfoDto> lockMerchantUser({
    required String userUId,
    TkwfCallOptions? options,
  }) {
    return callOperation<MerchantUserInfoDto>(
      TkwfOperations.lockMerchantUser,
      variables: <String, dynamic>{
        'userUId': userUId,
      },
      decode: (data) => MerchantUserInfoDto.fromJson(tkwfDecodeMap(data, 'lockMerchantUser')),
      options: options,
    );
  }

  Future<MerchantUserInfoDto> unlockMerchantUser({
    required String userUId,
    TkwfCallOptions? options,
  }) {
    return callOperation<MerchantUserInfoDto>(
      TkwfOperations.unlockMerchantUser,
      variables: <String, dynamic>{
        'userUId': userUId,
      },
      decode: (data) => MerchantUserInfoDto.fromJson(tkwfDecodeMap(data, 'unlockMerchantUser')),
      options: options,
    );
  }

  Future<MerchantUserInfoDto> updateMerchantUser({
    required String userUId,
    String? nickName,
    String? mobile,
    String? email,
    String? department,
    String? roles,
    TkwfCallOptions? options,
  }) {
    return callOperation<MerchantUserInfoDto>(
      TkwfOperations.updateMerchantUser,
      variables: <String, dynamic>{
        'userUId': userUId,
        if (nickName != null) 'nickName': nickName,
        if (mobile != null) 'mobile': mobile,
        if (email != null) 'email': email,
        if (department != null) 'department': department,
        if (roles != null) 'roles': roles,
      },
      decode: (data) => MerchantUserInfoDto.fromJson(tkwfDecodeMap(data, 'updateMerchantUser')),
      options: options,
    );
  }
}

class MerchantUserInfoService extends TkwfService {
  MerchantUserInfoService(super.context);

  Future<MerchantUserInfoAggregate?> merchantUserInfo_aggregate({
    MerchantUserInfoFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<MerchantUserInfoAggregate?>(
      TkwfOperations.MerchantUserInfo_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : MerchantUserInfoAggregate.fromJson(tkwfDecodeMap(data, 'MerchantUserInfo_aggregate')),
      options: options,
    );
  }

  Future<MerchantUserInfoConnection?> merchantUserInfo({
    int? first,
    String? after,
    int? last,
    String? before,
    MerchantUserInfoFilterInput? where,
    List<MerchantUserInfoSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<MerchantUserInfoConnection?>(
      TkwfOperations.merchantUserInfo,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : MerchantUserInfoConnection.fromJson(tkwfDecodeMap(data, 'merchantUserInfo')),
      options: options,
    );
  }
}

class MessageGatewayService extends TkwfService {
  MessageGatewayService(super.context);

  Future<bool> deleteEndpoint({
    required int id,
    TkwfCallOptions? options,
  }) {
    return callOperation<bool>(
      TkwfOperations.deleteEndpoint,
      variables: <String, dynamic>{
        'id': id,
      },
      decode: (data) => tkwfDecodeBool(data, 'deleteEndpoint'),
      options: options,
    );
  }

  Future<bool> deleteRouteRule({
    required int ruleId,
    TkwfCallOptions? options,
  }) {
    return callOperation<bool>(
      TkwfOperations.deleteRouteRule,
      variables: <String, dynamic>{
        'ruleId': ruleId,
      },
      decode: (data) => tkwfDecodeBool(data, 'deleteRouteRule'),
      options: options,
    );
  }

  Future<WeChatGatewayStatusDto> gatewayStatus({TkwfCallOptions? options}) {
    return callOperation<WeChatGatewayStatusDto>(
      TkwfOperations.gatewayStatus,
      decode: (data) => WeChatGatewayStatusDto.fromJson(tkwfDecodeMap(data, 'gatewayStatus')),
      options: options,
    );
  }

  Future<List<DownstreamEndpointDto>> listEndpoints({
    required String channelId,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<DownstreamEndpointDto>>(
      TkwfOperations.listEndpoints,
      variables: <String, dynamic>{
        'channelId': channelId,
      },
      decode: (data) => tkwfDecodeListOf<DownstreamEndpointDto>(data, 'listEndpoints', (item, itemPath) => DownstreamEndpointDto.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<List<MessageForwardLogEntity>> listForwardLogs({
    required String channelId,
    DateTime? from,
    DateTime? to,
    String? msgId,
    int? forwardLogId,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<MessageForwardLogEntity>>(
      TkwfOperations.listForwardLogs,
      variables: <String, dynamic>{
        'channelId': channelId,
        if (from != null) 'from': tkwfEncodeDateTime(from),
        if (to != null) 'to': tkwfEncodeDateTime(to),
        if (msgId != null) 'msgId': msgId,
        if (forwardLogId != null) 'forwardLogId': forwardLogId,
      },
      decode: (data) => tkwfDecodeListOf<MessageForwardLogEntity>(data, 'listForwardLogs', (item, itemPath) => MessageForwardLogEntity.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<List<MessageRouteRuleEntity>> listRouteRules({
    required String channelId,
    String? msgType,
    String? eventType,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<MessageRouteRuleEntity>>(
      TkwfOperations.listRouteRules,
      variables: <String, dynamic>{
        'channelId': channelId,
        if (msgType != null) 'msgType': msgType,
        if (eventType != null) 'eventType': eventType,
      },
      decode: (data) => tkwfDecodeListOf<MessageRouteRuleEntity>(data, 'listRouteRules', (item, itemPath) => MessageRouteRuleEntity.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<int> saveEndpoint({
    required SaveEndpointRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<int>(
      TkwfOperations.saveEndpoint,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveEndpoint'),
      options: options,
    );
  }

  Future<int> saveRouteRule({
    required MessageRouteRuleEntityInput rule,
    TkwfCallOptions? options,
  }) {
    return callOperation<int>(
      TkwfOperations.saveRouteRule,
      variables: <String, dynamic>{
        'rule': rule.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveRouteRule'),
      options: options,
    );
  }
}

class MfaLoginFacadeService extends TkwfService {
  MfaLoginFacadeService(super.context);

  Future<MfaLoginResult> begin({
    required String userName,
    required String password,
    String? merchantId,
    TkwfCallOptions? options,
  }) {
    return callOperation<MfaLoginResult>(
      TkwfOperations.begin,
      variables: <String, dynamic>{
        'userName': userName,
        'password': password,
        if (merchantId != null) 'merchantId': merchantId,
      },
      decode: (data) => MfaLoginResult.fromJson(tkwfDecodeMap(data, 'begin')),
      options: options,
    );
  }

  Future<MfaLoginResult> verifyMfaChallenge({
    required String pendingTicket,
    required String code,
    String? merchantId,
    TkwfCallOptions? options,
  }) {
    return callOperation<MfaLoginResult>(
      TkwfOperations.verifyMfaChallenge,
      variables: <String, dynamic>{
        'pendingTicket': pendingTicket,
        'code': code,
        if (merchantId != null) 'merchantId': merchantId,
      },
      decode: (data) => MfaLoginResult.fromJson(tkwfDecodeMap(data, 'verifyMfaChallenge')),
      options: options,
    );
  }
}

class OAuthTicketService extends TkwfService {
  OAuthTicketService(super.context);

  Future<TokenResponse> exchange({
    required TicketExchangeRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<TokenResponse>(
      TkwfOperations.exchange,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => TokenResponse.fromJson(tkwfDecodeMap(data, 'exchange')),
      options: options,
    );
  }

  Future<String> issue({
    required OAuthTicketIssueRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<String>(
      TkwfOperations.issue,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeString(data, 'issue'),
      options: options,
    );
  }
}

class OperationOverviewService extends TkwfService {
  OperationOverviewService(super.context);

  Future<AnalysisSummaryDto> analysisSummary({
    String? date,
    TkwfCallOptions? options,
  }) {
    return callOperation<AnalysisSummaryDto>(
      TkwfOperations.analysisSummary,
      variables: <String, dynamic>{
        if (date != null) 'date': date,
      },
      decode: (data) => AnalysisSummaryDto.fromJson(tkwfDecodeMap(data, 'analysisSummary')),
      options: options,
    );
  }

  Future<List<TrendPointDto>> analysisTrend({
    required String metric,
    required String groupBy,
    required String bizDate,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<TrendPointDto>>(
      TkwfOperations.analysisTrend,
      variables: <String, dynamic>{
        'metric': metric,
        'groupBy': groupBy,
        'bizDate': bizDate,
      },
      decode: (data) => tkwfDecodeListOf<TrendPointDto>(data, 'analysisTrend', (item, itemPath) => TrendPointDto.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<List<ActivityOverviewItemDto>> currentActivities({
    required String bizDate,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<ActivityOverviewItemDto>>(
      TkwfOperations.currentActivities,
      variables: <String, dynamic>{
        'bizDate': bizDate,
      },
      decode: (data) => tkwfDecodeListOf<ActivityOverviewItemDto>(data, 'currentActivities', (item, itemPath) => ActivityOverviewItemDto.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<OperationOverviewDto> operationOverview({
    required String bizDate,
    TkwfCallOptions? options,
  }) {
    return callOperation<OperationOverviewDto>(
      TkwfOperations.operationOverview,
      variables: <String, dynamic>{
        'bizDate': bizDate,
      },
      decode: (data) => OperationOverviewDto.fromJson(tkwfDecodeMap(data, 'operationOverview')),
      options: options,
    );
  }

  Future<List<StoreOperationRankingDto>> storeRankingByBizDate({
    required String bizDate,
    required int top,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<StoreOperationRankingDto>>(
      TkwfOperations.storeRankingByBizDate,
      variables: <String, dynamic>{
        'bizDate': bizDate,
        'top': top,
      },
      decode: (data) => tkwfDecodeListOf<StoreOperationRankingDto>(data, 'storeRankingByBizDate', (item, itemPath) => StoreOperationRankingDto.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }
}

class OperationsConfigService extends TkwfService {
  OperationsConfigService(super.context);

  Future<ArticleReplyOpsConfigEntityDto?> articleReply({TkwfCallOptions? options}) {
    return callOperation<ArticleReplyOpsConfigEntityDto?>(
      TkwfOperations.articleReply,
      decode: (data) => data == null ? null : ArticleReplyOpsConfigEntityDto.fromJson(tkwfDecodeMap(data, 'articleReply')),
      options: options,
    );
  }

  Future<DegradeOpsConfigEntityDto?> degrade({TkwfCallOptions? options}) {
    return callOperation<DegradeOpsConfigEntityDto?>(
      TkwfOperations.degrade,
      decode: (data) => data == null ? null : DegradeOpsConfigEntityDto.fromJson(tkwfDecodeMap(data, 'degrade')),
      options: options,
    );
  }

  Future<ReplyTextOpsConfigEntityDto?> replyText({TkwfCallOptions? options}) {
    return callOperation<ReplyTextOpsConfigEntityDto?>(
      TkwfOperations.replyText,
      decode: (data) => data == null ? null : ReplyTextOpsConfigEntityDto.fromJson(tkwfDecodeMap(data, 'replyText')),
      options: options,
    );
  }

  Future<int> saveArticleReply({
    required SaveOpsConfigArticleReplyRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<int>(
      TkwfOperations.saveArticleReply,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveArticleReply'),
      options: options,
    );
  }

  Future<int> saveDegrade({
    required SaveOpsConfigDegradeRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<int>(
      TkwfOperations.saveDegrade,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveDegrade'),
      options: options,
    );
  }

  Future<int> saveReplyText({
    required SaveOpsConfigReplyTextRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<int>(
      TkwfOperations.saveReplyText,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveReplyText'),
      options: options,
    );
  }

  Future<int> saveTicket({
    required SaveOpsConfigTicketRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<int>(
      TkwfOperations.saveTicket,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveTicket'),
      options: options,
    );
  }

  Future<int> saveWeakIdentity({
    required SaveOpsConfigWeakIdentityRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<int>(
      TkwfOperations.saveWeakIdentity,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveWeakIdentity'),
      options: options,
    );
  }

  Future<TicketOpsConfigEntityDto?> ticket({TkwfCallOptions? options}) {
    return callOperation<TicketOpsConfigEntityDto?>(
      TkwfOperations.ticket,
      decode: (data) => data == null ? null : TicketOpsConfigEntityDto.fromJson(tkwfDecodeMap(data, 'ticket')),
      options: options,
    );
  }

  Future<WeakIdentityOpsConfigEntityDto?> weakIdentity({TkwfCallOptions? options}) {
    return callOperation<WeakIdentityOpsConfigEntityDto?>(
      TkwfOperations.weakIdentity,
      decode: (data) => data == null ? null : WeakIdentityOpsConfigEntityDto.fromJson(tkwfDecodeMap(data, 'weakIdentity')),
      options: options,
    );
  }
}

class ParticipateActivityService extends TkwfService {
  ParticipateActivityService(super.context);

  Future<ParticipateActivityResponseDto> participate({
    required ParticipateActivityRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<ParticipateActivityResponseDto>(
      TkwfOperations.participate,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => ParticipateActivityResponseDto.fromJson(tkwfDecodeMap(data, 'participate')),
      options: options,
    );
  }
}

class PasswordLoginService extends TkwfService {
  PasswordLoginService(super.context);

  Future<TokenResponse> login({
    required PasswordLoginRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<TokenResponse>(
      TkwfOperations.login,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => TokenResponse.fromJson(tkwfDecodeMap(data, 'login')),
      options: options,
    );
  }
}

class PasswordResetFacadeService extends TkwfService {
  PasswordResetFacadeService(super.context);

  Future<bool> complete({
    required String identifier,
    required String phone,
    required String code,
    required String newPassword,
    TkwfCallOptions? options,
  }) {
    return callOperation<bool>(
      TkwfOperations.complete,
      variables: <String, dynamic>{
        'identifier': identifier,
        'phone': phone,
        'code': code,
        'newPassword': newPassword,
      },
      decode: (data) => tkwfDecodeBool(data, 'complete'),
      options: options,
    );
  }

  Future<String> initiate({
    required String identifier,
    TkwfCallOptions? options,
  }) {
    return callOperation<String>(
      TkwfOperations.initiate,
      variables: <String, dynamic>{
        'identifier': identifier,
      },
      decode: (data) => tkwfDecodeString(data, 'initiate'),
      options: options,
    );
  }
}

class PaymentLogService extends TkwfService {
  PaymentLogService(super.context);

  Future<PaymentLogAggregate?> paymentLog_aggregate({
    PaymentLogFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLogAggregate?>(
      TkwfOperations.PaymentLog_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : PaymentLogAggregate.fromJson(tkwfDecodeMap(data, 'PaymentLog_aggregate')),
      options: options,
    );
  }

  Future<PaymentLogConnection?> paymentLog({
    int? first,
    String? after,
    int? last,
    String? before,
    PaymentLogFilterInput? where,
    List<PaymentLogSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLogConnection?>(
      TkwfOperations.paymentLog,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : PaymentLogConnection.fromJson(tkwfDecodeMap(data, 'paymentLog')),
      options: options,
    );
  }
}

class PaymentLogDailyStatViewService extends TkwfService {
  PaymentLogDailyStatViewService(super.context);

  Future<PaymentLogDailyStatViewAggregate?> paymentLogDailyStatView_aggregate({
    PaymentLogDailyStatViewFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLogDailyStatViewAggregate?>(
      TkwfOperations.PaymentLogDailyStatView_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : PaymentLogDailyStatViewAggregate.fromJson(tkwfDecodeMap(data, 'PaymentLogDailyStatView_aggregate')),
      options: options,
    );
  }

  Future<PaymentLogDailyStatViewConnection?> paymentLogDailyStatView({
    int? first,
    String? after,
    int? last,
    String? before,
    PaymentLogDailyStatViewFilterInput? where,
    List<PaymentLogDailyStatViewSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLogDailyStatViewConnection?>(
      TkwfOperations.paymentLogDailyStatView,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : PaymentLogDailyStatViewConnection.fromJson(tkwfDecodeMap(data, 'paymentLogDailyStatView')),
      options: options,
    );
  }
}

class PaymentLogFinanceService extends TkwfService {
  PaymentLogFinanceService(super.context);

  Future<PaymentLogFinanceAggregate?> paymentLogFinance_aggregate({
    PaymentLogFinanceFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLogFinanceAggregate?>(
      TkwfOperations.PaymentLogFinance_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : PaymentLogFinanceAggregate.fromJson(tkwfDecodeMap(data, 'PaymentLogFinance_aggregate')),
      options: options,
    );
  }

  Future<PaymentLogFinanceConnection?> paymentLogFinance({
    int? first,
    String? after,
    int? last,
    String? before,
    PaymentLogFinanceFilterInput? where,
    List<PaymentLogFinanceSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLogFinanceConnection?>(
      TkwfOperations.paymentLogFinance,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : PaymentLogFinanceConnection.fromJson(tkwfDecodeMap(data, 'paymentLogFinance')),
      options: options,
    );
  }
}

class PaymentLogQueryService extends TkwfService {
  PaymentLogQueryService(super.context);

  Future<PaymentLogStatsDto> paymentLogStats({
    String? datePreset,
    DateTime? startDate,
    DateTime? endDate,
    String? paymentMethod,
    String? projectName,
    String? groupName,
    String? tags,
    String? keyword,
    String? memoKeyword,
    double? minAmount,
    double? maxAmount,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLogStatsDto>(
      TkwfOperations.paymentLogStats,
      variables: <String, dynamic>{
        if (datePreset != null) 'datePreset': datePreset,
        if (startDate != null) 'startDate': tkwfEncodeDateTime(startDate),
        if (endDate != null) 'endDate': tkwfEncodeDateTime(endDate),
        if (paymentMethod != null) 'paymentMethod': paymentMethod,
        if (projectName != null) 'projectName': projectName,
        if (groupName != null) 'groupName': groupName,
        if (tags != null) 'tags': tags,
        if (keyword != null) 'keyword': keyword,
        if (memoKeyword != null) 'memoKeyword': memoKeyword,
        if (minAmount != null) 'minAmount': minAmount,
        if (maxAmount != null) 'maxAmount': maxAmount,
      },
      decode: (data) => PaymentLogStatsDto.fromJson(tkwfDecodeMap(data, 'paymentLogStats')),
      options: options,
    );
  }

  Future<PaymentMethodDistResponseDto> paymentMethodDistribution({
    String? datePreset,
    DateTime? startDate,
    DateTime? endDate,
    String? paymentMethod,
    String? projectName,
    String? groupName,
    String? tags,
    String? keyword,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentMethodDistResponseDto>(
      TkwfOperations.paymentMethodDistribution,
      variables: <String, dynamic>{
        if (datePreset != null) 'datePreset': datePreset,
        if (startDate != null) 'startDate': tkwfEncodeDateTime(startDate),
        if (endDate != null) 'endDate': tkwfEncodeDateTime(endDate),
        if (paymentMethod != null) 'paymentMethod': paymentMethod,
        if (projectName != null) 'projectName': projectName,
        if (groupName != null) 'groupName': groupName,
        if (tags != null) 'tags': tags,
        if (keyword != null) 'keyword': keyword,
      },
      decode: (data) => PaymentMethodDistResponseDto.fromJson(tkwfDecodeMap(data, 'paymentMethodDistribution')),
      options: options,
    );
  }

  Future<PaymentTrendResponseDto> paymentTrend({
    String? datePreset,
    DateTime? startDate,
    DateTime? endDate,
    String? paymentMethod,
    String? projectName,
    String? groupName,
    String? tags,
    String? keyword,
    required String groupBy,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentTrendResponseDto>(
      TkwfOperations.paymentTrend,
      variables: <String, dynamic>{
        if (datePreset != null) 'datePreset': datePreset,
        if (startDate != null) 'startDate': tkwfEncodeDateTime(startDate),
        if (endDate != null) 'endDate': tkwfEncodeDateTime(endDate),
        if (paymentMethod != null) 'paymentMethod': paymentMethod,
        if (projectName != null) 'projectName': projectName,
        if (groupName != null) 'groupName': groupName,
        if (tags != null) 'tags': tags,
        if (keyword != null) 'keyword': keyword,
        'groupBy': groupBy,
      },
      decode: (data) => PaymentTrendResponseDto.fromJson(tkwfDecodeMap(data, 'paymentTrend')),
      options: options,
    );
  }

  Future<PagedResultOfPaymentLogViewDto> queryPaymentLogs({
    String? datePreset,
    DateTime? startDate,
    DateTime? endDate,
    String? paymentMethod,
    String? projectName,
    String? groupName,
    String? tags,
    String? keyword,
    String? memoKeyword,
    double? minAmount,
    double? maxAmount,
    String? sortField,
    bool? sortDesc,
    required int page,
    required int pageSize,
    TkwfCallOptions? options,
  }) {
    return callOperation<PagedResultOfPaymentLogViewDto>(
      TkwfOperations.queryPaymentLogs,
      variables: <String, dynamic>{
        if (datePreset != null) 'datePreset': datePreset,
        if (startDate != null) 'startDate': tkwfEncodeDateTime(startDate),
        if (endDate != null) 'endDate': tkwfEncodeDateTime(endDate),
        if (paymentMethod != null) 'paymentMethod': paymentMethod,
        if (projectName != null) 'projectName': projectName,
        if (groupName != null) 'groupName': groupName,
        if (tags != null) 'tags': tags,
        if (keyword != null) 'keyword': keyword,
        if (memoKeyword != null) 'memoKeyword': memoKeyword,
        if (minAmount != null) 'minAmount': minAmount,
        if (maxAmount != null) 'maxAmount': maxAmount,
        if (sortField != null) 'sortField': sortField,
        if (sortDesc != null) 'sortDesc': sortDesc,
        'page': page,
        'pageSize': pageSize,
      },
      decode: (data) => PagedResultOfPaymentLogViewDto.fromJson(tkwfDecodeMap(data, 'queryPaymentLogs')),
      options: options,
    );
  }
}

class PaymentLogStatViewService extends TkwfService {
  PaymentLogStatViewService(super.context);

  Future<PaymentLogStatViewAggregate?> paymentLogStatView_aggregate({
    PaymentLogStatViewFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLogStatViewAggregate?>(
      TkwfOperations.PaymentLogStatView_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : PaymentLogStatViewAggregate.fromJson(tkwfDecodeMap(data, 'PaymentLogStatView_aggregate')),
      options: options,
    );
  }

  Future<PaymentLogStatViewConnection?> paymentLogStatView({
    int? first,
    String? after,
    int? last,
    String? before,
    PaymentLogStatViewFilterInput? where,
    List<PaymentLogStatViewSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLogStatViewConnection?>(
      TkwfOperations.paymentLogStatView,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : PaymentLogStatViewConnection.fromJson(tkwfDecodeMap(data, 'paymentLogStatView')),
      options: options,
    );
  }
}

class PaymentLogViewService extends TkwfService {
  PaymentLogViewService(super.context);

  Future<PaymentLogViewAggregate?> paymentLogView_aggregate({
    PaymentLogViewFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLogViewAggregate?>(
      TkwfOperations.PaymentLogView_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : PaymentLogViewAggregate.fromJson(tkwfDecodeMap(data, 'PaymentLogView_aggregate')),
      options: options,
    );
  }

  Future<PaymentLogViewConnection?> paymentLogView({
    int? first,
    String? after,
    int? last,
    String? before,
    PaymentLogViewFilterInput? where,
    List<PaymentLogViewSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLogViewConnection?>(
      TkwfOperations.paymentLogView,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : PaymentLogViewConnection.fromJson(tkwfDecodeMap(data, 'paymentLogView')),
      options: options,
    );
  }
}

class PermissionGrantEntityDataService extends TkwfService {
  PermissionGrantEntityDataService(super.context);

  Future<List<PermissionGrantEntityDto>> byPermissionName({
    required String permissionName,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<PermissionGrantEntityDto>>(
      TkwfOperations.byPermissionName,
      variables: <String, dynamic>{
        'permissionName': permissionName,
      },
      decode: (data) => tkwfDecodeListOf<PermissionGrantEntityDto>(data, 'byPermissionName', (item, itemPath) => PermissionGrantEntityDto.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<List<PermissionGrantEntityDto>> byProvider({
    required String providerName,
    required String providerKey,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<PermissionGrantEntityDto>>(
      TkwfOperations.byProvider,
      variables: <String, dynamic>{
        'providerName': providerName,
        'providerKey': providerKey,
      },
      decode: (data) => tkwfDecodeListOf<PermissionGrantEntityDto>(data, 'byProvider', (item, itemPath) => PermissionGrantEntityDto.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<PermissionGrantEntityDto?> grant({
    required String permissionName,
    required String providerName,
    required String providerKey,
    TkwfCallOptions? options,
  }) {
    return callOperation<PermissionGrantEntityDto?>(
      TkwfOperations.grant,
      variables: <String, dynamic>{
        'permissionName': permissionName,
        'providerName': providerName,
        'providerKey': providerKey,
      },
      decode: (data) => data == null ? null : PermissionGrantEntityDto.fromJson(tkwfDecodeMap(data, 'grant')),
      options: options,
    );
  }

  Future<bool> revokeGrant({
    required String permissionName,
    required String providerName,
    required String providerKey,
    TkwfCallOptions? options,
  }) {
    return callOperation<bool>(
      TkwfOperations.revokeGrant,
      variables: <String, dynamic>{
        'permissionName': permissionName,
        'providerName': providerName,
        'providerKey': providerKey,
      },
      decode: (data) => tkwfDecodeBool(data, 'revokeGrant'),
      options: options,
    );
  }

  Future<PermissionGrantEntityDto> setGrant({
    required String permissionName,
    required String providerName,
    required String providerKey,
    required bool isGranted,
    TkwfCallOptions? options,
  }) {
    return callOperation<PermissionGrantEntityDto>(
      TkwfOperations.setGrant,
      variables: <String, dynamic>{
        'permissionName': permissionName,
        'providerName': providerName,
        'providerKey': providerKey,
        'isGranted': isGranted,
      },
      decode: (data) => PermissionGrantEntityDto.fromJson(tkwfDecodeMap(data, 'setGrant')),
      options: options,
    );
  }
}

class RechargeService extends TkwfService {
  RechargeService(super.context);

  Future<RechargeResponseDto> recharge({
    required RechargeRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<RechargeResponseDto>(
      TkwfOperations.recharge,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => RechargeResponseDto.fromJson(tkwfDecodeMap(data, 'recharge')),
      options: options,
    );
  }
}

class ReconRecordQueryService extends TkwfService {
  ReconRecordQueryService(super.context);

  Future<ReconRecordListResponseDto> listReconRecords({
    int? riskFilter,
    int? matchFilter,
    required int page,
    required int pageSize,
    TkwfCallOptions? options,
  }) {
    return callOperation<ReconRecordListResponseDto>(
      TkwfOperations.listReconRecords,
      variables: <String, dynamic>{
        if (riskFilter != null) 'riskFilter': riskFilter,
        if (matchFilter != null) 'matchFilter': matchFilter,
        'page': page,
        'pageSize': pageSize,
      },
      decode: (data) => ReconRecordListResponseDto.fromJson(tkwfDecodeMap(data, 'listReconRecords')),
      options: options,
    );
  }
}

class ReplyRuleService extends TkwfService {
  ReplyRuleService(super.context);

  Future<List<ReplyRuleEntity>> listReplyRules({
    required String channelId,
    int? sceneType,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<ReplyRuleEntity>>(
      TkwfOperations.listReplyRules,
      variables: <String, dynamic>{
        'channelId': channelId,
        if (sceneType != null) 'sceneType': sceneType,
      },
      decode: (data) => tkwfDecodeListOf<ReplyRuleEntity>(data, 'listReplyRules', (item, itemPath) => ReplyRuleEntity.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }

  Future<int> saveReplyRule({
    required ReplyRuleEntityInput rule,
    TkwfCallOptions? options,
  }) {
    return callOperation<int>(
      TkwfOperations.saveReplyRule,
      variables: <String, dynamic>{
        'rule': rule.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveReplyRule'),
      options: options,
    );
  }
}

class SalesTrendAnalyticsService extends TkwfService {
  SalesTrendAnalyticsService(super.context);

  Future<DailySalesTrendPayloadDto> dailySalesTrend({
    required String startDate,
    required String endDate,
    TkwfCallOptions? options,
  }) {
    return callOperation<DailySalesTrendPayloadDto>(
      TkwfOperations.dailySalesTrend,
      variables: <String, dynamic>{
        'startDate': startDate,
        'endDate': endDate,
      },
      decode: (data) => DailySalesTrendPayloadDto.fromJson(tkwfDecodeMap(data, 'dailySalesTrend')),
      options: options,
    );
  }
}

class ShareActivityManageService extends TkwfService {
  ShareActivityManageService(super.context);

  Future<GetInviteRecordsResponseDto> listInviteRecords({
    required GetInviteRecordsRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<GetInviteRecordsResponseDto>(
      TkwfOperations.listInviteRecords,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetInviteRecordsResponseDto.fromJson(tkwfDecodeMap(data, 'listInviteRecords')),
      options: options,
    );
  }

  Future<ShareActivityListResponseDto> listShareActivities({
    int? page,
    int? pageSize,
    TkwfCallOptions? options,
  }) {
    return callOperation<ShareActivityListResponseDto>(
      TkwfOperations.listShareActivities,
      variables: <String, dynamic>{
        if (page != null) 'page': page,
        if (pageSize != null) 'pageSize': pageSize,
      },
      decode: (data) => ShareActivityListResponseDto.fromJson(tkwfDecodeMap(data, 'listShareActivities')),
      options: options,
    );
  }

  Future<ShareActivityDto> setShareActivityEnabled({
    required int shareActivityId,
    required bool isEnabled,
    TkwfCallOptions? options,
  }) {
    return callOperation<ShareActivityDto>(
      TkwfOperations.setShareActivityEnabled,
      variables: <String, dynamic>{
        'shareActivityId': shareActivityId,
        'isEnabled': isEnabled,
      },
      decode: (data) => ShareActivityDto.fromJson(tkwfDecodeMap(data, 'setShareActivityEnabled')),
      options: options,
    );
  }

  Future<ShareActivityDto> shareActivity({
    required int shareActivityId,
    TkwfCallOptions? options,
  }) {
    return callOperation<ShareActivityDto>(
      TkwfOperations.shareActivity,
      variables: <String, dynamic>{
        'shareActivityId': shareActivityId,
      },
      decode: (data) => ShareActivityDto.fromJson(tkwfDecodeMap(data, 'shareActivity')),
      options: options,
    );
  }

  Future<ShareActivityStatsResponseDto> shareActivityStats({
    required int shareActivityId,
    TkwfCallOptions? options,
  }) {
    return callOperation<ShareActivityStatsResponseDto>(
      TkwfOperations.shareActivityStats,
      variables: <String, dynamic>{
        'shareActivityId': shareActivityId,
      },
      decode: (data) => ShareActivityStatsResponseDto.fromJson(tkwfDecodeMap(data, 'shareActivityStats')),
      options: options,
    );
  }

  Future<ShareActivityDto> updateShareActivity({
    required int shareActivityId,
    String? shareTitle,
    String? shareDescription,
    String? shareIcon,
    String? shareLink,
    String? rewardDescription,
    double? inviteRewardPoints,
    int? dailyShareLimit,
    TkwfCallOptions? options,
  }) {
    return callOperation<ShareActivityDto>(
      TkwfOperations.updateShareActivity,
      variables: <String, dynamic>{
        'shareActivityId': shareActivityId,
        if (shareTitle != null) 'shareTitle': shareTitle,
        if (shareDescription != null) 'shareDescription': shareDescription,
        if (shareIcon != null) 'shareIcon': shareIcon,
        if (shareLink != null) 'shareLink': shareLink,
        if (rewardDescription != null) 'rewardDescription': rewardDescription,
        if (inviteRewardPoints != null) 'inviteRewardPoints': inviteRewardPoints,
        if (dailyShareLimit != null) 'dailyShareLimit': dailyShareLimit,
      },
      decode: (data) => ShareActivityDto.fromJson(tkwfDecodeMap(data, 'updateShareActivity')),
      options: options,
    );
  }
}

class ShareInviteRankingService extends TkwfService {
  ShareInviteRankingService(super.context);

  Future<ShareInviteRankingAggregate?> shareInviteRanking_aggregate({
    ShareInviteRankingFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<ShareInviteRankingAggregate?>(
      TkwfOperations.ShareInviteRanking_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : ShareInviteRankingAggregate.fromJson(tkwfDecodeMap(data, 'ShareInviteRanking_aggregate')),
      options: options,
    );
  }

  Future<ShareInviteRankingConnection?> shareInviteRanking({
    int? first,
    String? after,
    int? last,
    String? before,
    ShareInviteRankingFilterInput? where,
    List<ShareInviteRankingSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<ShareInviteRankingConnection?>(
      TkwfOperations.shareInviteRanking,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : ShareInviteRankingConnection.fromJson(tkwfDecodeMap(data, 'shareInviteRanking')),
      options: options,
    );
  }
}

class SmsVerificationService extends TkwfService {
  SmsVerificationService(super.context);

  Future<SmsVerifyResponse> verifyCode({
    required SmsVerifyRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<SmsVerifyResponse>(
      TkwfOperations.verifyCode,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => SmsVerifyResponse.fromJson(tkwfDecodeMap(data, 'verifyCode')),
      options: options,
    );
  }
}

class StoreCountService extends TkwfService {
  StoreCountService(super.context);

  Future<StoreCountAggregate?> storeCount_aggregate({
    StoreCountFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<StoreCountAggregate?>(
      TkwfOperations.StoreCount_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : StoreCountAggregate.fromJson(tkwfDecodeMap(data, 'StoreCount_aggregate')),
      options: options,
    );
  }

  Future<StoreCountConnection?> storeCount({
    int? first,
    String? after,
    int? last,
    String? before,
    StoreCountFilterInput? where,
    List<StoreCountSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<StoreCountConnection?>(
      TkwfOperations.storeCount,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : StoreCountConnection.fromJson(tkwfDecodeMap(data, 'storeCount')),
      options: options,
    );
  }
}

class StoreInfoService extends TkwfService {
  StoreInfoService(super.context);

  Future<StoreInfoDto> createStore({
    required String name,
    required String contactName,
    required String contactPhone,
    required String businessTime,
    required String address,
    bool? isMainStore,
    int? crossNightHour,
    TkwfCallOptions? options,
  }) {
    return callOperation<StoreInfoDto>(
      TkwfOperations.createStore,
      variables: <String, dynamic>{
        'name': name,
        'contactName': contactName,
        'contactPhone': contactPhone,
        'businessTime': businessTime,
        'address': address,
        if (isMainStore != null) 'isMainStore': isMainStore,
        if (crossNightHour != null) 'crossNightHour': crossNightHour,
      },
      decode: (data) => StoreInfoDto.fromJson(tkwfDecodeMap(data, 'createStore')),
      options: options,
    );
  }

  Future<StoreListResponseDto> listStores({
    String? name,
    bool? isMainStore,
    required int page,
    required int pageSize,
    TkwfCallOptions? options,
  }) {
    return callOperation<StoreListResponseDto>(
      TkwfOperations.listStores,
      variables: <String, dynamic>{
        if (name != null) 'name': name,
        if (isMainStore != null) 'isMainStore': isMainStore,
        'page': page,
        'pageSize': pageSize,
      },
      decode: (data) => StoreListResponseDto.fromJson(tkwfDecodeMap(data, 'listStores')),
      options: options,
    );
  }

  Future<StoreInfoDto> store({
    required int storeId,
    TkwfCallOptions? options,
  }) {
    return callOperation<StoreInfoDto>(
      TkwfOperations.store,
      variables: <String, dynamic>{
        'storeId': storeId,
      },
      decode: (data) => StoreInfoDto.fromJson(tkwfDecodeMap(data, 'store')),
      options: options,
    );
  }

  Future<StoreInfoDto> updateStore({
    required int storeId,
    String? name,
    String? contactName,
    String? contactPhone,
    String? businessTime,
    String? address,
    bool? isMainStore,
    int? crossNightHour,
    TkwfCallOptions? options,
  }) {
    return callOperation<StoreInfoDto>(
      TkwfOperations.updateStore,
      variables: <String, dynamic>{
        'storeId': storeId,
        if (name != null) 'name': name,
        if (contactName != null) 'contactName': contactName,
        if (contactPhone != null) 'contactPhone': contactPhone,
        if (businessTime != null) 'businessTime': businessTime,
        if (address != null) 'address': address,
        if (isMainStore != null) 'isMainStore': isMainStore,
        if (crossNightHour != null) 'crossNightHour': crossNightHour,
      },
      decode: (data) => StoreInfoDto.fromJson(tkwfDecodeMap(data, 'updateStore')),
      options: options,
    );
  }
}

class StoreRankingViewService extends TkwfService {
  StoreRankingViewService(super.context);

  Future<StoreRankingViewAggregate?> storeRankingView_aggregate({
    StoreRankingViewFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<StoreRankingViewAggregate?>(
      TkwfOperations.StoreRankingView_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : StoreRankingViewAggregate.fromJson(tkwfDecodeMap(data, 'StoreRankingView_aggregate')),
      options: options,
    );
  }

  Future<StoreRankingViewConnection?> storeRankingView({
    int? first,
    String? after,
    int? last,
    String? before,
    StoreRankingViewFilterInput? where,
    List<StoreRankingViewSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<StoreRankingViewConnection?>(
      TkwfOperations.storeRankingView,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (last != null) 'last': last,
        if (before != null) 'before': before,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : StoreRankingViewConnection.fromJson(tkwfDecodeMap(data, 'storeRankingView')),
      options: options,
    );
  }
}

class SubmitShareService extends TkwfService {
  SubmitShareService(super.context);

  Future<SubmitShareResponseDto> submitShare({
    required SubmitShareRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<SubmitShareResponseDto>(
      TkwfOperations.submitShare,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => SubmitShareResponseDto.fromJson(tkwfDecodeMap(data, 'submitShare')),
      options: options,
    );
  }
}

class SubscriptionStatService extends TkwfService {
  SubscriptionStatService(super.context);

  Future<SubscriptionStatSummaryDto> summary({
    required String channelId,
    required DateTime from,
    required DateTime to,
    String? source,
    TkwfCallOptions? options,
  }) {
    return callOperation<SubscriptionStatSummaryDto>(
      TkwfOperations.summary,
      variables: <String, dynamic>{
        'channelId': channelId,
        'from': tkwfEncodeDateTime(from),
        'to': tkwfEncodeDateTime(to),
        if (source != null) 'source': source,
      },
      decode: (data) => SubscriptionStatSummaryDto.fromJson(tkwfDecodeMap(data, 'summary')),
      options: options,
    );
  }

  Future<List<SubscriptionStatPointDto>> trend({
    required String channelId,
    required DateTime from,
    required DateTime to,
    String? source,
    TkwfCallOptions? options,
  }) {
    return callOperation<List<SubscriptionStatPointDto>>(
      TkwfOperations.trend,
      variables: <String, dynamic>{
        'channelId': channelId,
        'from': tkwfEncodeDateTime(from),
        'to': tkwfEncodeDateTime(to),
        if (source != null) 'source': source,
      },
      decode: (data) => tkwfDecodeListOf<SubscriptionStatPointDto>(data, 'trend', (item, itemPath) => SubscriptionStatPointDto.fromJson(tkwfDecodeMap(item, itemPath))),
      options: options,
    );
  }
}

class TokenService extends TkwfService {
  TokenService(super.context);

  Future<VerifyResponse> currentTokenInfo({TkwfCallOptions? options}) {
    return callOperation<VerifyResponse>(
      TkwfOperations.currentTokenInfo,
      decode: (data) => VerifyResponse.fromJson(tkwfDecodeMap(data, 'currentTokenInfo')),
      options: options,
    );
  }

  Future<TokenIssueResult> issueToken({
    required TokenIssueRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<TokenIssueResult>(
      TkwfOperations.issueToken,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => TokenIssueResult.fromJson(tkwfDecodeMap(data, 'issueToken')),
      options: options,
    );
  }

  Future<TokenResponse> refreshToken({
    required RefreshRequestInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<TokenResponse>(
      TkwfOperations.refreshToken,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => TokenResponse.fromJson(tkwfDecodeMap(data, 'refreshToken')),
      options: options,
    );
  }

  Future<TokenValidationResult> validateToken({
    required String accessToken,
    TkwfCallOptions? options,
  }) {
    return callOperation<TokenValidationResult>(
      TkwfOperations.validateToken,
      variables: <String, dynamic>{
        'accessToken': accessToken,
      },
      decode: (data) => TokenValidationResult.fromJson(tkwfDecodeMap(data, 'validateToken')),
      options: options,
    );
  }
}

class UserService extends TkwfService {
  UserService(super.context);

  Future<bool> changeMyPassword({
    required String oldPwd,
    required String newPwd,
    TkwfCallOptions? options,
  }) {
    return callOperation<bool>(
      TkwfOperations.changeMyPassword,
      variables: <String, dynamic>{
        'oldPwd': oldPwd,
        'newPwd': newPwd,
      },
      decode: (data) => tkwfDecodeBool(data, 'changeMyPassword'),
      options: options,
    );
  }

  Future<UserInfoDto> myUserInfo({TkwfCallOptions? options}) {
    return callOperation<UserInfoDto>(
      TkwfOperations.myUserInfo,
      decode: (data) => UserInfoDto.fromJson(tkwfDecodeMap(data, 'myUserInfo')),
      options: options,
    );
  }

  Future<UserInfoDto> updateMyUserInfo({
    String? nickName,
    String? mobile,
    String? email,
    String? avatar,
    TkwfCallOptions? options,
  }) {
    return callOperation<UserInfoDto>(
      TkwfOperations.updateMyUserInfo,
      variables: <String, dynamic>{
        if (nickName != null) 'nickName': nickName,
        if (mobile != null) 'mobile': mobile,
        if (email != null) 'email': email,
        if (avatar != null) 'avatar': avatar,
      },
      decode: (data) => UserInfoDto.fromJson(tkwfDecodeMap(data, 'updateMyUserInfo')),
      options: options,
    );
  }
}

class VerifyActivityService extends TkwfService {
  VerifyActivityService(super.context);

  Future<VerifyActivityResponseDto> verify({
    required VerifyActivityRequestDtoInput request,
    TkwfCallOptions? options,
  }) {
    return callOperation<VerifyActivityResponseDto>(
      TkwfOperations.verify,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => VerifyActivityResponseDto.fromJson(tkwfDecodeMap(data, 'verify')),
      options: options,
    );
  }
}

class WeChatOperationsStatusService extends TkwfService {
  WeChatOperationsStatusService(super.context);

  Future<WeChatOperationsStatusDto> statusSummary({
    required String channelId,
    TkwfCallOptions? options,
  }) {
    return callOperation<WeChatOperationsStatusDto>(
      TkwfOperations.statusSummary,
      variables: <String, dynamic>{
        'channelId': channelId,
      },
      decode: (data) => WeChatOperationsStatusDto.fromJson(tkwfDecodeMap(data, 'statusSummary')),
      options: options,
    );
  }
}
