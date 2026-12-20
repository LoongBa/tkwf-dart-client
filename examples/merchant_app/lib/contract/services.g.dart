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
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ActivityDefinitionDto>(
      TkwfOperations.activityDefinition,
      variables: <String, dynamic>{
        'activityId': activityId,
      },
      decode: (data) => ActivityDefinitionDto.fromJson(tkwfDecodeMap(data, 'activityDefinition')),
      cancel: cancelToken,
    );
  }

  Future<ActivityDefinitionDto> createActivityDefinition({
    required String title,
    required ActivityCategoryEnum category,
    required ActivityTypeEnum type_,
    String? description,
    DateTime? startTime,
    DateTime? endTime,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<ActivityListResponseDto> listActivityDefinitions({
    ActivityStatusEnum? status,
    int? page,
    int? pageSize,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ActivityListResponseDto>(
      TkwfOperations.listActivityDefinitions,
      variables: <String, dynamic>{
        if (status != null) 'status': status.toJson(),
        if (page != null) 'page': page,
        if (pageSize != null) 'pageSize': pageSize,
      },
      decode: (data) => ActivityListResponseDto.fromJson(tkwfDecodeMap(data, 'listActivityDefinitions')),
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class ActivityParticipationCountService extends TkwfService {
  ActivityParticipationCountService(super.context);

  Future<ActivityParticipationCountAggregate?> activityParticipationCount_aggregate({
    ActivityParticipationCountFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ActivityParticipationCountAggregate?>(
      TkwfOperations.ActivityParticipationCount_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : ActivityParticipationCountAggregate.fromJson(tkwfDecodeMap(data, 'ActivityParticipationCount_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<ActivityParticipationCountConnection?> activityParticipationCount({
    int? first,
    String? after,
    int? last,
    String? before,
    ActivityParticipationCountFilterInput? where,
    List<ActivityParticipationCountSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class ActivityQueryService extends TkwfService {
  ActivityQueryService(super.context);

  Future<GetActivityDetailResponseDto> activityDetail({
    required GetActivityDetailRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<GetActivityDetailResponseDto>(
      TkwfOperations.activityDetail,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetActivityDetailResponseDto.fromJson(tkwfDecodeMap(data, 'activityDetail')),
      cancel: cancelToken,
    );
  }

  Future<GetActivityListResponseDto> listMemberActivities({
    required GetActivityListRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<GetActivityListResponseDto>(
      TkwfOperations.listMemberActivities,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetActivityListResponseDto.fromJson(tkwfDecodeMap(data, 'listMemberActivities')),
      cancel: cancelToken,
    );
  }
}

class AuditLogEntityDataService extends TkwfService {
  AuditLogEntityDataService(super.context);

  Future<int> cleanup({TkwfCancelToken? cancelToken}) {
    return callOperation<int>(
      TkwfOperations.cleanup,
      decode: (data) => tkwfDecodeInt(data, 'cleanup'),
      cancel: cancelToken,
    );
  }

  Future<List<AuditLogDimensionCount>> countByService({
    DateTime? fromUtc,
    DateTime? toUtc,
    required int topN,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<AuditLogDimensionCount>>(
      TkwfOperations.countByService,
      variables: <String, dynamic>{
        if (fromUtc != null) 'fromUtc': tkwfEncodeDateTime(fromUtc),
        if (toUtc != null) 'toUtc': tkwfEncodeDateTime(toUtc),
        'topN': topN,
      },
      decode: (data) => tkwfDecodeListOf<AuditLogDimensionCount>(data, 'countByService', (item, itemPath) => AuditLogDimensionCount.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<List<AuditLogDimensionCount>> countByUser({
    DateTime? fromUtc,
    DateTime? toUtc,
    required int topN,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<AuditLogDimensionCount>>(
      TkwfOperations.countByUser,
      variables: <String, dynamic>{
        if (fromUtc != null) 'fromUtc': tkwfEncodeDateTime(fromUtc),
        if (toUtc != null) 'toUtc': tkwfEncodeDateTime(toUtc),
        'topN': topN,
      },
      decode: (data) => tkwfDecodeListOf<AuditLogDimensionCount>(data, 'countByUser', (item, itemPath) => AuditLogDimensionCount.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<AuditLogDetailDto?> detail({
    required int id,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<AuditLogDetailDto?>(
      TkwfOperations.detail,
      variables: <String, dynamic>{
        'id': id,
      },
      decode: (data) => data == null ? null : AuditLogDetailDto.fromJson(tkwfDecodeMap(data, 'detail')),
      cancel: cancelToken,
    );
  }

  Future<AuditLogPagedResult> searchLogs({
    required AuditLogQueryInput query,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<AuditLogPagedResult>(
      TkwfOperations.searchLogs,
      variables: <String, dynamic>{
        'query': query.toJson(),
      },
      decode: (data) => AuditLogPagedResult.fromJson(tkwfDecodeMap(data, 'searchLogs')),
      cancel: cancelToken,
    );
  }

  Future<AuditLogStats> stats({
    DateTime? fromUtc,
    DateTime? toUtc,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<AuditLogStats>(
      TkwfOperations.stats,
      variables: <String, dynamic>{
        if (fromUtc != null) 'fromUtc': tkwfEncodeDateTime(fromUtc),
        if (toUtc != null) 'toUtc': tkwfEncodeDateTime(toUtc),
      },
      decode: (data) => AuditLogStats.fromJson(tkwfDecodeMap(data, 'stats')),
      cancel: cancelToken,
    );
  }
}

class AuthService extends TkwfService {
  AuthService(super.context);

  Future<RegisterResult> changePasswordSecure({
    required ChangePasswordSecureInput input,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<RegisterResult>(
      TkwfOperations.changePasswordSecure,
      variables: <String, dynamic>{
        'input': input.toJson(),
      },
      decode: (data) => RegisterResult.fromJson(tkwfDecodeMap(data, 'changePasswordSecure')),
      cancel: cancelToken,
    );
  }

  Future<LoginPayload> loginByContext({
    required LoginContextInput input,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<LoginPayload>(
      TkwfOperations.loginByContext,
      variables: <String, dynamic>{
        'input': input.toJson(),
      },
      decode: (data) => LoginPayload.fromJson(tkwfDecodeMap(data, 'loginByContext')),
      cancel: cancelToken,
    );
  }

  Future<LoginPayload> loginByPassword({
    required String userName,
    required String password,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<LoginPayload>(
      TkwfOperations.loginByPassword,
      variables: <String, dynamic>{
        'userName': userName,
        'password': password,
      },
      decode: (data) => LoginPayload.fromJson(tkwfDecodeMap(data, 'loginByPassword')),
      cancel: cancelToken,
    );
  }

  Future<LoginPayload> logout({
    required bool broadcast,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<LoginPayload>(
      TkwfOperations.logout,
      variables: <String, dynamic>{
        'broadcast': broadcast,
      },
      decode: (data) => LoginPayload.fromJson(tkwfDecodeMap(data, 'logout')),
      cancel: cancelToken,
    );
  }

  Future<RegisterResult> registerSecure({
    required RegisterSecureInput input,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<RegisterResult>(
      TkwfOperations.registerSecure,
      variables: <String, dynamic>{
        'input': input.toJson(),
      },
      decode: (data) => RegisterResult.fromJson(tkwfDecodeMap(data, 'registerSecure')),
      cancel: cancelToken,
    );
  }

  Future<ChallengeResponse> requestChallenge({
    required String userName,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ChallengeResponse>(
      TkwfOperations.requestChallenge,
      variables: <String, dynamic>{
        'userName': userName,
      },
      decode: (data) => ChallengeResponse.fromJson(tkwfDecodeMap(data, 'requestChallenge')),
      cancel: cancelToken,
    );
  }
}

class AuthGrantQueryService extends TkwfService {
  AuthGrantQueryService(super.context);

  Future<GrantsResponse> grants({
    String? appId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<GrantsResponse>(
      TkwfOperations.grants,
      variables: <String, dynamic>{
        if (appId != null) 'appId': appId,
      },
      decode: (data) => GrantsResponse.fromJson(tkwfDecodeMap(data, 'grants')),
      cancel: cancelToken,
    );
  }
}

class BalanceActivityManageService extends TkwfService {
  BalanceActivityManageService(super.context);

  Future<BalanceActivityDto> activity({
    required int activityId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<BalanceActivityDto>(
      TkwfOperations.activity,
      variables: <String, dynamic>{
        'activityId': activityId,
      },
      decode: (data) => BalanceActivityDto.fromJson(tkwfDecodeMap(data, 'activity')),
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<bool> deleteActivity({
    required int activityId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<bool>(
      TkwfOperations.deleteActivity,
      variables: <String, dynamic>{
        'activityId': activityId,
      },
      decode: (data) => tkwfDecodeBool(data, 'deleteActivity'),
      cancel: cancelToken,
    );
  }

  Future<BalanceActivityListResponseDto> listActivities({
    String? keyword,
    BalanceActivityStatusEnum? status,
    int? page,
    int? pageSize,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<BalanceActivityDto> toggleActivityStatus({
    required int activityId,
    required bool isEnabled,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<BalanceActivityDto>(
      TkwfOperations.toggleActivityStatus,
      variables: <String, dynamic>{
        'activityId': activityId,
        'isEnabled': isEnabled,
      },
      decode: (data) => BalanceActivityDto.fromJson(tkwfDecodeMap(data, 'toggleActivityStatus')),
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class BalanceLogQueryService extends TkwfService {
  BalanceLogQueryService(super.context);

  Future<GetBalanceLogsResponseDto> queryMemberBalanceLogs({
    required GetBalanceLogsRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<GetBalanceLogsResponseDto>(
      TkwfOperations.queryMemberBalanceLogs,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetBalanceLogsResponseDto.fromJson(tkwfDecodeMap(data, 'queryMemberBalanceLogs')),
      cancel: cancelToken,
    );
  }

  Future<GetMerchantBalanceLogsResponseDto> queryMerchantBalanceLogs({
    required GetMerchantBalanceLogsRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<GetMerchantBalanceLogsResponseDto>(
      TkwfOperations.queryMerchantBalanceLogs,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetMerchantBalanceLogsResponseDto.fromJson(tkwfDecodeMap(data, 'queryMerchantBalanceLogs')),
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<ImportResultOfPaymentLog> loadPayLogsFromExcelAsResultByMonth({
    required String monthStartDate,
    required String ownerName,
    required String ownerUid,
    required CashierSystemTypeEnum cashierSystemType,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<List<PaymentLog>> loadPaymentLogs({
    required int year,
    required int month,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<PaymentLog>>(
      TkwfOperations.loadPaymentLogs,
      variables: <String, dynamic>{
        'year': year,
        'month': month,
      },
      decode: (data) => tkwfDecodeListOf<PaymentLog>(data, 'loadPaymentLogs', (item, itemPath) => PaymentLog.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<PaymentLogTemplateModel?> processMonthlyTemplateData({
    required List<PaymentLogInput> paymentLogs,
    required String month,
    required bool statByBusinessDay,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<PaymentLogTemplateModel?>(
      TkwfOperations.processMonthlyTemplateData,
      variables: <String, dynamic>{
        'paymentLogs': paymentLogs.map((e) => e.toJson()).toList(),
        'month': month,
        'statByBusinessDay': statByBusinessDay,
      },
      decode: (data) => data == null ? null : PaymentLogTemplateModel.fromJson(tkwfDecodeMap(data, 'processMonthlyTemplateData')),
      cancel: cancelToken,
    );
  }
}

class CategorySalesViewService extends TkwfService {
  CategorySalesViewService(super.context);

  Future<CategorySalesViewAggregate?> categorySalesView_aggregate({
    CategorySalesViewFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<CategorySalesViewAggregate?>(
      TkwfOperations.CategorySalesView_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : CategorySalesViewAggregate.fromJson(tkwfDecodeMap(data, 'CategorySalesView_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<CategorySalesViewConnection?> categorySalesView({
    int? first,
    String? after,
    int? last,
    String? before,
    CategorySalesViewFilterInput? where,
    List<CategorySalesViewSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class ChannelConfigService extends TkwfService {
  ChannelConfigService(super.context);

  Future<List<WeChatChannelConfigDto>> listChannels({TkwfCancelToken? cancelToken}) {
    return callOperation<List<WeChatChannelConfigDto>>(
      TkwfOperations.listChannels,
      decode: (data) => tkwfDecodeListOf<WeChatChannelConfigDto>(data, 'listChannels', (item, itemPath) => WeChatChannelConfigDto.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<int> saveChannel({
    required SaveChannelRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<int>(
      TkwfOperations.saveChannel,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveChannel'),
      cancel: cancelToken,
    );
  }
}

class ClaimCouponService extends TkwfService {
  ClaimCouponService(super.context);

  Future<ClaimCouponResponseDto> claimCoupon({
    required ClaimCouponRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ClaimCouponResponseDto>(
      TkwfOperations.claimCoupon,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => ClaimCouponResponseDto.fromJson(tkwfDecodeMap(data, 'claimCoupon')),
      cancel: cancelToken,
    );
  }
}

class CouponManageService extends TkwfService {
  CouponManageService(super.context);

  Future<CouponDefinitionDto> coupon({
    required int couponId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<CouponDefinitionDto>(
      TkwfOperations.coupon,
      variables: <String, dynamic>{
        'couponId': couponId,
      },
      decode: (data) => CouponDefinitionDto.fromJson(tkwfDecodeMap(data, 'coupon')),
      cancel: cancelToken,
    );
  }

  Future<CouponStatsResponseDto> couponStats({
    required int couponId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<CouponStatsResponseDto>(
      TkwfOperations.couponStats,
      variables: <String, dynamic>{
        'couponId': couponId,
      },
      decode: (data) => CouponStatsResponseDto.fromJson(tkwfDecodeMap(data, 'couponStats')),
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<CouponDefinitionListResponseDto> listCoupons({
    String? keyword,
    CouponTypeEnum? couponType,
    int? page,
    int? pageSize,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<CouponDefinitionDto> setCouponEnabled({
    required int couponId,
    required bool isEnabled,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<CouponDefinitionDto>(
      TkwfOperations.setCouponEnabled,
      variables: <String, dynamic>{
        'couponId': couponId,
        'isEnabled': isEnabled,
      },
      decode: (data) => CouponDefinitionDto.fromJson(tkwfDecodeMap(data, 'setCouponEnabled')),
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<ImportResultOfCouponReconLog> loadCouponReconLogsFromExcel({
    required String inputFilename,
    required String ownerName,
    required String ownerUid,
    required CouponPlatformEnum couponPlatform,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<CouponReconTemplateModel> mainCouponRecon({
    required DateTime monthStartDate,
    required String ownerName,
    required String ownerUid,
    required CashierSystemTypeEnum cashierSystemType,
    required CouponPlatformEnum couponPlatform,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<CouponReconTemplateModel> mainCouponReconciliation({
    required List<PaymentLogInput> paymentLogs,
    required List<CouponReconLogInput> couponReconLogs,
    required String startDate,
    required String endDate,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class CouponReconLogService extends TkwfService {
  CouponReconLogService(super.context);

  Future<CouponReconLogAggregate?> couponReconLog_aggregate({
    CouponReconLogFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<CouponReconLogAggregate?>(
      TkwfOperations.CouponReconLog_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : CouponReconLogAggregate.fromJson(tkwfDecodeMap(data, 'CouponReconLog_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<CouponReconLogConnection?> couponReconLog({
    int? first,
    String? after,
    int? last,
    String? before,
    CouponReconLogFilterInput? where,
    List<CouponReconLogSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<List<CouponReconLogDto>> queryCouponReconLogs({
    required int first,
    String? after,
    CouponVerificationStatusEnum? status,
    String? keyword,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class CouponReconRecordService extends TkwfService {
  CouponReconRecordService(super.context);

  Future<CouponReconRecordAggregate?> couponReconRecord_aggregate({
    CouponReconRecordFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<CouponReconRecordAggregate?>(
      TkwfOperations.CouponReconRecord_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : CouponReconRecordAggregate.fromJson(tkwfDecodeMap(data, 'CouponReconRecord_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<CouponReconRecordConnection?> couponReconRecord({
    int? first,
    String? after,
    int? last,
    String? before,
    CouponReconRecordFilterInput? where,
    List<CouponReconRecordSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class DrawLotteryService extends TkwfService {
  DrawLotteryService(super.context);

  Future<DrawLotteryResponseDto> drawLottery({
    required DrawLotteryRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<DrawLotteryResponseDto>(
      TkwfOperations.drawLottery,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => DrawLotteryResponseDto.fromJson(tkwfDecodeMap(data, 'drawLottery')),
      cancel: cancelToken,
    );
  }
}

class ExchangeCouponService extends TkwfService {
  ExchangeCouponService(super.context);

  Future<ExchangeCouponResponseDto> exchangeCoupon({
    required ExchangeCouponRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ExchangeCouponResponseDto>(
      TkwfOperations.exchangeCoupon,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => ExchangeCouponResponseDto.fromJson(tkwfDecodeMap(data, 'exchangeCoupon')),
      cancel: cancelToken,
    );
  }
}

class ExchangePointsService extends TkwfService {
  ExchangePointsService(super.context);

  Future<ExchangePointsResponseDto> exchangePoints({
    required ExchangePointsRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ExchangePointsResponseDto>(
      TkwfOperations.exchangePoints,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => ExchangePointsResponseDto.fromJson(tkwfDecodeMap(data, 'exchangePoints')),
      cancel: cancelToken,
    );
  }
}

class ExternalTicketRedeemService extends TkwfService {
  ExternalTicketRedeemService(super.context);

  Future<FederatedTicketPayload> redeem({
    required ExternalTicketRedeemRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<FederatedTicketPayload>(
      TkwfOperations.redeem,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => FederatedTicketPayload.fromJson(tkwfDecodeMap(data, 'redeem')),
      cancel: cancelToken,
    );
  }
}

class FeatureManagementApiService extends TkwfService {
  FeatureManagementApiService(super.context);

  Future<List<FeatureDefinition>> featureDefinitions({TkwfCancelToken? cancelToken}) {
    return callOperation<List<FeatureDefinition>>(
      TkwfOperations.featureDefinitions,
      decode: (data) => tkwfDecodeListOf<FeatureDefinition>(data, 'featureDefinitions', (item, itemPath) => FeatureDefinition.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<List<FeatureValueEntity>> featureValues({
    String? providerName,
    String? providerKey,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<FeatureValueEntity>>(
      TkwfOperations.featureValues,
      variables: <String, dynamic>{
        if (providerName != null) 'providerName': providerName,
        if (providerKey != null) 'providerKey': providerKey,
      },
      decode: (data) => tkwfDecodeListOf<FeatureValueEntity>(data, 'featureValues', (item, itemPath) => FeatureValueEntity.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }
}

class GetBalanceActivitiesService extends TkwfService {
  GetBalanceActivitiesService(super.context);

  Future<GetBalanceActivitiesResponseDto> balanceActivities({
    required GetBalanceActivitiesRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<GetBalanceActivitiesResponseDto>(
      TkwfOperations.balanceActivities,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetBalanceActivitiesResponseDto.fromJson(tkwfDecodeMap(data, 'balanceActivities')),
      cancel: cancelToken,
    );
  }
}

class GetCouponDetailService extends TkwfService {
  GetCouponDetailService(super.context);

  Future<GetCouponDetailResponseDto> couponDetail({
    required GetCouponDetailRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<GetCouponDetailResponseDto>(
      TkwfOperations.couponDetail,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetCouponDetailResponseDto.fromJson(tkwfDecodeMap(data, 'couponDetail')),
      cancel: cancelToken,
    );
  }
}

class GetCouponListService extends TkwfService {
  GetCouponListService(super.context);

  Future<GetCouponDefinitionListResponseDto> claimCenter({
    required GetClaimCenterRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<GetCouponDefinitionListResponseDto>(
      TkwfOperations.claimCenter,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetCouponDefinitionListResponseDto.fromJson(tkwfDecodeMap(data, 'claimCenter')),
      cancel: cancelToken,
    );
  }

  Future<GetCouponDefinitionListResponseDto> exchangeableCoupons({
    required GetExchangeRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<GetCouponDefinitionListResponseDto>(
      TkwfOperations.exchangeableCoupons,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetCouponDefinitionListResponseDto.fromJson(tkwfDecodeMap(data, 'exchangeableCoupons')),
      cancel: cancelToken,
    );
  }

  Future<GetCouponListResponseDto> myCoupons({
    required GetMyCouponsRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<GetCouponListResponseDto>(
      TkwfOperations.myCoupons,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetCouponListResponseDto.fromJson(tkwfDecodeMap(data, 'myCoupons')),
      cancel: cancelToken,
    );
  }
}

class GetMembersService extends TkwfService {
  GetMembersService(super.context);

  Future<GetMembersResponseDto> listMembers({
    required GetMembersRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<GetMembersResponseDto>(
      TkwfOperations.listMembers,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetMembersResponseDto.fromJson(tkwfDecodeMap(data, 'listMembers')),
      cancel: cancelToken,
    );
  }
}

class GetPointsLogsService extends TkwfService {
  GetPointsLogsService(super.context);

  Future<GetPointsLogsResponseDto> pointsLogs({
    required GetPointsLogsRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<GetPointsLogsResponseDto>(
      TkwfOperations.pointsLogs,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetPointsLogsResponseDto.fromJson(tkwfDecodeMap(data, 'pointsLogs')),
      cancel: cancelToken,
    );
  }
}

class ImportBatchService extends TkwfService {
  ImportBatchService(super.context);

  Future<ImportBatchAggregate?> importBatch_aggregate({
    ImportBatchFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ImportBatchAggregate?>(
      TkwfOperations.ImportBatch_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : ImportBatchAggregate.fromJson(tkwfDecodeMap(data, 'ImportBatch_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<ImportBatchConnection?> importBatch({
    int? first,
    String? after,
    int? last,
    String? before,
    ImportBatchFilterInput? where,
    List<ImportBatchSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class ImportBatchManageService extends TkwfService {
  ImportBatchManageService(super.context);

  Future<ImportBatchStatsDto> batchStats({TkwfCancelToken? cancelToken}) {
    return callOperation<ImportBatchStatsDto>(
      TkwfOperations.batchStats,
      decode: (data) => ImportBatchStatsDto.fromJson(tkwfDecodeMap(data, 'batchStats')),
      cancel: cancelToken,
    );
  }

  Future<bool> changeBatchStatus({
    required String batchId,
    required int newStatus,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<bool>(
      TkwfOperations.changeBatchStatus,
      variables: <String, dynamic>{
        'batchId': batchId,
        'newStatus': newStatus,
      },
      decode: (data) => tkwfDecodeBool(data, 'changeBatchStatus'),
      cancel: cancelToken,
    );
  }

  Future<bool> deleteBatchWithData({
    required String batchId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<bool>(
      TkwfOperations.deleteBatchWithData,
      variables: <String, dynamic>{
        'batchId': batchId,
      },
      decode: (data) => tkwfDecodeBool(data, 'deleteBatchWithData'),
      cancel: cancelToken,
    );
  }

  Future<ImportBatchListResponseDto> listImportBatches({
    int? statusFilter,
    required int page,
    required int pageSize,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ImportBatchListResponseDto>(
      TkwfOperations.listImportBatches,
      variables: <String, dynamic>{
        if (statusFilter != null) 'statusFilter': statusFilter,
        'page': page,
        'pageSize': pageSize,
      },
      decode: (data) => ImportBatchListResponseDto.fromJson(tkwfDecodeMap(data, 'listImportBatches')),
      cancel: cancelToken,
    );
  }

  Future<bool> softDeleteBatch({
    required String batchId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<bool>(
      TkwfOperations.softDeleteBatch,
      variables: <String, dynamic>{
        'batchId': batchId,
      },
      decode: (data) => tkwfDecodeBool(data, 'softDeleteBatch'),
      cancel: cancelToken,
    );
  }
}

class LegacyPasswordMigrationAuditService extends TkwfService {
  LegacyPasswordMigrationAuditService(super.context);

  Future<LegacyPasswordMigrationAuditResult> audit({
    int? sampleLimit,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<LegacyPasswordMigrationAuditResult>(
      TkwfOperations.audit,
      variables: <String, dynamic>{
        if (sampleLimit != null) 'sampleLimit': sampleLimit,
      },
      decode: (data) => LegacyPasswordMigrationAuditResult.fromJson(tkwfDecodeMap(data, 'audit')),
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<List<MenuPublishLogEntity>> listPublishLogs({
    required String channelId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<MenuPublishLogEntity>>(
      TkwfOperations.listPublishLogs,
      variables: <String, dynamic>{
        'channelId': channelId,
      },
      decode: (data) => tkwfDecodeListOf<MenuPublishLogEntity>(data, 'listPublishLogs', (item, itemPath) => MenuPublishLogEntity.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }
}

class LotteryActivityManageService extends TkwfService {
  LotteryActivityManageService(super.context);

  Future<LotteryActivityListResponseDto> listLotteryActivities({
    int? page,
    int? pageSize,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<LotteryActivityListResponseDto>(
      TkwfOperations.listLotteryActivities,
      variables: <String, dynamic>{
        if (page != null) 'page': page,
        if (pageSize != null) 'pageSize': pageSize,
      },
      decode: (data) => LotteryActivityListResponseDto.fromJson(tkwfDecodeMap(data, 'listLotteryActivities')),
      cancel: cancelToken,
    );
  }

  Future<GetLotteryRecordsResponseDto> listLotteryRecords({
    required GetLotteryRecordsRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<GetLotteryRecordsResponseDto>(
      TkwfOperations.listLotteryRecords,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetLotteryRecordsResponseDto.fromJson(tkwfDecodeMap(data, 'listLotteryRecords')),
      cancel: cancelToken,
    );
  }

  Future<LotteryActivityDetailResponseDto> lotteryActivity({
    required int lotteryActivityId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<LotteryActivityDetailResponseDto>(
      TkwfOperations.lotteryActivity,
      variables: <String, dynamic>{
        'lotteryActivityId': lotteryActivityId,
      },
      decode: (data) => LotteryActivityDetailResponseDto.fromJson(tkwfDecodeMap(data, 'lotteryActivity')),
      cancel: cancelToken,
    );
  }

  Future<LotteryActivityStatsResponseDto> lotteryActivityStats({
    required int lotteryActivityId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<LotteryActivityStatsResponseDto>(
      TkwfOperations.lotteryActivityStats,
      variables: <String, dynamic>{
        'lotteryActivityId': lotteryActivityId,
      },
      decode: (data) => LotteryActivityStatsResponseDto.fromJson(tkwfDecodeMap(data, 'lotteryActivityStats')),
      cancel: cancelToken,
    );
  }

  Future<List<LotteryPrizeDto>> saveLotteryPrizes({
    required int lotteryActivityId,
    required List<SaveLotteryPrizeRequestDtoInput> prizes,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<LotteryPrizeDto>>(
      TkwfOperations.saveLotteryPrizes,
      variables: <String, dynamic>{
        'lotteryActivityId': lotteryActivityId,
        'prizes': prizes.map((e) => e.toJson()).toList(),
      },
      decode: (data) => tkwfDecodeListOf<LotteryPrizeDto>(data, 'saveLotteryPrizes', (item, itemPath) => LotteryPrizeDto.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<LotteryActivityDto> setLotteryActivityEnabled({
    required int lotteryActivityId,
    required bool isEnabled,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<LotteryActivityDto>(
      TkwfOperations.setLotteryActivityEnabled,
      variables: <String, dynamic>{
        'lotteryActivityId': lotteryActivityId,
        'isEnabled': isEnabled,
      },
      decode: (data) => LotteryActivityDto.fromJson(tkwfDecodeMap(data, 'setLotteryActivityEnabled')),
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class MaterialService extends TkwfService {
  MaterialService(super.context);

  Future<List<MaterialEntity>> listMaterials({
    int? kind,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<MaterialEntity>>(
      TkwfOperations.listMaterials,
      variables: <String, dynamic>{
        if (kind != null) 'kind': kind,
      },
      decode: (data) => tkwfDecodeListOf<MaterialEntity>(data, 'listMaterials', (item, itemPath) => MaterialEntity.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<int> saveMaterial({
    required MaterialEntityInput material,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<int>(
      TkwfOperations.saveMaterial,
      variables: <String, dynamic>{
        'material': material.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveMaterial'),
      cancel: cancelToken,
    );
  }
}

class MemberService extends TkwfService {
  MemberService(super.context);

  Future<List<MemberLevelConfig>> levelConfig({
    required String merchantUId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<MemberLevelConfig>>(
      TkwfOperations.levelConfig,
      variables: <String, dynamic>{
        'merchantUId': merchantUId,
      },
      decode: (data) => tkwfDecodeListOf<MemberLevelConfig>(data, 'levelConfig', (item, itemPath) => MemberLevelConfig.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<int> myPoints({
    required String memberUId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<int>(
      TkwfOperations.myPoints,
      variables: <String, dynamic>{
        'memberUId': memberUId,
      },
      decode: (data) => tkwfDecodeInt(data, 'myPoints'),
      cancel: cancelToken,
    );
  }

  Future<MemberInfoDto> myPointsDetail({
    required String memberUId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<MemberInfoDto>(
      TkwfOperations.myPointsDetail,
      variables: <String, dynamic>{
        'memberUId': memberUId,
      },
      decode: (data) => MemberInfoDto.fromJson(tkwfDecodeMap(data, 'myPointsDetail')),
      cancel: cancelToken,
    );
  }

  Future<MemberInfoDto> myProfile({
    required String memberUId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<MemberInfoDto>(
      TkwfOperations.myProfile,
      variables: <String, dynamic>{
        'memberUId': memberUId,
      },
      decode: (data) => MemberInfoDto.fromJson(tkwfDecodeMap(data, 'myProfile')),
      cancel: cancelToken,
    );
  }

  Future<List<MemberPointsLogDto>> pointsLog({
    required String memberUId,
    required int first,
    int? afterId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<MemberPointsLogDto>>(
      TkwfOperations.pointsLog,
      variables: <String, dynamic>{
        'memberUId': memberUId,
        'first': first,
        if (afterId != null) 'afterId': afterId,
      },
      decode: (data) => tkwfDecodeListOf<MemberPointsLogDto>(data, 'pointsLog', (item, itemPath) => MemberPointsLogDto.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<MemberInfoDto> updateProfile({
    required String memberUId,
    String? nickName,
    String? avatar,
    GenderEnum? gender,
    DateTime? birthdayDate,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class MemberCountService extends TkwfService {
  MemberCountService(super.context);

  Future<MemberCountAggregate?> memberCount_aggregate({
    MemberCountFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<MemberCountAggregate?>(
      TkwfOperations.MemberCount_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : MemberCountAggregate.fromJson(tkwfDecodeMap(data, 'MemberCount_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<MemberCountConnection?> memberCount({
    int? first,
    String? after,
    int? last,
    String? before,
    MemberCountFilterInput? where,
    List<MemberCountSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class MemberNewByDateViewService extends TkwfService {
  MemberNewByDateViewService(super.context);

  Future<MemberNewByDateViewAggregate?> memberNewByDateView_aggregate({
    MemberNewByDateViewFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<MemberNewByDateViewAggregate?>(
      TkwfOperations.MemberNewByDateView_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : MemberNewByDateViewAggregate.fromJson(tkwfDecodeMap(data, 'MemberNewByDateView_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<MemberNewByDateViewConnection?> memberNewByDateView({
    int? first,
    String? after,
    int? last,
    String? before,
    MemberNewByDateViewFilterInput? where,
    List<MemberNewByDateViewSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class MemberSourceDistViewService extends TkwfService {
  MemberSourceDistViewService(super.context);

  Future<MemberSourceDistViewAggregate?> memberSourceDistView_aggregate({
    MemberSourceDistViewFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<MemberSourceDistViewAggregate?>(
      TkwfOperations.MemberSourceDistView_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : MemberSourceDistViewAggregate.fromJson(tkwfDecodeMap(data, 'MemberSourceDistView_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<MemberSourceDistViewConnection?> memberSourceDistView({
    int? first,
    String? after,
    int? last,
    String? before,
    MemberSourceDistViewFilterInput? where,
    List<MemberSourceDistViewSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class MenuService extends TkwfService {
  MenuService(super.context);

  Future<WeChatSelfMenuInfoResult?> current({
    required String channelId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<WeChatSelfMenuInfoResult?>(
      TkwfOperations.current,
      variables: <String, dynamic>{
        'channelId': channelId,
      },
      decode: (data) => data == null ? null : WeChatSelfMenuInfoResult.fromJson(tkwfDecodeMap(data, 'current')),
      cancel: cancelToken,
    );
  }

  Future<List<MenuVersionEntity>> listVersions({
    required String channelId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<MenuVersionEntity>>(
      TkwfOperations.listVersions,
      variables: <String, dynamic>{
        'channelId': channelId,
      },
      decode: (data) => tkwfDecodeListOf<MenuVersionEntity>(data, 'listVersions', (item, itemPath) => MenuVersionEntity.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<WeChatSelfMenuInfoResult?> publish({
    required String channelId,
    required PublishMenuRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<WeChatSelfMenuInfoResult?>(
      TkwfOperations.publish,
      variables: <String, dynamic>{
        'channelId': channelId,
        'request': request.toJson(),
      },
      decode: (data) => data == null ? null : WeChatSelfMenuInfoResult.fromJson(tkwfDecodeMap(data, 'publish')),
      cancel: cancelToken,
    );
  }

  Future<WeChatSelfMenuInfoResult?> rollback({
    required String channelId,
    required RollbackMenuRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<WeChatSelfMenuInfoResult?>(
      TkwfOperations.rollback,
      variables: <String, dynamic>{
        'channelId': channelId,
        'request': request.toJson(),
      },
      decode: (data) => data == null ? null : WeChatSelfMenuInfoResult.fromJson(tkwfDecodeMap(data, 'rollback')),
      cancel: cancelToken,
    );
  }
}

class MerchantInfoService extends TkwfService {
  MerchantInfoService(super.context);

  Future<MerchantInfoAggregate?> merchantInfo_aggregate({
    MerchantInfoFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<MerchantInfoAggregate?>(
      TkwfOperations.MerchantInfo_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : MerchantInfoAggregate.fromJson(tkwfDecodeMap(data, 'MerchantInfo_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<MerchantInfoConnection?> merchantInfo({
    int? first,
    String? after,
    int? last,
    String? before,
    MerchantInfoFilterInput? where,
    List<MerchantInfoSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class MerchantProfileService extends TkwfService {
  MerchantProfileService(super.context);

  Future<MerchantFinanceSummaryDto> merchantFinanceSummary({TkwfCancelToken? cancelToken}) {
    return callOperation<MerchantFinanceSummaryDto>(
      TkwfOperations.merchantFinanceSummary,
      decode: (data) => MerchantFinanceSummaryDto.fromJson(tkwfDecodeMap(data, 'merchantFinanceSummary')),
      cancel: cancelToken,
    );
  }

  Future<MerchantProfileDto> myMerchantInfo({TkwfCancelToken? cancelToken}) {
    return callOperation<MerchantProfileDto>(
      TkwfOperations.myMerchantInfo,
      decode: (data) => MerchantProfileDto.fromJson(tkwfDecodeMap(data, 'myMerchantInfo')),
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<MerchantUserListResponseDto> listMerchantUsers({
    String? keyword,
    required int page,
    required int pageSize,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<MerchantUserListResponseDto>(
      TkwfOperations.listMerchantUsers,
      variables: <String, dynamic>{
        if (keyword != null) 'keyword': keyword,
        'page': page,
        'pageSize': pageSize,
      },
      decode: (data) => MerchantUserListResponseDto.fromJson(tkwfDecodeMap(data, 'listMerchantUsers')),
      cancel: cancelToken,
    );
  }

  Future<MerchantUserInfoDto> lockMerchantUser({
    required String userUId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<MerchantUserInfoDto>(
      TkwfOperations.lockMerchantUser,
      variables: <String, dynamic>{
        'userUId': userUId,
      },
      decode: (data) => MerchantUserInfoDto.fromJson(tkwfDecodeMap(data, 'lockMerchantUser')),
      cancel: cancelToken,
    );
  }

  Future<MerchantUserInfoDto> unlockMerchantUser({
    required String userUId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<MerchantUserInfoDto>(
      TkwfOperations.unlockMerchantUser,
      variables: <String, dynamic>{
        'userUId': userUId,
      },
      decode: (data) => MerchantUserInfoDto.fromJson(tkwfDecodeMap(data, 'unlockMerchantUser')),
      cancel: cancelToken,
    );
  }

  Future<MerchantUserInfoDto> updateMerchantUser({
    required String userUId,
    String? nickName,
    String? mobile,
    String? email,
    String? department,
    String? roles,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class MerchantUserInfoService extends TkwfService {
  MerchantUserInfoService(super.context);

  Future<MerchantUserInfoAggregate?> merchantUserInfo_aggregate({
    MerchantUserInfoFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<MerchantUserInfoAggregate?>(
      TkwfOperations.MerchantUserInfo_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : MerchantUserInfoAggregate.fromJson(tkwfDecodeMap(data, 'MerchantUserInfo_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<MerchantUserInfoConnection?> merchantUserInfo({
    int? first,
    String? after,
    int? last,
    String? before,
    MerchantUserInfoFilterInput? where,
    List<MerchantUserInfoSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class MessageGatewayService extends TkwfService {
  MessageGatewayService(super.context);

  Future<bool> deleteEndpoint({
    required int id,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<bool>(
      TkwfOperations.deleteEndpoint,
      variables: <String, dynamic>{
        'id': id,
      },
      decode: (data) => tkwfDecodeBool(data, 'deleteEndpoint'),
      cancel: cancelToken,
    );
  }

  Future<bool> deleteRouteRule({
    required int ruleId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<bool>(
      TkwfOperations.deleteRouteRule,
      variables: <String, dynamic>{
        'ruleId': ruleId,
      },
      decode: (data) => tkwfDecodeBool(data, 'deleteRouteRule'),
      cancel: cancelToken,
    );
  }

  Future<WeChatGatewayStatusDto> gatewayStatus({TkwfCancelToken? cancelToken}) {
    return callOperation<WeChatGatewayStatusDto>(
      TkwfOperations.gatewayStatus,
      decode: (data) => WeChatGatewayStatusDto.fromJson(tkwfDecodeMap(data, 'gatewayStatus')),
      cancel: cancelToken,
    );
  }

  Future<List<DownstreamEndpointDto>> listEndpoints({
    required String channelId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<DownstreamEndpointDto>>(
      TkwfOperations.listEndpoints,
      variables: <String, dynamic>{
        'channelId': channelId,
      },
      decode: (data) => tkwfDecodeListOf<DownstreamEndpointDto>(data, 'listEndpoints', (item, itemPath) => DownstreamEndpointDto.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<List<MessageForwardLogEntity>> listForwardLogs({
    required String channelId,
    DateTime? from,
    DateTime? to,
    String? msgId,
    int? forwardLogId,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<List<MessageRouteRuleEntity>> listRouteRules({
    required String channelId,
    String? msgType,
    String? eventType,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<MessageRouteRuleEntity>>(
      TkwfOperations.listRouteRules,
      variables: <String, dynamic>{
        'channelId': channelId,
        if (msgType != null) 'msgType': msgType,
        if (eventType != null) 'eventType': eventType,
      },
      decode: (data) => tkwfDecodeListOf<MessageRouteRuleEntity>(data, 'listRouteRules', (item, itemPath) => MessageRouteRuleEntity.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<int> saveEndpoint({
    required SaveEndpointRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<int>(
      TkwfOperations.saveEndpoint,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveEndpoint'),
      cancel: cancelToken,
    );
  }

  Future<int> saveRouteRule({
    required MessageRouteRuleEntityInput rule,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<int>(
      TkwfOperations.saveRouteRule,
      variables: <String, dynamic>{
        'rule': rule.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveRouteRule'),
      cancel: cancelToken,
    );
  }
}

class MfaLoginFacadeService extends TkwfService {
  MfaLoginFacadeService(super.context);

  Future<MfaLoginResult> begin({
    required String userName,
    required String password,
    String? merchantId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<MfaLoginResult>(
      TkwfOperations.begin,
      variables: <String, dynamic>{
        'userName': userName,
        'password': password,
        if (merchantId != null) 'merchantId': merchantId,
      },
      decode: (data) => MfaLoginResult.fromJson(tkwfDecodeMap(data, 'begin')),
      cancel: cancelToken,
    );
  }

  Future<MfaLoginResult> verifyMfaChallenge({
    required String pendingTicket,
    required String code,
    String? merchantId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<MfaLoginResult>(
      TkwfOperations.verifyMfaChallenge,
      variables: <String, dynamic>{
        'pendingTicket': pendingTicket,
        'code': code,
        if (merchantId != null) 'merchantId': merchantId,
      },
      decode: (data) => MfaLoginResult.fromJson(tkwfDecodeMap(data, 'verifyMfaChallenge')),
      cancel: cancelToken,
    );
  }
}

class OAuthTicketService extends TkwfService {
  OAuthTicketService(super.context);

  Future<TokenResponse> exchange({
    required TicketExchangeRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<TokenResponse>(
      TkwfOperations.exchange,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => TokenResponse.fromJson(tkwfDecodeMap(data, 'exchange')),
      cancel: cancelToken,
    );
  }

  Future<String> issue({
    required OAuthTicketIssueRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<String>(
      TkwfOperations.issue,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeString(data, 'issue'),
      cancel: cancelToken,
    );
  }
}

class OperationOverviewService extends TkwfService {
  OperationOverviewService(super.context);

  Future<AnalysisSummaryDto> analysisSummary({
    String? date,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<AnalysisSummaryDto>(
      TkwfOperations.analysisSummary,
      variables: <String, dynamic>{
        if (date != null) 'date': date,
      },
      decode: (data) => AnalysisSummaryDto.fromJson(tkwfDecodeMap(data, 'analysisSummary')),
      cancel: cancelToken,
    );
  }

  Future<List<TrendPointDto>> analysisTrend({
    required String metric,
    required String groupBy,
    required String bizDate,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<TrendPointDto>>(
      TkwfOperations.analysisTrend,
      variables: <String, dynamic>{
        'metric': metric,
        'groupBy': groupBy,
        'bizDate': bizDate,
      },
      decode: (data) => tkwfDecodeListOf<TrendPointDto>(data, 'analysisTrend', (item, itemPath) => TrendPointDto.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<List<ActivityOverviewItemDto>> currentActivities({
    required String bizDate,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<ActivityOverviewItemDto>>(
      TkwfOperations.currentActivities,
      variables: <String, dynamic>{
        'bizDate': bizDate,
      },
      decode: (data) => tkwfDecodeListOf<ActivityOverviewItemDto>(data, 'currentActivities', (item, itemPath) => ActivityOverviewItemDto.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<OperationOverviewDto> operationOverview({
    required String bizDate,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<OperationOverviewDto>(
      TkwfOperations.operationOverview,
      variables: <String, dynamic>{
        'bizDate': bizDate,
      },
      decode: (data) => OperationOverviewDto.fromJson(tkwfDecodeMap(data, 'operationOverview')),
      cancel: cancelToken,
    );
  }

  Future<List<StoreOperationRankingDto>> storeRankingByBizDate({
    required String bizDate,
    required int top,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<StoreOperationRankingDto>>(
      TkwfOperations.storeRankingByBizDate,
      variables: <String, dynamic>{
        'bizDate': bizDate,
        'top': top,
      },
      decode: (data) => tkwfDecodeListOf<StoreOperationRankingDto>(data, 'storeRankingByBizDate', (item, itemPath) => StoreOperationRankingDto.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }
}

class OperationsConfigService extends TkwfService {
  OperationsConfigService(super.context);

  Future<ArticleReplyOpsConfigEntityDto?> articleReply({TkwfCancelToken? cancelToken}) {
    return callOperation<ArticleReplyOpsConfigEntityDto?>(
      TkwfOperations.articleReply,
      decode: (data) => data == null ? null : ArticleReplyOpsConfigEntityDto.fromJson(tkwfDecodeMap(data, 'articleReply')),
      cancel: cancelToken,
    );
  }

  Future<DegradeOpsConfigEntityDto?> degrade({TkwfCancelToken? cancelToken}) {
    return callOperation<DegradeOpsConfigEntityDto?>(
      TkwfOperations.degrade,
      decode: (data) => data == null ? null : DegradeOpsConfigEntityDto.fromJson(tkwfDecodeMap(data, 'degrade')),
      cancel: cancelToken,
    );
  }

  Future<ReplyTextOpsConfigEntityDto?> replyText({TkwfCancelToken? cancelToken}) {
    return callOperation<ReplyTextOpsConfigEntityDto?>(
      TkwfOperations.replyText,
      decode: (data) => data == null ? null : ReplyTextOpsConfigEntityDto.fromJson(tkwfDecodeMap(data, 'replyText')),
      cancel: cancelToken,
    );
  }

  Future<int> saveArticleReply({
    required SaveOpsConfigArticleReplyRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<int>(
      TkwfOperations.saveArticleReply,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveArticleReply'),
      cancel: cancelToken,
    );
  }

  Future<int> saveDegrade({
    required SaveOpsConfigDegradeRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<int>(
      TkwfOperations.saveDegrade,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveDegrade'),
      cancel: cancelToken,
    );
  }

  Future<int> saveReplyText({
    required SaveOpsConfigReplyTextRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<int>(
      TkwfOperations.saveReplyText,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveReplyText'),
      cancel: cancelToken,
    );
  }

  Future<int> saveTicket({
    required SaveOpsConfigTicketRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<int>(
      TkwfOperations.saveTicket,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveTicket'),
      cancel: cancelToken,
    );
  }

  Future<int> saveWeakIdentity({
    required SaveOpsConfigWeakIdentityRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<int>(
      TkwfOperations.saveWeakIdentity,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveWeakIdentity'),
      cancel: cancelToken,
    );
  }

  Future<TicketOpsConfigEntityDto?> ticket({TkwfCancelToken? cancelToken}) {
    return callOperation<TicketOpsConfigEntityDto?>(
      TkwfOperations.ticket,
      decode: (data) => data == null ? null : TicketOpsConfigEntityDto.fromJson(tkwfDecodeMap(data, 'ticket')),
      cancel: cancelToken,
    );
  }

  Future<WeakIdentityOpsConfigEntityDto?> weakIdentity({TkwfCancelToken? cancelToken}) {
    return callOperation<WeakIdentityOpsConfigEntityDto?>(
      TkwfOperations.weakIdentity,
      decode: (data) => data == null ? null : WeakIdentityOpsConfigEntityDto.fromJson(tkwfDecodeMap(data, 'weakIdentity')),
      cancel: cancelToken,
    );
  }
}

class ParticipateActivityService extends TkwfService {
  ParticipateActivityService(super.context);

  Future<ParticipateActivityResponseDto> participate({
    required ParticipateActivityRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ParticipateActivityResponseDto>(
      TkwfOperations.participate,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => ParticipateActivityResponseDto.fromJson(tkwfDecodeMap(data, 'participate')),
      cancel: cancelToken,
    );
  }
}

class PasswordLoginService extends TkwfService {
  PasswordLoginService(super.context);

  Future<TokenResponse> login({
    required PasswordLoginRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<TokenResponse>(
      TkwfOperations.login,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => TokenResponse.fromJson(tkwfDecodeMap(data, 'login')),
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<String> initiate({
    required String identifier,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<String>(
      TkwfOperations.initiate,
      variables: <String, dynamic>{
        'identifier': identifier,
      },
      decode: (data) => tkwfDecodeString(data, 'initiate'),
      cancel: cancelToken,
    );
  }
}

class PaymentLogService extends TkwfService {
  PaymentLogService(super.context);

  Future<PaymentLogAggregate?> paymentLog_aggregate({
    PaymentLogFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<PaymentLogAggregate?>(
      TkwfOperations.PaymentLog_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : PaymentLogAggregate.fromJson(tkwfDecodeMap(data, 'PaymentLog_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<PaymentLogConnection?> paymentLog({
    int? first,
    String? after,
    int? last,
    String? before,
    PaymentLogFilterInput? where,
    List<PaymentLogSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class PaymentLogDailyStatViewService extends TkwfService {
  PaymentLogDailyStatViewService(super.context);

  Future<PaymentLogDailyStatViewAggregate?> paymentLogDailyStatView_aggregate({
    PaymentLogDailyStatViewFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<PaymentLogDailyStatViewAggregate?>(
      TkwfOperations.PaymentLogDailyStatView_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : PaymentLogDailyStatViewAggregate.fromJson(tkwfDecodeMap(data, 'PaymentLogDailyStatView_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<PaymentLogDailyStatViewConnection?> paymentLogDailyStatView({
    int? first,
    String? after,
    int? last,
    String? before,
    PaymentLogDailyStatViewFilterInput? where,
    List<PaymentLogDailyStatViewSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class PaymentLogFinanceService extends TkwfService {
  PaymentLogFinanceService(super.context);

  Future<PaymentLogFinanceAggregate?> paymentLogFinance_aggregate({
    PaymentLogFinanceFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<PaymentLogFinanceAggregate?>(
      TkwfOperations.PaymentLogFinance_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : PaymentLogFinanceAggregate.fromJson(tkwfDecodeMap(data, 'PaymentLogFinance_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<PaymentLogFinanceConnection?> paymentLogFinance({
    int? first,
    String? after,
    int? last,
    String? before,
    PaymentLogFinanceFilterInput? where,
    List<PaymentLogFinanceSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class PaymentLogStatViewService extends TkwfService {
  PaymentLogStatViewService(super.context);

  Future<PaymentLogStatViewAggregate?> paymentLogStatView_aggregate({
    PaymentLogStatViewFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<PaymentLogStatViewAggregate?>(
      TkwfOperations.PaymentLogStatView_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : PaymentLogStatViewAggregate.fromJson(tkwfDecodeMap(data, 'PaymentLogStatView_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<PaymentLogStatViewConnection?> paymentLogStatView({
    int? first,
    String? after,
    int? last,
    String? before,
    PaymentLogStatViewFilterInput? where,
    List<PaymentLogStatViewSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class PaymentLogViewService extends TkwfService {
  PaymentLogViewService(super.context);

  Future<PaymentLogViewAggregate?> paymentLogView_aggregate({
    PaymentLogViewFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<PaymentLogViewAggregate?>(
      TkwfOperations.PaymentLogView_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : PaymentLogViewAggregate.fromJson(tkwfDecodeMap(data, 'PaymentLogView_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<PaymentLogViewConnection?> paymentLogView({
    int? first,
    String? after,
    int? last,
    String? before,
    PaymentLogViewFilterInput? where,
    List<PaymentLogViewSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class PermissionGrantEntityDataService extends TkwfService {
  PermissionGrantEntityDataService(super.context);

  Future<List<PermissionGrantEntityDto>> byPermissionName({
    required String permissionName,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<PermissionGrantEntityDto>>(
      TkwfOperations.byPermissionName,
      variables: <String, dynamic>{
        'permissionName': permissionName,
      },
      decode: (data) => tkwfDecodeListOf<PermissionGrantEntityDto>(data, 'byPermissionName', (item, itemPath) => PermissionGrantEntityDto.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<List<PermissionGrantEntityDto>> byProvider({
    required String providerName,
    required String providerKey,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<PermissionGrantEntityDto>>(
      TkwfOperations.byProvider,
      variables: <String, dynamic>{
        'providerName': providerName,
        'providerKey': providerKey,
      },
      decode: (data) => tkwfDecodeListOf<PermissionGrantEntityDto>(data, 'byProvider', (item, itemPath) => PermissionGrantEntityDto.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<PermissionGrantEntityDto?> grant({
    required String permissionName,
    required String providerName,
    required String providerKey,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<PermissionGrantEntityDto?>(
      TkwfOperations.grant,
      variables: <String, dynamic>{
        'permissionName': permissionName,
        'providerName': providerName,
        'providerKey': providerKey,
      },
      decode: (data) => data == null ? null : PermissionGrantEntityDto.fromJson(tkwfDecodeMap(data, 'grant')),
      cancel: cancelToken,
    );
  }

  Future<bool> revokeGrant({
    required String permissionName,
    required String providerName,
    required String providerKey,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<bool>(
      TkwfOperations.revokeGrant,
      variables: <String, dynamic>{
        'permissionName': permissionName,
        'providerName': providerName,
        'providerKey': providerKey,
      },
      decode: (data) => tkwfDecodeBool(data, 'revokeGrant'),
      cancel: cancelToken,
    );
  }

  Future<PermissionGrantEntityDto> setGrant({
    required String permissionName,
    required String providerName,
    required String providerKey,
    required bool isGranted,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class RechargeService extends TkwfService {
  RechargeService(super.context);

  Future<RechargeResponseDto> recharge({
    required RechargeRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<RechargeResponseDto>(
      TkwfOperations.recharge,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => RechargeResponseDto.fromJson(tkwfDecodeMap(data, 'recharge')),
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class ReplyRuleService extends TkwfService {
  ReplyRuleService(super.context);

  Future<List<ReplyRuleEntity>> listReplyRules({
    required String channelId,
    int? sceneType,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<List<ReplyRuleEntity>>(
      TkwfOperations.listReplyRules,
      variables: <String, dynamic>{
        'channelId': channelId,
        if (sceneType != null) 'sceneType': sceneType,
      },
      decode: (data) => tkwfDecodeListOf<ReplyRuleEntity>(data, 'listReplyRules', (item, itemPath) => ReplyRuleEntity.fromJson(tkwfDecodeMap(item, itemPath))),
      cancel: cancelToken,
    );
  }

  Future<int> saveReplyRule({
    required ReplyRuleEntityInput rule,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<int>(
      TkwfOperations.saveReplyRule,
      variables: <String, dynamic>{
        'rule': rule.toJson(),
      },
      decode: (data) => tkwfDecodeInt(data, 'saveReplyRule'),
      cancel: cancelToken,
    );
  }
}

class SalesTrendAnalyticsService extends TkwfService {
  SalesTrendAnalyticsService(super.context);

  Future<DailySalesTrendPayloadDto> dailySalesTrend({
    required String startDate,
    required String endDate,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<DailySalesTrendPayloadDto>(
      TkwfOperations.dailySalesTrend,
      variables: <String, dynamic>{
        'startDate': startDate,
        'endDate': endDate,
      },
      decode: (data) => DailySalesTrendPayloadDto.fromJson(tkwfDecodeMap(data, 'dailySalesTrend')),
      cancel: cancelToken,
    );
  }
}

class ShareActivityManageService extends TkwfService {
  ShareActivityManageService(super.context);

  Future<GetInviteRecordsResponseDto> listInviteRecords({
    required GetInviteRecordsRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<GetInviteRecordsResponseDto>(
      TkwfOperations.listInviteRecords,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => GetInviteRecordsResponseDto.fromJson(tkwfDecodeMap(data, 'listInviteRecords')),
      cancel: cancelToken,
    );
  }

  Future<ShareActivityListResponseDto> listShareActivities({
    int? page,
    int? pageSize,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ShareActivityListResponseDto>(
      TkwfOperations.listShareActivities,
      variables: <String, dynamic>{
        if (page != null) 'page': page,
        if (pageSize != null) 'pageSize': pageSize,
      },
      decode: (data) => ShareActivityListResponseDto.fromJson(tkwfDecodeMap(data, 'listShareActivities')),
      cancel: cancelToken,
    );
  }

  Future<ShareActivityDto> setShareActivityEnabled({
    required int shareActivityId,
    required bool isEnabled,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ShareActivityDto>(
      TkwfOperations.setShareActivityEnabled,
      variables: <String, dynamic>{
        'shareActivityId': shareActivityId,
        'isEnabled': isEnabled,
      },
      decode: (data) => ShareActivityDto.fromJson(tkwfDecodeMap(data, 'setShareActivityEnabled')),
      cancel: cancelToken,
    );
  }

  Future<ShareActivityDto> shareActivity({
    required int shareActivityId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ShareActivityDto>(
      TkwfOperations.shareActivity,
      variables: <String, dynamic>{
        'shareActivityId': shareActivityId,
      },
      decode: (data) => ShareActivityDto.fromJson(tkwfDecodeMap(data, 'shareActivity')),
      cancel: cancelToken,
    );
  }

  Future<ShareActivityStatsResponseDto> shareActivityStats({
    required int shareActivityId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ShareActivityStatsResponseDto>(
      TkwfOperations.shareActivityStats,
      variables: <String, dynamic>{
        'shareActivityId': shareActivityId,
      },
      decode: (data) => ShareActivityStatsResponseDto.fromJson(tkwfDecodeMap(data, 'shareActivityStats')),
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class ShareInviteRankingService extends TkwfService {
  ShareInviteRankingService(super.context);

  Future<ShareInviteRankingAggregate?> shareInviteRanking_aggregate({
    ShareInviteRankingFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<ShareInviteRankingAggregate?>(
      TkwfOperations.ShareInviteRanking_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : ShareInviteRankingAggregate.fromJson(tkwfDecodeMap(data, 'ShareInviteRanking_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<ShareInviteRankingConnection?> shareInviteRanking({
    int? first,
    String? after,
    int? last,
    String? before,
    ShareInviteRankingFilterInput? where,
    List<ShareInviteRankingSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class SmsVerificationService extends TkwfService {
  SmsVerificationService(super.context);

  Future<SmsVerifyResponse> verifyCode({
    required SmsVerifyRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<SmsVerifyResponse>(
      TkwfOperations.verifyCode,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => SmsVerifyResponse.fromJson(tkwfDecodeMap(data, 'verifyCode')),
      cancel: cancelToken,
    );
  }
}

class StoreCountService extends TkwfService {
  StoreCountService(super.context);

  Future<StoreCountAggregate?> storeCount_aggregate({
    StoreCountFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<StoreCountAggregate?>(
      TkwfOperations.StoreCount_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : StoreCountAggregate.fromJson(tkwfDecodeMap(data, 'StoreCount_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<StoreCountConnection?> storeCount({
    int? first,
    String? after,
    int? last,
    String? before,
    StoreCountFilterInput? where,
    List<StoreCountSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<StoreListResponseDto> listStores({
    String? name,
    bool? isMainStore,
    required int page,
    required int pageSize,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<StoreInfoDto> store({
    required int storeId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<StoreInfoDto>(
      TkwfOperations.store,
      variables: <String, dynamic>{
        'storeId': storeId,
      },
      decode: (data) => StoreInfoDto.fromJson(tkwfDecodeMap(data, 'store')),
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class StoreRankingViewService extends TkwfService {
  StoreRankingViewService(super.context);

  Future<StoreRankingViewAggregate?> storeRankingView_aggregate({
    StoreRankingViewFilterInput? where,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<StoreRankingViewAggregate?>(
      TkwfOperations.StoreRankingView_aggregate,
      variables: <String, dynamic>{
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : StoreRankingViewAggregate.fromJson(tkwfDecodeMap(data, 'StoreRankingView_aggregate')),
      cancel: cancelToken,
    );
  }

  Future<StoreRankingViewConnection?> storeRankingView({
    int? first,
    String? after,
    int? last,
    String? before,
    StoreRankingViewFilterInput? where,
    List<StoreRankingViewSortInput>? order,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class SubmitShareService extends TkwfService {
  SubmitShareService(super.context);

  Future<SubmitShareResponseDto> submitShare({
    required SubmitShareRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<SubmitShareResponseDto>(
      TkwfOperations.submitShare,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => SubmitShareResponseDto.fromJson(tkwfDecodeMap(data, 'submitShare')),
      cancel: cancelToken,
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
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }

  Future<List<SubscriptionStatPointDto>> trend({
    required String channelId,
    required DateTime from,
    required DateTime to,
    String? source,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class TokenService extends TkwfService {
  TokenService(super.context);

  Future<VerifyResponse> currentTokenInfo({TkwfCancelToken? cancelToken}) {
    return callOperation<VerifyResponse>(
      TkwfOperations.currentTokenInfo,
      decode: (data) => VerifyResponse.fromJson(tkwfDecodeMap(data, 'currentTokenInfo')),
      cancel: cancelToken,
    );
  }

  Future<TokenIssueResult> issueToken({
    required TokenIssueRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<TokenIssueResult>(
      TkwfOperations.issueToken,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => TokenIssueResult.fromJson(tkwfDecodeMap(data, 'issueToken')),
      cancel: cancelToken,
    );
  }

  Future<TokenResponse> refreshToken({
    required RefreshRequestInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<TokenResponse>(
      TkwfOperations.refreshToken,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => TokenResponse.fromJson(tkwfDecodeMap(data, 'refreshToken')),
      cancel: cancelToken,
    );
  }

  Future<TokenValidationResult> validateToken({
    required String accessToken,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<TokenValidationResult>(
      TkwfOperations.validateToken,
      variables: <String, dynamic>{
        'accessToken': accessToken,
      },
      decode: (data) => TokenValidationResult.fromJson(tkwfDecodeMap(data, 'validateToken')),
      cancel: cancelToken,
    );
  }
}

class UserService extends TkwfService {
  UserService(super.context);

  Future<bool> changeMyPassword({
    required String oldPwd,
    required String newPwd,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<bool>(
      TkwfOperations.changeMyPassword,
      variables: <String, dynamic>{
        'oldPwd': oldPwd,
        'newPwd': newPwd,
      },
      decode: (data) => tkwfDecodeBool(data, 'changeMyPassword'),
      cancel: cancelToken,
    );
  }

  Future<UserInfoDto> myUserInfo({TkwfCancelToken? cancelToken}) {
    return callOperation<UserInfoDto>(
      TkwfOperations.myUserInfo,
      decode: (data) => UserInfoDto.fromJson(tkwfDecodeMap(data, 'myUserInfo')),
      cancel: cancelToken,
    );
  }

  Future<UserInfoDto> updateMyUserInfo({
    String? nickName,
    String? mobile,
    String? email,
    String? avatar,
    TkwfCancelToken? cancelToken,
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
      cancel: cancelToken,
    );
  }
}

class VerifyActivityService extends TkwfService {
  VerifyActivityService(super.context);

  Future<VerifyActivityResponseDto> verify({
    required VerifyActivityRequestDtoInput request,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<VerifyActivityResponseDto>(
      TkwfOperations.verify,
      variables: <String, dynamic>{
        'request': request.toJson(),
      },
      decode: (data) => VerifyActivityResponseDto.fromJson(tkwfDecodeMap(data, 'verify')),
      cancel: cancelToken,
    );
  }
}

class WeChatOperationsStatusService extends TkwfService {
  WeChatOperationsStatusService(super.context);

  Future<WeChatOperationsStatusDto> statusSummary({
    required String channelId,
    TkwfCancelToken? cancelToken,
  }) {
    return callOperation<WeChatOperationsStatusDto>(
      TkwfOperations.statusSummary,
      variables: <String, dynamic>{
        'channelId': channelId,
      },
      decode: (data) => WeChatOperationsStatusDto.fromJson(tkwfDecodeMap(data, 'statusSummary')),
      cancel: cancelToken,
    );
  }
}
