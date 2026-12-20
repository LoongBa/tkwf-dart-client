// GENERATED — DO NOT EDIT. schemaHash=sha256:074663c3e645cf630c6eaf53eb459d8ce3571087a5ad5810e58b2558335a986b contractHash=sha256:bbb0659b027324cf57d29f7884fdf7222ccd0d8b697136973adad266659f16a8 generator=tkwf_dart_codegen v0.1.0
// ignore_for_file: constant_identifier_names

import 'package:tkwf_dart_client/tkwf_dart_client.dart';

/// Compile-time operation metadata (field/kind/selection/variableTypes).
class TkwfOperations {
  TkwfOperations._();

  static const TkwfOperation ActivityParticipationCount_aggregate = TkwfOperation(
    field: 'ActivityParticipationCount_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id activityId participantCount } avg { id activityId participantCount } min { id activityId participantCount } max { id activityId participantCount }',
    variableTypes: <String, String>{
      'where': 'ActivityParticipationCountFilterInput',
    },
  );

  static const TkwfOperation CategorySalesView_aggregate = TkwfOperation(
    field: 'CategorySalesView_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id totalAmount orderCount } avg { id totalAmount orderCount } min { id totalAmount orderCount } max { id totalAmount orderCount }',
    variableTypes: <String, String>{
      'where': 'CategorySalesViewFilterInput',
    },
  );

  static const TkwfOperation CouponReconLog_aggregate = TkwfOperation(
    field: 'CouponReconLog_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice } avg { id totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice } min { id totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice } max { id totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice }',
    variableTypes: <String, String>{
      'where': 'CouponReconLogFilterInput',
    },
  );

  static const TkwfOperation CouponReconRecord_aggregate = TkwfOperation(
    field: 'CouponReconRecord_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id matchedPaymentLogId amountDifference } avg { id matchedPaymentLogId amountDifference } min { id matchedPaymentLogId amountDifference } max { id matchedPaymentLogId amountDifference }',
    variableTypes: <String, String>{
      'where': 'CouponReconRecordFilterInput',
    },
  );

  static const TkwfOperation ImportBatch_aggregate = TkwfOperation(
    field: 'ImportBatch_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id totalCount successCount failCount } avg { id totalCount successCount failCount } min { id totalCount successCount failCount } max { id totalCount successCount failCount }',
    variableTypes: <String, String>{
      'where': 'ImportBatchFilterInput',
    },
  );

  static const TkwfOperation MemberCount_aggregate = TkwfOperation(
    field: 'MemberCount_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id totalMemberCount } avg { id totalMemberCount } min { id totalMemberCount } max { id totalMemberCount }',
    variableTypes: <String, String>{
      'where': 'MemberCountFilterInput',
    },
  );

  static const TkwfOperation MemberNewByDateView_aggregate = TkwfOperation(
    field: 'MemberNewByDateView_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id memberCount } avg { id memberCount } min { id memberCount } max { id memberCount }',
    variableTypes: <String, String>{
      'where': 'MemberNewByDateViewFilterInput',
    },
  );

  static const TkwfOperation MemberSourceDistView_aggregate = TkwfOperation(
    field: 'MemberSourceDistView_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id memberCount } avg { id memberCount } min { id memberCount } max { id memberCount }',
    variableTypes: <String, String>{
      'where': 'MemberSourceDistViewFilterInput',
    },
  );

  static const TkwfOperation MerchantInfo_aggregate = TkwfOperation(
    field: 'MerchantInfo_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id } avg { id } min { id } max { id }',
    variableTypes: <String, String>{
      'where': 'MerchantInfoFilterInput',
    },
  );

  static const TkwfOperation MerchantUserInfo_aggregate = TkwfOperation(
    field: 'MerchantUserInfo_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id age } avg { id age } min { id age } max { id age }',
    variableTypes: <String, String>{
      'where': 'MerchantUserInfoFilterInput',
    },
  );

  static const TkwfOperation PaymentLogDailyStatView_aggregate = TkwfOperation(
    field: 'PaymentLogDailyStatView_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id totalAmount discountAmount actualAmount paidActualAmount totalCount paidCount unpaidCount refundCount } avg { id totalAmount discountAmount actualAmount paidActualAmount totalCount paidCount unpaidCount refundCount } min { id totalAmount discountAmount actualAmount paidActualAmount totalCount paidCount unpaidCount refundCount } max { id totalAmount discountAmount actualAmount paidActualAmount totalCount paidCount unpaidCount refundCount }',
    variableTypes: <String, String>{
      'where': 'PaymentLogDailyStatViewFilterInput',
    },
  );

  static const TkwfOperation PaymentLogFinance_aggregate = TkwfOperation(
    field: 'PaymentLogFinance_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id totalSalesAmount totalOrderCount } avg { id totalSalesAmount totalOrderCount } min { id totalSalesAmount totalOrderCount } max { id totalSalesAmount totalOrderCount }',
    variableTypes: <String, String>{
      'where': 'PaymentLogFinanceFilterInput',
    },
  );

  static const TkwfOperation PaymentLogStatView_aggregate = TkwfOperation(
    field: 'PaymentLogStatView_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id totalAmount discountAmount actualAmount paidActualAmount totalCount paidCount unpaidCount refundCount } avg { id totalAmount discountAmount actualAmount paidActualAmount totalCount paidCount unpaidCount refundCount } min { id totalAmount discountAmount actualAmount paidActualAmount totalCount paidCount unpaidCount refundCount } max { id totalAmount discountAmount actualAmount paidActualAmount totalCount paidCount unpaidCount refundCount }',
    variableTypes: <String, String>{
      'where': 'PaymentLogStatViewFilterInput',
    },
  );

  static const TkwfOperation PaymentLogView_aggregate = TkwfOperation(
    field: 'PaymentLogView_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id portfolioGroupId portfolioItemId quantity totalAmount discountAmount actualAmount } avg { id portfolioGroupId portfolioItemId quantity totalAmount discountAmount actualAmount } min { id portfolioGroupId portfolioItemId quantity totalAmount discountAmount actualAmount } max { id portfolioGroupId portfolioItemId quantity totalAmount discountAmount actualAmount }',
    variableTypes: <String, String>{
      'where': 'PaymentLogViewFilterInput',
    },
  );

  static const TkwfOperation PaymentLog_aggregate = TkwfOperation(
    field: 'PaymentLog_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id portfolioGroupId portfolioItemId quantity totalAmount discountAmount actualAmount } avg { id portfolioGroupId portfolioItemId quantity totalAmount discountAmount actualAmount } min { id portfolioGroupId portfolioItemId quantity totalAmount discountAmount actualAmount } max { id portfolioGroupId portfolioItemId quantity totalAmount discountAmount actualAmount }',
    variableTypes: <String, String>{
      'where': 'PaymentLogFilterInput',
    },
  );

  static const TkwfOperation ShareInviteRanking_aggregate = TkwfOperation(
    field: 'ShareInviteRanking_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id shareActivityId inviteCount rank } avg { id shareActivityId inviteCount rank } min { id shareActivityId inviteCount rank } max { id shareActivityId inviteCount rank }',
    variableTypes: <String, String>{
      'where': 'ShareInviteRankingFilterInput',
    },
  );

  static const TkwfOperation StoreCount_aggregate = TkwfOperation(
    field: 'StoreCount_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id totalStoreCount } avg { id totalStoreCount } min { id totalStoreCount } max { id totalStoreCount }',
    variableTypes: <String, String>{
      'where': 'StoreCountFilterInput',
    },
  );

  static const TkwfOperation StoreRankingView_aggregate = TkwfOperation(
    field: 'StoreRankingView_aggregate',
    kind: TkwfOperationKind.query,
    selection: 'count sum { id salesAmount orderCount } avg { id salesAmount orderCount } min { id salesAmount orderCount } max { id salesAmount orderCount }',
    variableTypes: <String, String>{
      'where': 'StoreRankingViewFilterInput',
    },
  );

  static const TkwfOperation activity = TkwfOperation(
    field: 'activity',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id merchantUId activityName rechargeAmount bonusAmount totalAmount description validStartTime validEndTime totalQuantity remainingQuantity memberLimit status sortOrder createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'activityId': 'Long!',
    },
  );

  static const TkwfOperation activityDefinition = TkwfOperation(
    field: 'activityDefinition',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id merchantUId title description category type status limitType limitValue gridPosition qrCodeDuration verificationType startTime endTime createTime updateTime isEnabled isDeleted',
    variableTypes: <String, String>{
      'activityId': 'Long!',
    },
  );

  static const TkwfOperation activityDetail = TkwfOperation(
    field: 'activityDetail',
    kind: TkwfOperationKind.query,
    selection: 'success errorMessage activity { isFromPersistentSource id merchantUId title description category type status limitType limitValue gridPosition qrCodeDuration verificationType startTime endTime createTime updateTime isEnabled isDeleted } prizes { isFromPersistentSource id merchantUId activityId prizeType prizeName prizeValue totalQuantity remainingQuantity createTime updateTime isDeleted } participationStatus canParticipate',
    variableTypes: <String, String>{
      'request': 'GetActivityDetailRequestDtoInput!',
    },
  );

  static const TkwfOperation activityParticipationCount = TkwfOperation(
    field: 'activityParticipationCount',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { isFromPersistentSource id merchantUId activityId participationDate participantCount } } nodes { isFromPersistentSource id merchantUId activityId participationDate participantCount } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'ActivityParticipationCountFilterInput',
      'order': '[ActivityParticipationCountSortInput!]',
    },
  );

  static const TkwfOperation analysisSummary = TkwfOperation(
    field: 'analysisSummary',
    kind: TkwfOperationKind.query,
    selection: 'orderCount { value dayChangePct weekChangePct monthAvg } salesAmount { value dayChangePct weekChangePct monthAvg } avgOrderValue { value dayChangePct weekChangePct monthAvg } newMemberCount { value dayChangePct weekChangePct monthAvg } browseCount { value dayChangePct weekChangePct monthAvg }',
    variableTypes: <String, String>{
      'date': 'LocalDate',
    },
  );

  static const TkwfOperation analysisTrend = TkwfOperation(
    field: 'analysisTrend',
    kind: TkwfOperationKind.query,
    selection: 'label value',
    variableTypes: <String, String>{
      'metric': 'String!',
      'groupBy': 'String!',
      'bizDate': 'LocalDate!',
    },
  );

  static const TkwfOperation articleReply = TkwfOperation(
    field: 'articleReply',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id urlTemplate version updatedAt updatedBy',
  );

  static const TkwfOperation audit = TkwfOperation(
    field: 'audit',
    kind: TkwfOperationKind.query,
    selection: 'localHashAccounts noFactorAccounts halfMigratedAccounts localHashSampleUIds noFactorSampleUIds halfMigratedSampleUIds generatedAt',
    variableTypes: <String, String>{
      'sampleLimit': 'Int',
    },
  );

  static const TkwfOperation balanceActivities = TkwfOperation(
    field: 'balanceActivities',
    kind: TkwfOperationKind.query,
    selection: 'activityDescription activities { isFromPersistentSource id merchantUId activityName rechargeAmount bonusAmount totalAmount description validStartTime validEndTime totalQuantity remainingQuantity memberLimit status sortOrder createTime updateTime isDeleted }',
    variableTypes: <String, String>{
      'request': 'GetBalanceActivitiesRequestDtoInput!',
    },
  );

  static const TkwfOperation batchSaveCouponReconLogs = TkwfOperation(
    field: 'batchSaveCouponReconLogs',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id uId storeUid storeName fileHash fileName totalCount successCount failCount errorMessageJson batchStatus operatorUid operatorName operateTime remark startDate endDate createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'items': '[CouponReconLogInput!]!',
      'storeUid': 'String!',
      'startDateTime': 'DateTime!',
      'endDateTime': 'DateTime!',
    },
  );

  static const TkwfOperation batchSavePaymentLogs = TkwfOperation(
    field: 'batchSavePaymentLogs',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id uId storeUid storeName fileHash fileName totalCount successCount failCount errorMessageJson batchStatus operatorUid operatorName operateTime remark startDate endDate createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'items': '[PaymentLogInput!]!',
      'storeUid': 'String!',
      'year': 'Int!',
      'month': 'Int!',
    },
  );

  static const TkwfOperation batchStats = TkwfOperation(
    field: 'batchStats',
    kind: TkwfOperationKind.query,
    selection: 'totalCount byStatus { key value }',
  );

  static const TkwfOperation begin = TkwfOperation(
    field: 'begin',
    kind: TkwfOperationKind.query,
    selection: 'success pending pendingTicket method sessionKey userName displayName error',
    variableTypes: <String, String>{
      'userName': 'String!',
      'password': 'String!',
      'merchantId': 'String',
    },
  );

  static const TkwfOperation byPermissionName = TkwfOperation(
    field: 'byPermissionName',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id permissionName providerName providerKey isGranted',
    variableTypes: <String, String>{
      'permissionName': 'String!',
    },
  );

  static const TkwfOperation byProvider = TkwfOperation(
    field: 'byProvider',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id permissionName providerName providerKey isGranted',
    variableTypes: <String, String>{
      'providerName': 'String!',
      'providerKey': 'String!',
    },
  );

  static const TkwfOperation categorySalesView = TkwfOperation(
    field: 'categorySalesView',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id bizDate projectName groupName totalAmount orderCount isFromPersistentSource } } nodes { id bizDate projectName groupName totalAmount orderCount isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'CategorySalesViewFilterInput',
      'order': '[CategorySalesViewSortInput!]',
    },
  );

  static const TkwfOperation changeBatchStatus = TkwfOperation(
    field: 'changeBatchStatus',
    kind: TkwfOperationKind.mutation,
    variableTypes: <String, String>{
      'batchId': 'String!',
      'newStatus': 'Int!',
    },
  );

  static const TkwfOperation changeMyPassword = TkwfOperation(
    field: 'changeMyPassword',
    kind: TkwfOperationKind.mutation,
    variableTypes: <String, String>{
      'oldPwd': 'String!',
      'newPwd': 'String!',
    },
  );

  static const TkwfOperation changePasswordSecure = TkwfOperation(
    field: 'changePasswordSecure',
    kind: TkwfOperationKind.mutation,
    selection: 'success message',
    variableTypes: <String, String>{
      'input': 'ChangePasswordSecureInput!',
    },
  );

  static const TkwfOperation claimCenter = TkwfOperation(
    field: 'claimCenter',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id merchantUId couponType couponName description faceValue discountRate minConsumption usageDescription validDays validStartTime validEndTime totalQuantity claimLimit source isExchangeable isEnabled sortOrder createTime updateTime } totalCount',
    variableTypes: <String, String>{
      'request': 'GetClaimCenterRequestDtoInput!',
    },
  );

  static const TkwfOperation claimCoupon = TkwfOperation(
    field: 'claimCoupon',
    kind: TkwfOperationKind.query,
    selection: 'success errorMessage couponAssignmentId',
    variableTypes: <String, String>{
      'request': 'ClaimCouponRequestDtoInput!',
    },
  );

  static const TkwfOperation cleanup = TkwfOperation(
    field: 'cleanup',
    kind: TkwfOperationKind.query,
  );

  static const TkwfOperation complete = TkwfOperation(
    field: 'complete',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'identifier': 'String!',
      'phone': 'String!',
      'code': 'String!',
      'newPassword': 'String!',
    },
  );

  static const TkwfOperation countByService = TkwfOperation(
    field: 'countByService',
    kind: TkwfOperationKind.query,
    selection: 'dimension count',
    variableTypes: <String, String>{
      'fromUtc': 'DateTime',
      'toUtc': 'DateTime',
      'topN': 'Int!',
    },
  );

  static const TkwfOperation countByUser = TkwfOperation(
    field: 'countByUser',
    kind: TkwfOperationKind.query,
    selection: 'dimension count',
    variableTypes: <String, String>{
      'fromUtc': 'DateTime',
      'toUtc': 'DateTime',
      'topN': 'Int!',
    },
  );

  static const TkwfOperation coupon = TkwfOperation(
    field: 'coupon',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id merchantUId couponType couponName description faceValue discountRate minConsumption usageDescription validDays validStartTime validEndTime totalQuantity claimLimit source isExchangeable isEnabled sortOrder createTime updateTime',
    variableTypes: <String, String>{
      'couponId': 'Long!',
    },
  );

  static const TkwfOperation couponDetail = TkwfOperation(
    field: 'couponDetail',
    kind: TkwfOperationKind.query,
    selection: 'couponDetail { isFromPersistentSource id merchantUId memberUId couponDefinitionId couponCode couponName couponType faceValue discountRate usageDescription status claimSource claimedAt validStartTime validEndTime usedAt usedOrderId createTime updateTime requestId } redemption { redemptionCode qrCodeExpiresAt }',
    variableTypes: <String, String>{
      'request': 'GetCouponDetailRequestDtoInput!',
    },
  );

  static const TkwfOperation couponReconLog = TkwfOperation(
    field: 'couponReconLog',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id uId accountName verificationStatus billingPaymentNumber billingPaymentStatus businessType couponNumber orderTime verificationTime postingTime groupIdOrVoucherId packageName consumptionStoreId consumptionStoreName orderType totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice remarks billingCycle billingPeriodIdentifier batchId createTime updateTime isDeleted couponReconRecord { id uId reconBatchNos matchedPaymentLogId matchType matchStatus reconStatus reconRiskLevel matchedPaymentBillNumber reconRemark reconTime reviewer reviewTime lastOperatorUid lastOperatorName createTime updateTime isDeleted amountDifference matchedDisplay isFromPersistentSource } isFromPersistentSource } } nodes { id uId accountName verificationStatus billingPaymentNumber billingPaymentStatus businessType couponNumber orderTime verificationTime postingTime groupIdOrVoucherId packageName consumptionStoreId consumptionStoreName orderType totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice remarks billingCycle billingPeriodIdentifier batchId createTime updateTime isDeleted couponReconRecord { id uId reconBatchNos matchedPaymentLogId matchType matchStatus reconStatus reconRiskLevel matchedPaymentBillNumber reconRemark reconTime reviewer reviewTime lastOperatorUid lastOperatorName createTime updateTime isDeleted amountDifference matchedDisplay isFromPersistentSource } isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'CouponReconLogFilterInput',
      'order': '[CouponReconLogSortInput!]',
    },
  );

  static const TkwfOperation couponReconRecord = TkwfOperation(
    field: 'couponReconRecord',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id uId reconBatchNos matchedPaymentLogId matchType matchStatus reconStatus reconRiskLevel matchedPaymentBillNumber reconRemark reconTime reviewer reviewTime lastOperatorUid lastOperatorName createTime updateTime isDeleted couponReconLog { id uId accountName verificationStatus billingPaymentNumber billingPaymentStatus businessType couponNumber orderTime verificationTime postingTime groupIdOrVoucherId packageName consumptionStoreId consumptionStoreName orderType totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice remarks billingCycle billingPeriodIdentifier batchId createTime updateTime isDeleted isFromPersistentSource } amountDifference matchedDisplay isFromPersistentSource } } nodes { id uId reconBatchNos matchedPaymentLogId matchType matchStatus reconStatus reconRiskLevel matchedPaymentBillNumber reconRemark reconTime reviewer reviewTime lastOperatorUid lastOperatorName createTime updateTime isDeleted couponReconLog { id uId accountName verificationStatus billingPaymentNumber billingPaymentStatus businessType couponNumber orderTime verificationTime postingTime groupIdOrVoucherId packageName consumptionStoreId consumptionStoreName orderType totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice remarks billingCycle billingPeriodIdentifier batchId createTime updateTime isDeleted isFromPersistentSource } amountDifference matchedDisplay isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'CouponReconRecordFilterInput',
      'order': '[CouponReconRecordSortInput!]',
    },
  );

  static const TkwfOperation couponStats = TkwfOperation(
    field: 'couponStats',
    kind: TkwfOperationKind.query,
    selection: 'claimedCount usedCount unusedCount expiredCount',
    variableTypes: <String, String>{
      'couponId': 'Long!',
    },
  );

  static const TkwfOperation createActivity = TkwfOperation(
    field: 'createActivity',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id merchantUId activityName rechargeAmount bonusAmount totalAmount description validStartTime validEndTime totalQuantity remainingQuantity memberLimit status sortOrder createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'activityName': 'String!',
      'rechargeAmount': 'Decimal!',
      'bonusAmount': 'Decimal!',
      'validStartTime': 'DateTime!',
      'validEndTime': 'DateTime!',
      'description': 'String',
      'totalQuantity': 'Int',
      'memberLimit': 'Int',
      'sortOrder': 'Int!',
    },
  );

  static const TkwfOperation createActivityDefinition = TkwfOperation(
    field: 'createActivityDefinition',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id merchantUId title description category type status limitType limitValue gridPosition qrCodeDuration verificationType startTime endTime createTime updateTime isEnabled isDeleted',
    variableTypes: <String, String>{
      'title': 'String!',
      'category': 'ActivityCategoryEnum!',
      'type': 'ActivityTypeEnum!',
      'description': 'String',
      'startTime': 'DateTime',
      'endTime': 'DateTime',
    },
  );

  static const TkwfOperation createCoupon = TkwfOperation(
    field: 'createCoupon',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id merchantUId couponType couponName description faceValue discountRate minConsumption usageDescription validDays validStartTime validEndTime totalQuantity claimLimit source isExchangeable isEnabled sortOrder createTime updateTime',
    variableTypes: <String, String>{
      'couponName': 'String!',
      'couponType': 'CouponTypeEnum!',
      'faceValue': 'Decimal!',
      'description': 'String',
      'discountRate': 'Decimal',
      'minConsumption': 'Decimal',
      'usageDescription': 'String',
      'validDays': 'Int',
      'validStartTime': 'DateTime',
      'validEndTime': 'DateTime',
      'totalQuantity': 'Int',
      'claimLimit': 'Int',
      'source': 'CouponSourceEnum!',
      'isExchangeable': 'Boolean!',
      'isEnabled': 'Boolean!',
      'sortOrder': 'Int!',
    },
  );

  static const TkwfOperation createMerchantUser = TkwfOperation(
    field: 'createMerchantUser',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id uId platformUserUId userName wxUnionId wxOpenId isWxBound nickName mobile email avatar gender birthdayDate description merchantUid department roles userStatus isLocked createTime updateTime lastLoginTime lastLoginIp isDeleted',
    variableTypes: <String, String>{
      'merchantUid': 'String!',
      'userName': 'String!',
      'nickName': 'String!',
      'mobile': 'String!',
      'email': 'String',
      'department': 'String',
      'roles': 'String',
    },
  );

  static const TkwfOperation createStore = TkwfOperation(
    field: 'createStore',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id uId name isMainStore contactName contactPhone businessTime crossNightHour address createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'name': 'String!',
      'contactName': 'String!',
      'contactPhone': 'String!',
      'businessTime': 'String!',
      'address': 'String!',
      'isMainStore': 'Boolean',
      'crossNightHour': 'Int',
    },
  );

  static const TkwfOperation current = TkwfOperation(
    field: 'current',
    kind: TkwfOperationKind.query,
    selection: 'isMenuOpen selfMenuInfo { button { type name key url mediaId articleId appId pagePath } }',
    variableTypes: <String, String>{
      'channelId': 'String!',
    },
  );

  static const TkwfOperation currentActivities = TkwfOperation(
    field: 'currentActivities',
    kind: TkwfOperationKind.query,
    selection: 'activityType title participantCount daysRemaining startTime endTime',
    variableTypes: <String, String>{
      'bizDate': 'LocalDate!',
    },
  );

  static const TkwfOperation currentTokenInfo = TkwfOperation(
    field: 'currentTokenInfo',
    kind: TkwfOperationKind.query,
    selection: 'valid userId authType authLevel exp jti',
  );

  static const TkwfOperation dailySalesTrend = TkwfOperation(
    field: 'dailySalesTrend',
    kind: TkwfOperationKind.query,
    selection: 'semanticTypes chartSpec data { values { bizDate totalAmount paidCount } }',
    variableTypes: <String, String>{
      'startDate': 'LocalDate!',
      'endDate': 'LocalDate!',
    },
  );

  static const TkwfOperation degrade = TkwfOperation(
    field: 'degrade',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id unknownChannelReplyEnabled version updatedAt updatedBy',
  );

  static const TkwfOperation deleteActivity = TkwfOperation(
    field: 'deleteActivity',
    kind: TkwfOperationKind.mutation,
    variableTypes: <String, String>{
      'activityId': 'Long!',
    },
  );

  static const TkwfOperation deleteBatchWithData = TkwfOperation(
    field: 'deleteBatchWithData',
    kind: TkwfOperationKind.mutation,
    variableTypes: <String, String>{
      'batchId': 'String!',
    },
  );

  static const TkwfOperation deleteEndpoint = TkwfOperation(
    field: 'deleteEndpoint',
    kind: TkwfOperationKind.mutation,
    variableTypes: <String, String>{
      'id': 'Long!',
    },
  );

  static const TkwfOperation deleteRouteRule = TkwfOperation(
    field: 'deleteRouteRule',
    kind: TkwfOperationKind.mutation,
    variableTypes: <String, String>{
      'ruleId': 'Long!',
    },
  );

  static const TkwfOperation detail = TkwfOperation(
    field: 'detail',
    kind: TkwfOperationKind.query,
    selection: 'id userName userId serviceName methodName argumentsJson executionTime durationMs success exception correlationId createTime',
    variableTypes: <String, String>{
      'id': 'Long!',
    },
  );

  static const TkwfOperation drawLottery = TkwfOperation(
    field: 'drawLottery',
    kind: TkwfOperationKind.query,
    selection: 'success errorMessage isWin prizeId prizeName prizeIcon costPoints pointsBalanceAfter',
    variableTypes: <String, String>{
      'request': 'DrawLotteryRequestDtoInput!',
    },
  );

  static const TkwfOperation exchange = TkwfOperation(
    field: 'exchange',
    kind: TkwfOperationKind.query,
    selection: 'accessToken refreshToken tokenType expiresIn accessTokenAlias refreshTokenAlias tokenTypeAlias expiresInAlias',
    variableTypes: <String, String>{
      'request': 'TicketExchangeRequestInput!',
    },
  );

  static const TkwfOperation exchangeCoupon = TkwfOperation(
    field: 'exchangeCoupon',
    kind: TkwfOperationKind.query,
    selection: 'success errorMessage couponAssignmentId',
    variableTypes: <String, String>{
      'request': 'ExchangeCouponRequestDtoInput!',
    },
  );

  static const TkwfOperation exchangePoints = TkwfOperation(
    field: 'exchangePoints',
    kind: TkwfOperationKind.query,
    selection: 'success errorMessage couponAssignmentId pointsBalanceAfter',
    variableTypes: <String, String>{
      'request': 'ExchangePointsRequestDtoInput!',
    },
  );

  static const TkwfOperation exchangeableCoupons = TkwfOperation(
    field: 'exchangeableCoupons',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id merchantUId couponType couponName description faceValue discountRate minConsumption usageDescription validDays validStartTime validEndTime totalQuantity claimLimit source isExchangeable isEnabled sortOrder createTime updateTime } totalCount',
    variableTypes: <String, String>{
      'request': 'GetExchangeRequestDtoInput!',
    },
  );

  static const TkwfOperation featureDefinitions = TkwfOperation(
    field: 'featureDefinitions',
    kind: TkwfOperationKind.query,
    selection: 'name displayName description group valueType defaultValue allowedProviders',
  );

  static const TkwfOperation featureValues = TkwfOperation(
    field: 'featureValues',
    kind: TkwfOperationKind.query,
    selection: 'id name value providerName providerKey description isVisibleToClients createTime updateTime isFromPersistentSource',
    variableTypes: <String, String>{
      'providerName': 'String',
      'providerKey': 'String',
    },
  );

  static const TkwfOperation gatewayStatus = TkwfOperation(
    field: 'gatewayStatus',
    kind: TkwfOperationKind.query,
    selection: 'enabled ruleCount endpointCount',
  );

  static const TkwfOperation grant = TkwfOperation(
    field: 'grant',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id permissionName providerName providerKey isGranted',
    variableTypes: <String, String>{
      'permissionName': 'String!',
      'providerName': 'String!',
      'providerKey': 'String!',
    },
  );

  static const TkwfOperation grants = TkwfOperation(
    field: 'grants',
    kind: TkwfOperationKind.query,
    selection: 'grants { appId scopes validUntil source status }',
    variableTypes: <String, String>{
      'appId': 'String',
    },
  );

  static const TkwfOperation importBatch = TkwfOperation(
    field: 'importBatch',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id uId storeUid storeName fileHash fileName totalCount successCount failCount errorMessageJson batchStatus operatorUid operatorName operateTime remark startDate endDate createTime updateTime isDeleted paymentLogs { id uId storeUid storeName portfolioGroupId portfolioItemId projectName groupName quantity comboName orderFromChannel orderTime orderPerson recommender orderStatus orderRemark totalAmount discountAmount actualAmount discountRemark tradeType paymentMethod paymentStatus paymentTime channelTradeNo checkoutTime cashierRemark billNumber unmappedColumns billCodes batchId createTime bizDateOnCheckout paymentMethodsLogJson isFromPersistentSource } isFromPersistentSource } } nodes { id uId storeUid storeName fileHash fileName totalCount successCount failCount errorMessageJson batchStatus operatorUid operatorName operateTime remark startDate endDate createTime updateTime isDeleted paymentLogs { id uId storeUid storeName portfolioGroupId portfolioItemId projectName groupName quantity comboName orderFromChannel orderTime orderPerson recommender orderStatus orderRemark totalAmount discountAmount actualAmount discountRemark tradeType paymentMethod paymentStatus paymentTime channelTradeNo checkoutTime cashierRemark billNumber unmappedColumns billCodes batchId createTime bizDateOnCheckout paymentMethodsLog { paidByMeituan paidByDouyin paidByCash paidByPOS paidByCard paidByAlipay paidByOther paidByCoupon originalPaymentMethod priceBalanced marketingFee paidByCardName } paymentMethodsLogJson portfolioGroup { id name order backColor fontColor createTime updateTime isDeleted isFromPersistentSource } portfolioItem { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags isFromPersistentSource } storeInfo { id uId name isMainStore contactName contactPhone businessTime crossNightHour address createTime updateTime isDeleted isFromPersistentSource } isFromPersistentSource } isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'ImportBatchFilterInput',
      'order': '[ImportBatchSortInput!]',
    },
  );

  static const TkwfOperation initiate = TkwfOperation(
    field: 'initiate',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'identifier': 'String!',
    },
  );

  static const TkwfOperation issue = TkwfOperation(
    field: 'issue',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'request': 'OAuthTicketIssueRequestInput!',
    },
  );

  static const TkwfOperation issueToken = TkwfOperation(
    field: 'issueToken',
    kind: TkwfOperationKind.query,
    selection: 'accessToken refreshToken expiresIn',
    variableTypes: <String, String>{
      'request': 'TokenIssueRequestInput!',
    },
  );

  static const TkwfOperation levelConfig = TkwfOperation(
    field: 'levelConfig',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id uId merchantUId levelNumber levelName requiredExperience isDefault createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'merchantUId': 'String!',
    },
  );

  static const TkwfOperation listActivities = TkwfOperation(
    field: 'listActivities',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id merchantUId activityName rechargeAmount bonusAmount totalAmount description validStartTime validEndTime totalQuantity remainingQuantity memberLimit status sortOrder createTime updateTime isDeleted } page pageSize total',
    variableTypes: <String, String>{
      'keyword': 'String',
      'status': 'BalanceActivityStatusEnum',
      'page': 'Int',
      'pageSize': 'Int',
    },
  );

  static const TkwfOperation listActivityDefinitions = TkwfOperation(
    field: 'listActivityDefinitions',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id merchantUId title description category type status limitType limitValue gridPosition qrCodeDuration verificationType startTime endTime createTime updateTime isEnabled isDeleted } page pageSize total',
    variableTypes: <String, String>{
      'status': 'ActivityStatusEnum',
      'page': 'Int',
      'pageSize': 'Int',
    },
  );

  static const TkwfOperation listChannels = TkwfOperation(
    field: 'listChannels',
    kind: TkwfOperationKind.query,
    selection: 'id channelId appId displayName remark isEnabled channelType alias hasCredentials createTime updateTime channelForm verification',
  );

  static const TkwfOperation listCoupons = TkwfOperation(
    field: 'listCoupons',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id merchantUId couponType couponName description faceValue discountRate minConsumption usageDescription validDays validStartTime validEndTime totalQuantity claimLimit source isExchangeable isEnabled sortOrder createTime updateTime } page pageSize total',
    variableTypes: <String, String>{
      'keyword': 'String',
      'couponType': 'CouponTypeEnum',
      'page': 'Int',
      'pageSize': 'Int',
    },
  );

  static const TkwfOperation listEndpoints = TkwfOperation(
    field: 'listEndpoints',
    kind: TkwfOperationKind.query,
    selection: 'id channelId name baseUrl path httpMethod timeoutSeconds isEnabled authType hasCredentials retryCount remark createTime updateTime timeoutMs',
    variableTypes: <String, String>{
      'channelId': 'String!',
    },
  );

  static const TkwfOperation listForwardLogs = TkwfOperation(
    field: 'listForwardLogs',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id channelId msgId fromUserName messageType matchRuleId forwardMode downstreamEndpointId statusCode responseBody durationMs status errorMsg forwardedAt retryCount createTime updateTime',
    variableTypes: <String, String>{
      'channelId': 'String!',
      'from': 'DateTime',
      'to': 'DateTime',
      'msgId': 'String',
      'forwardLogId': 'Long',
    },
  );

  static const TkwfOperation listImportBatches = TkwfOperation(
    field: 'listImportBatches',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id uId storeUid storeName fileHash fileName totalCount successCount failCount errorMessageJson batchStatus operatorUid operatorName operateTime remark startDate endDate createTime updateTime isDeleted } page pageSize total',
    variableTypes: <String, String>{
      'statusFilter': 'Int',
      'page': 'Int!',
      'pageSize': 'Int!',
    },
  );

  static const TkwfOperation listInteractions = TkwfOperation(
    field: 'listInteractions',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id channelId openId msgTime msgType content triggerType replyContent replyMaterialId durationMs matchTraceJson createTime updateTime msgId forwardLogId forwardAction',
    variableTypes: <String, String>{
      'channelId': 'String!',
      'openId': 'String',
      'from': 'DateTime',
      'to': 'DateTime',
      'triggerType': 'Int',
      'msgId': 'String',
    },
  );

  static const TkwfOperation listInviteRecords = TkwfOperation(
    field: 'listInviteRecords',
    kind: TkwfOperationKind.query,
    selection: 'inviteRecords { isFromPersistentSource id merchantUId inviterMemberUId inviteeMemberUId shareActivityId inviteePhone inviteStatus invitedAt registeredAt rewardGranted rewardGrantedAt createTime updateTime isDeleted } inviteCount ranking',
    variableTypes: <String, String>{
      'request': 'GetInviteRecordsRequestDtoInput!',
    },
  );

  static const TkwfOperation listLotteryActivities = TkwfOperation(
    field: 'listLotteryActivities',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id merchantUId activityId templateType costPoints costPointsType dailyLimit totalLimit description isEnabled createTime updateTime isDeleted } page pageSize total',
    variableTypes: <String, String>{
      'page': 'Int',
      'pageSize': 'Int',
    },
  );

  static const TkwfOperation listLotteryRecords = TkwfOperation(
    field: 'listLotteryRecords',
    kind: TkwfOperationKind.query,
    selection: 'items { id isWin prizeName prizeIcon createTime } totalCount',
    variableTypes: <String, String>{
      'request': 'GetLotteryRecordsRequestDtoInput!',
    },
  );

  static const TkwfOperation listMaterials = TkwfOperation(
    field: 'listMaterials',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id name content title description url picUrl kind isEnabled createTime updateTime',
    variableTypes: <String, String>{
      'kind': 'Int',
    },
  );

  static const TkwfOperation listMemberActivities = TkwfOperation(
    field: 'listMemberActivities',
    kind: TkwfOperationKind.query,
    selection: 'gridActivities { isFromPersistentSource id merchantUId title description category type status limitType limitValue gridPosition qrCodeDuration verificationType startTime endTime createTime updateTime isEnabled isDeleted } listActivities { isFromPersistentSource id merchantUId title description category type status limitType limitValue gridPosition qrCodeDuration verificationType startTime endTime createTime updateTime isEnabled isDeleted } dailyTasks { isFromPersistentSource id merchantUId title description category type status limitType limitValue gridPosition qrCodeDuration verificationType startTime endTime createTime updateTime isEnabled isDeleted }',
    variableTypes: <String, String>{
      'request': 'GetActivityListRequestDtoInput!',
    },
  );

  static const TkwfOperation listMembers = TkwfOperation(
    field: 'listMembers',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id uId merchantUId memberUId platformUId displayName avatar mobile email nickName gender birthdayDate isMobileVerified totalEarnedPoints totalSpentPoints totalPoints activePoints consumptionPoints experiencePoints currentLevelId currentLevelName registerSource status freezeReasons createTime updateTime isDeleted } totalCount pageNumber pageSize',
    variableTypes: <String, String>{
      'request': 'GetMembersRequestDtoInput!',
    },
  );

  static const TkwfOperation listMerchantInfos = TkwfOperation(
    field: 'listMerchantInfos',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id uId code name shortName creditCode address contactPhone contactPerson contactEmail status platformTypes enableAutoReconciliation auditPassTime externalChannelType externalChannelId createTime updateTime lastOperatorUid isDeleted } page pageSize total',
    variableTypes: <String, String>{
      'status': 'Int',
      'keyword': 'String',
      'page': 'Int!',
      'pageSize': 'Int!',
    },
  );

  static const TkwfOperation listMerchantUsers = TkwfOperation(
    field: 'listMerchantUsers',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id uId platformUserUId userName wxUnionId wxOpenId isWxBound nickName mobile email avatar gender birthdayDate description merchantUid department roles userStatus isLocked createTime updateTime lastLoginTime lastLoginIp isDeleted } page pageSize total',
    variableTypes: <String, String>{
      'keyword': 'String',
      'page': 'Int!',
      'pageSize': 'Int!',
    },
  );

  static const TkwfOperation listPublishLogs = TkwfOperation(
    field: 'listPublishLogs',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id channelId operator operateAt action remark createTime updateTime',
    variableTypes: <String, String>{
      'channelId': 'String!',
    },
  );

  static const TkwfOperation listReconRecords = TkwfOperation(
    field: 'listReconRecords',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id uId reconBatchNos matchedPaymentLogId matchType matchStatus reconStatus reconRiskLevel matchedPaymentBillNumber reconRemark reconTime reviewer reviewTime lastOperatorUid lastOperatorName createTime updateTime isDeleted } page pageSize total',
    variableTypes: <String, String>{
      'riskFilter': 'Int',
      'matchFilter': 'Int',
      'page': 'Int!',
      'pageSize': 'Int!',
    },
  );

  static const TkwfOperation listReplyRules = TkwfOperation(
    field: 'listReplyRules',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id channelId sceneType triggerKey matchMode materialId replyText isEnabled sortOrder createTime updateTime',
    variableTypes: <String, String>{
      'channelId': 'String!',
      'sceneType': 'Int',
    },
  );

  static const TkwfOperation listRouteRules = TkwfOperation(
    field: 'listRouteRules',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id channelId name msgType event matchMode triggerKey forwardMode endpointId isEnabled sortOrder createTime updateTime',
    variableTypes: <String, String>{
      'channelId': 'String!',
      'msgType': 'String',
      'eventType': 'String',
    },
  );

  static const TkwfOperation listShareActivities = TkwfOperation(
    field: 'listShareActivities',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id merchantUId activityId shareTitle shareDescription shareIcon shareLink rewardDescription inviteRewardPoints dailyShareLimit isEnabled createTime updateTime isDeleted } page pageSize total',
    variableTypes: <String, String>{
      'page': 'Int',
      'pageSize': 'Int',
    },
  );

  static const TkwfOperation listStores = TkwfOperation(
    field: 'listStores',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id uId name isMainStore contactName contactPhone businessTime crossNightHour address createTime updateTime isDeleted } page pageSize total',
    variableTypes: <String, String>{
      'name': 'String',
      'isMainStore': 'Boolean',
      'page': 'Int!',
      'pageSize': 'Int!',
    },
  );

  static const TkwfOperation listVersions = TkwfOperation(
    field: 'listVersions',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id channelId versionNo beforeJson afterJson operator publishedAt result errorCode errorMsg createTime updateTime',
    variableTypes: <String, String>{
      'channelId': 'String!',
    },
  );

  static const TkwfOperation loadCouponReconLogsFromExcel = TkwfOperation(
    field: 'loadCouponReconLogsFromExcel',
    kind: TkwfOperationKind.query,
    selection: 'items { id uId accountName verificationStatus billingPaymentNumber billingPaymentStatus businessType couponNumber orderTime verificationTime postingTime groupIdOrVoucherId packageName consumptionStoreId consumptionStoreName orderType totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice remarks billingCycle billingPeriodIdentifier batchId createTime updateTime isDeleted couponReconRecord { id uId reconBatchNos matchedPaymentLogId matchType matchStatus reconStatus reconRiskLevel matchedPaymentBillNumber reconRemark reconTime reviewer reviewTime lastOperatorUid lastOperatorName createTime updateTime isDeleted amountDifference matchedDisplay isFromPersistentSource } isFromPersistentSource } failures { rowIndex errorMessage exception { message data helpLink source hResult stackTrace } rowValues { key value } } successCount failedCount',
    variableTypes: <String, String>{
      'inputFilename': 'String!',
      'ownerName': 'String!',
      'ownerUid': 'String!',
      'couponPlatform': 'CouponPlatformEnum!',
    },
  );

  static const TkwfOperation loadPayLogsFromExcelAsResultByMonth = TkwfOperation(
    field: 'loadPayLogsFromExcelAsResultByMonth',
    kind: TkwfOperationKind.query,
    selection: 'items { id uId storeUid storeName portfolioGroupId portfolioItemId projectName groupName quantity comboName orderFromChannel orderTime orderPerson recommender orderStatus orderRemark totalAmount discountAmount actualAmount discountRemark tradeType paymentMethod paymentStatus paymentTime channelTradeNo checkoutTime cashierRemark billNumber unmappedColumns billCodes batchId createTime bizDateOnCheckout paymentMethodsLog { paidByMeituan paidByDouyin paidByCash paidByPOS paidByCard paidByAlipay paidByOther paidByCoupon originalPaymentMethod priceBalanced marketingFee paidByCardName } paymentMethodsLogJson portfolioGroup { id name order backColor fontColor createTime updateTime isDeleted items { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags isFromPersistentSource } nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime isFromPersistentSource } isFromPersistentSource } portfolioItem { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags group { id name order backColor fontColor createTime updateTime isDeleted isFromPersistentSource } nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime isFromPersistentSource } tagHits { dimension tagName matchedValue startIndex length priority exclusionGroup } isFromPersistentSource } importBatch { id uId storeUid storeName fileHash fileName totalCount successCount failCount errorMessageJson batchStatus operatorUid operatorName operateTime remark startDate endDate createTime updateTime isDeleted isFromPersistentSource } storeInfo { id uId name isMainStore contactName contactPhone businessTime crossNightHour address createTime updateTime isDeleted isFromPersistentSource } isFromPersistentSource } failures { rowIndex errorMessage exception { message data helpLink source hResult stackTrace } rowValues { key value } } successCount failedCount',
    variableTypes: <String, String>{
      'monthStartDate': 'LocalDate!',
      'ownerName': 'String!',
      'ownerUid': 'String!',
      'cashierSystemType': 'CashierSystemTypeEnum!',
    },
  );

  static const TkwfOperation loadPaymentLogs = TkwfOperation(
    field: 'loadPaymentLogs',
    kind: TkwfOperationKind.query,
    selection: 'id uId storeUid storeName portfolioGroupId portfolioItemId projectName groupName quantity comboName orderFromChannel orderTime orderPerson recommender orderStatus orderRemark totalAmount discountAmount actualAmount discountRemark tradeType paymentMethod paymentStatus paymentTime channelTradeNo checkoutTime cashierRemark billNumber unmappedColumns billCodes batchId createTime bizDateOnCheckout paymentMethodsLog { paidByMeituan paidByDouyin paidByCash paidByPOS paidByCard paidByAlipay paidByOther paidByCoupon originalPaymentMethod priceBalanced marketingFee paidByCardName } paymentMethodsLogJson portfolioGroup { id name order backColor fontColor createTime updateTime isDeleted items { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime isFromPersistentSource } tagHits { dimension tagName matchedValue startIndex length priority exclusionGroup } isFromPersistentSource } nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime portfolioItem { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags isFromPersistentSource } isFromPersistentSource } isFromPersistentSource } portfolioItem { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags group { id name order backColor fontColor createTime updateTime isDeleted nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime isFromPersistentSource } isFromPersistentSource } nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime portfolioGroup { id name order backColor fontColor createTime updateTime isDeleted isFromPersistentSource } isFromPersistentSource } tagHits { dimension tagName matchedValue startIndex length priority exclusionGroup } isFromPersistentSource } importBatch { id uId storeUid storeName fileHash fileName totalCount successCount failCount errorMessageJson batchStatus operatorUid operatorName operateTime remark startDate endDate createTime updateTime isDeleted isFromPersistentSource } storeInfo { id uId name isMainStore contactName contactPhone businessTime crossNightHour address createTime updateTime isDeleted isFromPersistentSource } isFromPersistentSource',
    variableTypes: <String, String>{
      'year': 'Int!',
      'month': 'Int!',
    },
  );

  static const TkwfOperation lockMerchantUser = TkwfOperation(
    field: 'lockMerchantUser',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id uId platformUserUId userName wxUnionId wxOpenId isWxBound nickName mobile email avatar gender birthdayDate description merchantUid department roles userStatus isLocked createTime updateTime lastLoginTime lastLoginIp isDeleted',
    variableTypes: <String, String>{
      'userUId': 'String!',
    },
  );

  static const TkwfOperation login = TkwfOperation(
    field: 'login',
    kind: TkwfOperationKind.mutation,
    selection: 'accessToken refreshToken tokenType expiresIn accessTokenAlias refreshTokenAlias tokenTypeAlias expiresInAlias',
    variableTypes: <String, String>{
      'request': 'PasswordLoginRequestInput!',
    },
  );

  static const TkwfOperation loginByContext = TkwfOperation(
    field: 'loginByContext',
    kind: TkwfOperationKind.mutation,
    selection: 'success userName displayName sessionKey accessToken refreshToken expiresAt deviceId extensions { key value }',
    variableTypes: <String, String>{
      'input': 'LoginContextInput!',
    },
  );

  static const TkwfOperation loginByPassword = TkwfOperation(
    field: 'loginByPassword',
    kind: TkwfOperationKind.mutation,
    selection: 'success userName displayName sessionKey accessToken refreshToken expiresAt deviceId extensions { key value }',
    variableTypes: <String, String>{
      'userName': 'String!',
      'password': 'String!',
    },
  );

  static const TkwfOperation logout = TkwfOperation(
    field: 'logout',
    kind: TkwfOperationKind.mutation,
    selection: 'success userName displayName sessionKey accessToken refreshToken expiresAt deviceId extensions { key value }',
    variableTypes: <String, String>{
      'broadcast': 'Boolean!',
    },
  );

  static const TkwfOperation lotteryActivity = TkwfOperation(
    field: 'lotteryActivity',
    kind: TkwfOperationKind.query,
    selection: 'activity { isFromPersistentSource id merchantUId activityId templateType costPoints costPointsType dailyLimit totalLimit description isEnabled createTime updateTime isDeleted } prizes { isFromPersistentSource id lotteryActivityId prizeType prizeName prizeValue prizeIcon probability sortOrder isJackpot totalQuantity remainingQuantity isEnabled createTime updateTime isDeleted }',
    variableTypes: <String, String>{
      'lotteryActivityId': 'Long!',
    },
  );

  static const TkwfOperation lotteryActivityStats = TkwfOperation(
    field: 'lotteryActivityStats',
    kind: TkwfOperationKind.query,
    selection: 'totalCount winCount winRate',
    variableTypes: <String, String>{
      'lotteryActivityId': 'Long!',
    },
  );

  static const TkwfOperation mainCouponRecon = TkwfOperation(
    field: 'mainCouponRecon',
    kind: TkwfOperationKind.query,
    selection: 'allCouponRecords { id uId reconBatchNos matchedPaymentLogId matchType matchStatus reconStatus reconRiskLevel matchedPaymentBillNumber reconRemark reconTime reviewer reviewTime lastOperatorUid lastOperatorName createTime updateTime isDeleted couponReconLog { id uId accountName verificationStatus billingPaymentNumber billingPaymentStatus businessType couponNumber orderTime verificationTime postingTime groupIdOrVoucherId packageName consumptionStoreId consumptionStoreName orderType totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice remarks billingCycle billingPeriodIdentifier batchId createTime updateTime isDeleted isFromPersistentSource } amountDifference matchedDisplay isFromPersistentSource } matchedCouponRecords { id uId reconBatchNos matchedPaymentLogId matchType matchStatus reconStatus reconRiskLevel matchedPaymentBillNumber reconRemark reconTime reviewer reviewTime lastOperatorUid lastOperatorName createTime updateTime isDeleted couponReconLog { id uId accountName verificationStatus billingPaymentNumber billingPaymentStatus businessType couponNumber orderTime verificationTime postingTime groupIdOrVoucherId packageName consumptionStoreId consumptionStoreName orderType totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice remarks billingCycle billingPeriodIdentifier batchId createTime updateTime isDeleted isFromPersistentSource } amountDifference matchedDisplay isFromPersistentSource } unMatchedCouponRecords { id uId reconBatchNos matchedPaymentLogId matchType matchStatus reconStatus reconRiskLevel matchedPaymentBillNumber reconRemark reconTime reviewer reviewTime lastOperatorUid lastOperatorName createTime updateTime isDeleted couponReconLog { id uId accountName verificationStatus billingPaymentNumber billingPaymentStatus businessType couponNumber orderTime verificationTime postingTime groupIdOrVoucherId packageName consumptionStoreId consumptionStoreName orderType totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice remarks billingCycle billingPeriodIdentifier batchId createTime updateTime isDeleted isFromPersistentSource } amountDifference matchedDisplay isFromPersistentSource } outScopeCouponRecords { id uId reconBatchNos matchedPaymentLogId matchType matchStatus reconStatus reconRiskLevel matchedPaymentBillNumber reconRemark reconTime reviewer reviewTime lastOperatorUid lastOperatorName createTime updateTime isDeleted couponReconLog { id uId accountName verificationStatus billingPaymentNumber billingPaymentStatus businessType couponNumber orderTime verificationTime postingTime groupIdOrVoucherId packageName consumptionStoreId consumptionStoreName orderType totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice remarks billingCycle billingPeriodIdentifier batchId createTime updateTime isDeleted isFromPersistentSource } amountDifference matchedDisplay isFromPersistentSource } otherCouponPaymentLogs { id uId storeUid storeName portfolioGroupId portfolioItemId projectName groupName quantity comboName orderFromChannel orderTime orderPerson recommender orderStatus orderRemark totalAmount discountAmount actualAmount discountRemark tradeType paymentMethod paymentStatus paymentTime channelTradeNo checkoutTime cashierRemark billNumber unmappedColumns billCodes batchId createTime bizDateOnCheckout paymentMethodsLog { paidByMeituan paidByDouyin paidByCash paidByPOS paidByCard paidByAlipay paidByOther paidByCoupon originalPaymentMethod priceBalanced marketingFee paidByCardName } paymentMethodsLogJson portfolioGroup { id name order backColor fontColor createTime updateTime isDeleted items { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags isFromPersistentSource } nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime isFromPersistentSource } isFromPersistentSource } portfolioItem { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags group { id name order backColor fontColor createTime updateTime isDeleted isFromPersistentSource } nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime isFromPersistentSource } tagHits { dimension tagName matchedValue startIndex length priority exclusionGroup } isFromPersistentSource } importBatch { id uId storeUid storeName fileHash fileName totalCount successCount failCount errorMessageJson batchStatus operatorUid operatorName operateTime remark startDate endDate createTime updateTime isDeleted isFromPersistentSource } storeInfo { id uId name isMainStore contactName contactPhone businessTime crossNightHour address createTime updateTime isDeleted isFromPersistentSource } isFromPersistentSource } isSuccess errorMessage templateModelData { batchNo couponTypeName startDate endDate merchantName totalCouponCount matchedCouponCount unMatchedCouponCount outScopeCouponCount otherCouponCount totalCouponAmount matchedCouponAmount reconciliationTime }',
    variableTypes: <String, String>{
      'monthStartDate': 'DateTime!',
      'ownerName': 'String!',
      'ownerUid': 'String!',
      'cashierSystemType': 'CashierSystemTypeEnum!',
      'couponPlatform': 'CouponPlatformEnum!',
    },
  );

  static const TkwfOperation mainCouponReconciliation = TkwfOperation(
    field: 'mainCouponReconciliation',
    kind: TkwfOperationKind.query,
    selection: 'allCouponRecords { id uId reconBatchNos matchedPaymentLogId matchType matchStatus reconStatus reconRiskLevel matchedPaymentBillNumber reconRemark reconTime reviewer reviewTime lastOperatorUid lastOperatorName createTime updateTime isDeleted couponReconLog { id uId accountName verificationStatus billingPaymentNumber billingPaymentStatus businessType couponNumber orderTime verificationTime postingTime groupIdOrVoucherId packageName consumptionStoreId consumptionStoreName orderType totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice remarks billingCycle billingPeriodIdentifier batchId createTime updateTime isDeleted isFromPersistentSource } amountDifference matchedDisplay isFromPersistentSource } matchedCouponRecords { id uId reconBatchNos matchedPaymentLogId matchType matchStatus reconStatus reconRiskLevel matchedPaymentBillNumber reconRemark reconTime reviewer reviewTime lastOperatorUid lastOperatorName createTime updateTime isDeleted couponReconLog { id uId accountName verificationStatus billingPaymentNumber billingPaymentStatus businessType couponNumber orderTime verificationTime postingTime groupIdOrVoucherId packageName consumptionStoreId consumptionStoreName orderType totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice remarks billingCycle billingPeriodIdentifier batchId createTime updateTime isDeleted isFromPersistentSource } amountDifference matchedDisplay isFromPersistentSource } unMatchedCouponRecords { id uId reconBatchNos matchedPaymentLogId matchType matchStatus reconStatus reconRiskLevel matchedPaymentBillNumber reconRemark reconTime reviewer reviewTime lastOperatorUid lastOperatorName createTime updateTime isDeleted couponReconLog { id uId accountName verificationStatus billingPaymentNumber billingPaymentStatus businessType couponNumber orderTime verificationTime postingTime groupIdOrVoucherId packageName consumptionStoreId consumptionStoreName orderType totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice remarks billingCycle billingPeriodIdentifier batchId createTime updateTime isDeleted isFromPersistentSource } amountDifference matchedDisplay isFromPersistentSource } outScopeCouponRecords { id uId reconBatchNos matchedPaymentLogId matchType matchStatus reconStatus reconRiskLevel matchedPaymentBillNumber reconRemark reconTime reviewer reviewTime lastOperatorUid lastOperatorName createTime updateTime isDeleted couponReconLog { id uId accountName verificationStatus billingPaymentNumber billingPaymentStatus businessType couponNumber orderTime verificationTime postingTime groupIdOrVoucherId packageName consumptionStoreId consumptionStoreName orderType totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice remarks billingCycle billingPeriodIdentifier batchId createTime updateTime isDeleted isFromPersistentSource } amountDifference matchedDisplay isFromPersistentSource } otherCouponPaymentLogs { id uId storeUid storeName portfolioGroupId portfolioItemId projectName groupName quantity comboName orderFromChannel orderTime orderPerson recommender orderStatus orderRemark totalAmount discountAmount actualAmount discountRemark tradeType paymentMethod paymentStatus paymentTime channelTradeNo checkoutTime cashierRemark billNumber unmappedColumns billCodes batchId createTime bizDateOnCheckout paymentMethodsLog { paidByMeituan paidByDouyin paidByCash paidByPOS paidByCard paidByAlipay paidByOther paidByCoupon originalPaymentMethod priceBalanced marketingFee paidByCardName } paymentMethodsLogJson portfolioGroup { id name order backColor fontColor createTime updateTime isDeleted items { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags isFromPersistentSource } nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime isFromPersistentSource } isFromPersistentSource } portfolioItem { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags group { id name order backColor fontColor createTime updateTime isDeleted isFromPersistentSource } nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime isFromPersistentSource } tagHits { dimension tagName matchedValue startIndex length priority exclusionGroup } isFromPersistentSource } importBatch { id uId storeUid storeName fileHash fileName totalCount successCount failCount errorMessageJson batchStatus operatorUid operatorName operateTime remark startDate endDate createTime updateTime isDeleted isFromPersistentSource } storeInfo { id uId name isMainStore contactName contactPhone businessTime crossNightHour address createTime updateTime isDeleted isFromPersistentSource } isFromPersistentSource } isSuccess errorMessage templateModelData { batchNo couponTypeName startDate endDate merchantName totalCouponCount matchedCouponCount unMatchedCouponCount outScopeCouponCount otherCouponCount totalCouponAmount matchedCouponAmount reconciliationTime }',
    variableTypes: <String, String>{
      'paymentLogs': '[PaymentLogInput!]!',
      'couponReconLogs': '[CouponReconLogInput!]!',
      'startDate': 'LocalDate!',
      'endDate': 'LocalDate!',
    },
  );

  static const TkwfOperation memberCount = TkwfOperation(
    field: 'memberCount',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id totalMemberCount isFromPersistentSource } } nodes { id totalMemberCount isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'MemberCountFilterInput',
      'order': '[MemberCountSortInput!]',
    },
  );

  static const TkwfOperation memberNewByDateView = TkwfOperation(
    field: 'memberNewByDateView',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id merchantUId registerDate memberCount isFromPersistentSource } } nodes { id merchantUId registerDate memberCount isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'MemberNewByDateViewFilterInput',
      'order': '[MemberNewByDateViewSortInput!]',
    },
  );

  static const TkwfOperation memberSourceDistView = TkwfOperation(
    field: 'memberSourceDistView',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id registerSource memberCount isFromPersistentSource } } nodes { id registerSource memberCount isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'MemberSourceDistViewFilterInput',
      'order': '[MemberSourceDistViewSortInput!]',
    },
  );

  static const TkwfOperation merchantFinanceSummary = TkwfOperation(
    field: 'merchantFinanceSummary',
    kind: TkwfOperationKind.query,
    selection: 'totalSales transactionCount storeCount memberCount',
  );

  static const TkwfOperation merchantInfo = TkwfOperation(
    field: 'merchantInfo',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id uId code name shortName creditCode address contactPhone contactPerson contactEmail status platformTypes enableAutoReconciliation auditPassTime externalChannelType externalChannelId createTime updateTime lastOperatorUid isDeleted isFromPersistentSource } } nodes { id uId code name shortName creditCode address contactPhone contactPerson contactEmail status platformTypes enableAutoReconciliation auditPassTime externalChannelType externalChannelId createTime updateTime lastOperatorUid isDeleted isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'MerchantInfoFilterInput',
      'order': '[MerchantInfoSortInput!]',
    },
  );

  static const TkwfOperation merchantUserInfo = TkwfOperation(
    field: 'merchantUserInfo',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id uId platformUserUId userName passwordHashed passwordSalt wxUnionId wxOpenId isWxBound nickName mobile email avatar gender birthdayDate age description merchantUid department roles userStatus isLocked createTime updateTime lastLoginTime lastLoginIp isDeleted isFromPersistentSource } } nodes { id uId platformUserUId userName passwordHashed passwordSalt wxUnionId wxOpenId isWxBound nickName mobile email avatar gender birthdayDate age description merchantUid department roles userStatus isLocked createTime updateTime lastLoginTime lastLoginIp isDeleted isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'MerchantUserInfoFilterInput',
      'order': '[MerchantUserInfoSortInput!]',
    },
  );

  static const TkwfOperation myCoupons = TkwfOperation(
    field: 'myCoupons',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id merchantUId memberUId couponDefinitionId couponCode couponName couponType faceValue discountRate usageDescription status claimSource claimedAt validStartTime validEndTime usedAt usedOrderId createTime updateTime requestId } totalCount',
    variableTypes: <String, String>{
      'request': 'GetMyCouponsRequestDtoInput!',
    },
  );

  static const TkwfOperation myMerchantInfo = TkwfOperation(
    field: 'myMerchantInfo',
    kind: TkwfOperationKind.query,
    selection: 'uId name shortName code creditCode address contactPerson contactPhone contactEmail status platformTypes createTime',
  );

  static const TkwfOperation myPoints = TkwfOperation(
    field: 'myPoints',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'memberUId': 'String!',
    },
  );

  static const TkwfOperation myPointsDetail = TkwfOperation(
    field: 'myPointsDetail',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id uId merchantUId memberUId platformUId displayName avatar mobile email nickName gender birthdayDate isMobileVerified totalEarnedPoints totalSpentPoints totalPoints activePoints consumptionPoints experiencePoints currentLevelId currentLevelName registerSource status freezeReasons createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'memberUId': 'String!',
    },
  );

  static const TkwfOperation myProfile = TkwfOperation(
    field: 'myProfile',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id uId merchantUId memberUId platformUId displayName avatar mobile email nickName gender birthdayDate isMobileVerified totalEarnedPoints totalSpentPoints totalPoints activePoints consumptionPoints experiencePoints currentLevelId currentLevelName registerSource status freezeReasons createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'memberUId': 'String!',
    },
  );

  static const TkwfOperation myUserInfo = TkwfOperation(
    field: 'myUserInfo',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id uId code userName wxUnionId wxOpenId isWxBound nickName mobile email avatar gender birthdayDate signature userStatus isPlatformAdmin platformRoles memberLevel lastLoginTime lastLoginIp createTime updateTime isDeleted mustChangePassword',
  );

  static const TkwfOperation operationOverview = TkwfOperation(
    field: 'operationOverview',
    kind: TkwfOperationKind.query,
    selection: 'day { orderCount salesAmount avgOrderValue newMemberCount browseCount } prevDay { orderCount salesAmount avgOrderValue newMemberCount browseCount } monthAvg { orderCount salesAmount avgOrderValue newMemberCount browseCount } prevMonthAvg { orderCount salesAmount avgOrderValue newMemberCount browseCount } isFirstDayOfMonth',
    variableTypes: <String, String>{
      'bizDate': 'LocalDate!',
    },
  );

  static const TkwfOperation participate = TkwfOperation(
    field: 'participate',
    kind: TkwfOperationKind.query,
    selection: 'success errorMessage participationId rewards { type value name } needVerification verificationCode',
    variableTypes: <String, String>{
      'request': 'ParticipateActivityRequestDtoInput!',
    },
  );

  static const TkwfOperation paymentLog = TkwfOperation(
    field: 'paymentLog',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id uId storeUid storeName portfolioGroupId portfolioItemId projectName groupName quantity comboName orderFromChannel orderTime orderPerson recommender orderStatus orderRemark totalAmount discountAmount actualAmount discountRemark tradeType paymentMethod paymentStatus paymentTime channelTradeNo checkoutTime cashierRemark billNumber unmappedColumns billCodes batchId createTime bizDateOnCheckout paymentMethodsLog { paidByMeituan paidByDouyin paidByCash paidByPOS paidByCard paidByAlipay paidByOther paidByCoupon originalPaymentMethod priceBalanced marketingFee paidByCardName } paymentMethodsLogJson portfolioGroup { id name order backColor fontColor createTime updateTime isDeleted isFromPersistentSource } portfolioItem { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags isFromPersistentSource } importBatch { id uId storeUid storeName fileHash fileName totalCount successCount failCount errorMessageJson batchStatus operatorUid operatorName operateTime remark startDate endDate createTime updateTime isDeleted isFromPersistentSource } storeInfo { id uId name isMainStore contactName contactPhone businessTime crossNightHour address createTime updateTime isDeleted isFromPersistentSource } isFromPersistentSource } } nodes { id uId storeUid storeName portfolioGroupId portfolioItemId projectName groupName quantity comboName orderFromChannel orderTime orderPerson recommender orderStatus orderRemark totalAmount discountAmount actualAmount discountRemark tradeType paymentMethod paymentStatus paymentTime channelTradeNo checkoutTime cashierRemark billNumber unmappedColumns billCodes batchId createTime bizDateOnCheckout paymentMethodsLog { paidByMeituan paidByDouyin paidByCash paidByPOS paidByCard paidByAlipay paidByOther paidByCoupon originalPaymentMethod priceBalanced marketingFee paidByCardName } paymentMethodsLogJson portfolioGroup { id name order backColor fontColor createTime updateTime isDeleted items { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags isFromPersistentSource } nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime isFromPersistentSource } isFromPersistentSource } portfolioItem { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags group { id name order backColor fontColor createTime updateTime isDeleted isFromPersistentSource } nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime isFromPersistentSource } tagHits { dimension tagName matchedValue startIndex length priority exclusionGroup } isFromPersistentSource } importBatch { id uId storeUid storeName fileHash fileName totalCount successCount failCount errorMessageJson batchStatus operatorUid operatorName operateTime remark startDate endDate createTime updateTime isDeleted isFromPersistentSource } storeInfo { id uId name isMainStore contactName contactPhone businessTime crossNightHour address createTime updateTime isDeleted isFromPersistentSource } isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'PaymentLogFilterInput',
      'order': '[PaymentLogSortInput!]',
    },
  );

  static const TkwfOperation paymentLogDailyStatView = TkwfOperation(
    field: 'paymentLogDailyStatView',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id bizDate totalAmount discountAmount actualAmount paidActualAmount totalCount paidCount unpaidCount refundCount isFromPersistentSource } } nodes { id bizDate totalAmount discountAmount actualAmount paidActualAmount totalCount paidCount unpaidCount refundCount isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'PaymentLogDailyStatViewFilterInput',
      'order': '[PaymentLogDailyStatViewSortInput!]',
    },
  );

  static const TkwfOperation paymentLogFinance = TkwfOperation(
    field: 'paymentLogFinance',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id totalSalesAmount totalOrderCount isFromPersistentSource } } nodes { id totalSalesAmount totalOrderCount isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'PaymentLogFinanceFilterInput',
      'order': '[PaymentLogFinanceSortInput!]',
    },
  );

  static const TkwfOperation paymentLogStatView = TkwfOperation(
    field: 'paymentLogStatView',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id orderTime bizDate storeUid storeName paymentMethod projectName groupName tags totalAmount discountAmount actualAmount paidActualAmount totalCount paidCount unpaidCount refundCount isFromPersistentSource } } nodes { id orderTime bizDate storeUid storeName paymentMethod projectName groupName tags totalAmount discountAmount actualAmount paidActualAmount totalCount paidCount unpaidCount refundCount isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'PaymentLogStatViewFilterInput',
      'order': '[PaymentLogStatViewSortInput!]',
    },
  );

  static const TkwfOperation paymentLogStats = TkwfOperation(
    field: 'paymentLogStats',
    kind: TkwfOperationKind.query,
    selection: 'totalCount paidCount unpaidCount refundCount totalAmount totalDiscount totalActual',
    variableTypes: <String, String>{
      'datePreset': 'String',
      'startDate': 'DateTime',
      'endDate': 'DateTime',
      'paymentMethod': 'String',
      'projectName': 'String',
      'groupName': 'String',
      'tags': 'String',
      'keyword': 'String',
      'memoKeyword': 'String',
      'minAmount': 'Decimal',
      'maxAmount': 'Decimal',
    },
  );

  static const TkwfOperation paymentLogView = TkwfOperation(
    field: 'paymentLogView',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id storeUid storeName portfolioGroupId portfolioItemId projectName groupName quantity comboName paymentTime orderPerson totalAmount discountAmount actualAmount orderRemark paymentMethod paymentStatus billNumber billCodes batchId createTime bizDateOnCheckout tags isFromPersistentSource } } nodes { id storeUid storeName portfolioGroupId portfolioItemId projectName groupName quantity comboName paymentTime orderPerson totalAmount discountAmount actualAmount orderRemark paymentMethod paymentStatus billNumber billCodes batchId createTime bizDateOnCheckout tags isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'PaymentLogViewFilterInput',
      'order': '[PaymentLogViewSortInput!]',
    },
  );

  static const TkwfOperation paymentMethodDistribution = TkwfOperation(
    field: 'paymentMethodDistribution',
    kind: TkwfOperationKind.query,
    selection: 'items { paymentMethod totalAmount count percentage }',
    variableTypes: <String, String>{
      'datePreset': 'String',
      'startDate': 'DateTime',
      'endDate': 'DateTime',
      'paymentMethod': 'String',
      'projectName': 'String',
      'groupName': 'String',
      'tags': 'String',
      'keyword': 'String',
    },
  );

  static const TkwfOperation paymentTrend = TkwfOperation(
    field: 'paymentTrend',
    kind: TkwfOperationKind.query,
    selection: 'items { label totalAmount actualAmount count }',
    variableTypes: <String, String>{
      'datePreset': 'String',
      'startDate': 'DateTime',
      'endDate': 'DateTime',
      'paymentMethod': 'String',
      'projectName': 'String',
      'groupName': 'String',
      'tags': 'String',
      'keyword': 'String',
      'groupBy': 'String!',
    },
  );

  static const TkwfOperation pointsLog = TkwfOperation(
    field: 'pointsLog',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id uId merchantUId memberUId userName pointsType changeType points changeAmount balanceAfter source sourceType sourceId remark experienceChange consumptionPointsChange activePointsChange createTime updateTime isDeleted requestId',
    variableTypes: <String, String>{
      'memberUId': 'String!',
      'first': 'Int!',
      'afterId': 'Long',
    },
  );

  static const TkwfOperation pointsLogs = TkwfOperation(
    field: 'pointsLogs',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id uId merchantUId memberUId userName pointsType changeType points changeAmount balanceAfter source sourceType sourceId remark experienceChange consumptionPointsChange activePointsChange createTime updateTime isDeleted requestId } totalCount activePointsBalance consumptionPointsBalance',
    variableTypes: <String, String>{
      'request': 'GetPointsLogsRequestDtoInput!',
    },
  );

  static const TkwfOperation processMonthlyTemplateData = TkwfOperation(
    field: 'processMonthlyTemplateData',
    kind: TkwfOperationKind.query,
    selection: 'reportTitle allItems { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags group { id name order backColor fontColor createTime updateTime isDeleted nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime isFromPersistentSource } isFromPersistentSource } nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime portfolioGroup { id name order backColor fontColor createTime updateTime isDeleted isFromPersistentSource } isFromPersistentSource } paymentLogs { id uId storeUid storeName portfolioGroupId portfolioItemId projectName groupName quantity comboName orderFromChannel orderTime orderPerson recommender orderStatus orderRemark totalAmount discountAmount actualAmount discountRemark tradeType paymentMethod paymentStatus paymentTime channelTradeNo checkoutTime cashierRemark billNumber unmappedColumns billCodes batchId createTime bizDateOnCheckout paymentMethodsLog { paidByMeituan paidByDouyin paidByCash paidByPOS paidByCard paidByAlipay paidByOther paidByCoupon originalPaymentMethod priceBalanced marketingFee paidByCardName } paymentMethodsLogJson portfolioGroup { id name order backColor fontColor createTime updateTime isDeleted isFromPersistentSource } importBatch { id uId storeUid storeName fileHash fileName totalCount successCount failCount errorMessageJson batchStatus operatorUid operatorName operateTime remark startDate endDate createTime updateTime isDeleted isFromPersistentSource } storeInfo { id uId name isMainStore contactName contactPhone businessTime crossNightHour address createTime updateTime isDeleted isFromPersistentSource } isFromPersistentSource } tagHits { dimension tagName matchedValue startIndex length priority exclusionGroup } isFromPersistentSource } dailyMasters { date dateText summary { totalAmount actualAmount orderCount discountAmount couponAmount meituanAmount douyinAmount posAmount cashAmount cardAmount alipayAmount otherAmount } items { id name groupId groupName date dateText totalAmount actualAmount orderCount discountAmount couponAmount meituanAmount douyinAmount posAmount cashAmount cardAmount alipayAmount otherAmount } } monthlySummary { totalAmount actualAmount orderCount discountAmount couponAmount meituanAmount douyinAmount posAmount cashAmount cardAmount alipayAmount otherAmount } month reportName allGroups { id name order backColor fontColor createTime updateTime isDeleted items { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime isFromPersistentSource } paymentLogs { id uId storeUid storeName portfolioGroupId portfolioItemId projectName groupName quantity comboName orderFromChannel orderTime orderPerson recommender orderStatus orderRemark totalAmount discountAmount actualAmount discountRemark tradeType paymentMethod paymentStatus paymentTime channelTradeNo checkoutTime cashierRemark billNumber unmappedColumns billCodes batchId createTime bizDateOnCheckout paymentMethodsLogJson isFromPersistentSource } tagHits { dimension tagName matchedValue startIndex length priority exclusionGroup } isFromPersistentSource } nameMappings { id portfolioItemId mappingType mappingName matchPriority isDefault isInvalid invalidTime createdByUser createUserUid createTime portfolioItem { id name groupId createTime createBy updateTime updateBy order isService createdTime createdBy updatedTime updatedBy isDeleted tags isFromPersistentSource } isFromPersistentSource } isFromPersistentSource } statistics { dimension tagName totalAmount orderCount priority }',
    variableTypes: <String, String>{
      'paymentLogs': '[PaymentLogInput!]!',
      'month': 'LocalDate!',
      'statByBusinessDay': 'Boolean!',
    },
  );

  static const TkwfOperation publish = TkwfOperation(
    field: 'publish',
    kind: TkwfOperationKind.query,
    selection: 'isMenuOpen selfMenuInfo { button { type name key url mediaId articleId appId pagePath } }',
    variableTypes: <String, String>{
      'channelId': 'String!',
      'request': 'PublishMenuRequestInput!',
    },
  );

  static const TkwfOperation queryCouponReconLogs = TkwfOperation(
    field: 'queryCouponReconLogs',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id uId accountName verificationStatus billingPaymentNumber billingPaymentStatus businessType couponNumber orderTime verificationTime postingTime groupIdOrVoucherId packageName consumptionStoreId consumptionStoreName orderType totalIncome technicalServiceFeeRate technicalServiceFee merchantMarketingFee otherAdjustments packingFee deliveryFee settlementPrice remarks billingCycle billingPeriodIdentifier batchId createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'first': 'Int!',
      'after': 'String',
      'status': 'CouponVerificationStatusEnum',
      'keyword': 'String',
    },
  );

  static const TkwfOperation queryMemberBalanceLogs = TkwfOperation(
    field: 'queryMemberBalanceLogs',
    kind: TkwfOperationKind.query,
    selection: 'balance totalRecharge totalConsumption items { isFromPersistentSource id merchantUId memberUId balanceAccountId changeType changeAmount balanceBefore balanceAfter title description source sourceId paymentMethod createTime updateTime isDeleted } totalCount',
    variableTypes: <String, String>{
      'request': 'GetBalanceLogsRequestDtoInput!',
    },
  );

  static const TkwfOperation queryMerchantBalanceLogs = TkwfOperation(
    field: 'queryMerchantBalanceLogs',
    kind: TkwfOperationKind.query,
    selection: 'items { isFromPersistentSource id merchantUId memberUId balanceAccountId changeType changeAmount balanceBefore balanceAfter title description source sourceId paymentMethod createTime updateTime isDeleted } pageNumber pageSize totalCount',
    variableTypes: <String, String>{
      'request': 'GetMerchantBalanceLogsRequestDtoInput!',
    },
  );

  static const TkwfOperation queryPaymentLogs = TkwfOperation(
    field: 'queryPaymentLogs',
    kind: TkwfOperationKind.query,
    selection: 'totalCount pageNumber pageSize totalPages hasPreviousPage hasNextPage data { isFromPersistentSource id storeUid storeName portfolioGroupId portfolioItemId projectName groupName quantity comboName paymentTime orderPerson totalAmount discountAmount actualAmount orderRemark paymentMethod paymentStatus billNumber billCodes batchId createTime bizDateOnCheckout tags }',
    variableTypes: <String, String>{
      'datePreset': 'String',
      'startDate': 'DateTime',
      'endDate': 'DateTime',
      'paymentMethod': 'String',
      'projectName': 'String',
      'groupName': 'String',
      'tags': 'String',
      'keyword': 'String',
      'memoKeyword': 'String',
      'minAmount': 'Decimal',
      'maxAmount': 'Decimal',
      'sortField': 'String',
      'sortDesc': 'Boolean',
      'page': 'Int!',
      'pageSize': 'Int!',
    },
  );

  static const TkwfOperation recharge = TkwfOperation(
    field: 'recharge',
    kind: TkwfOperationKind.query,
    selection: 'success errorMessage rechargeRecordId bonusAmount totalAmount balanceAfter',
    variableTypes: <String, String>{
      'request': 'RechargeRequestDtoInput!',
    },
  );

  static const TkwfOperation redeem = TkwfOperation(
    field: 'redeem',
    kind: TkwfOperationKind.query,
    selection: 'provider channelType channelId channelAlias externalUserId unionId platformUid assurance iat exp jti extensions { key value }',
    variableTypes: <String, String>{
      'request': 'ExternalTicketRedeemRequestInput!',
    },
  );

  static const TkwfOperation refreshToken = TkwfOperation(
    field: 'refreshToken',
    kind: TkwfOperationKind.query,
    selection: 'accessToken refreshToken tokenType expiresIn accessTokenAlias refreshTokenAlias tokenTypeAlias expiresInAlias',
    variableTypes: <String, String>{
      'request': 'RefreshRequestInput!',
    },
  );

  static const TkwfOperation registerSecure = TkwfOperation(
    field: 'registerSecure',
    kind: TkwfOperationKind.query,
    selection: 'success message',
    variableTypes: <String, String>{
      'input': 'RegisterSecureInput!',
    },
  );

  static const TkwfOperation replyText = TkwfOperation(
    field: 'replyText',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id disabledChannelReplyTemplate defaultReplyText version updatedAt updatedBy',
  );

  static const TkwfOperation requestChallenge = TkwfOperation(
    field: 'requestChallenge',
    kind: TkwfOperationKind.query,
    selection: 'challengeToken salt iterations',
    variableTypes: <String, String>{
      'userName': 'String!',
    },
  );

  static const TkwfOperation revokeGrant = TkwfOperation(
    field: 'revokeGrant',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'permissionName': 'String!',
      'providerName': 'String!',
      'providerKey': 'String!',
    },
  );

  static const TkwfOperation rollback = TkwfOperation(
    field: 'rollback',
    kind: TkwfOperationKind.query,
    selection: 'isMenuOpen selfMenuInfo { button { type name key url mediaId articleId appId pagePath } }',
    variableTypes: <String, String>{
      'channelId': 'String!',
      'request': 'RollbackMenuRequestInput!',
    },
  );

  static const TkwfOperation saveArticleReply = TkwfOperation(
    field: 'saveArticleReply',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'request': 'SaveOpsConfigArticleReplyRequestInput!',
    },
  );

  static const TkwfOperation saveChannel = TkwfOperation(
    field: 'saveChannel',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'request': 'SaveChannelRequestInput!',
    },
  );

  static const TkwfOperation saveDegrade = TkwfOperation(
    field: 'saveDegrade',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'request': 'SaveOpsConfigDegradeRequestInput!',
    },
  );

  static const TkwfOperation saveEndpoint = TkwfOperation(
    field: 'saveEndpoint',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'request': 'SaveEndpointRequestInput!',
    },
  );

  static const TkwfOperation saveLotteryPrizes = TkwfOperation(
    field: 'saveLotteryPrizes',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id lotteryActivityId prizeType prizeName prizeValue prizeIcon probability sortOrder isJackpot totalQuantity remainingQuantity isEnabled createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'lotteryActivityId': 'Long!',
      'prizes': '[SaveLotteryPrizeRequestDtoInput!]!',
    },
  );

  static const TkwfOperation saveMaterial = TkwfOperation(
    field: 'saveMaterial',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'material': 'MaterialEntityInput!',
    },
  );

  static const TkwfOperation saveReplyRule = TkwfOperation(
    field: 'saveReplyRule',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'rule': 'ReplyRuleEntityInput!',
    },
  );

  static const TkwfOperation saveReplyText = TkwfOperation(
    field: 'saveReplyText',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'request': 'SaveOpsConfigReplyTextRequestInput!',
    },
  );

  static const TkwfOperation saveRouteRule = TkwfOperation(
    field: 'saveRouteRule',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'rule': 'MessageRouteRuleEntityInput!',
    },
  );

  static const TkwfOperation saveTicket = TkwfOperation(
    field: 'saveTicket',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'request': 'SaveOpsConfigTicketRequestInput!',
    },
  );

  static const TkwfOperation saveWeakIdentity = TkwfOperation(
    field: 'saveWeakIdentity',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'request': 'SaveOpsConfigWeakIdentityRequestInput!',
    },
  );

  static const TkwfOperation searchLogs = TkwfOperation(
    field: 'searchLogs',
    kind: TkwfOperationKind.query,
    selection: 'total items { id userName userId serviceName methodName executionTime durationMs success exception correlationId createTime }',
    variableTypes: <String, String>{
      'query': 'AuditLogQueryInput!',
    },
  );

  static const TkwfOperation setCouponEnabled = TkwfOperation(
    field: 'setCouponEnabled',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id merchantUId couponType couponName description faceValue discountRate minConsumption usageDescription validDays validStartTime validEndTime totalQuantity claimLimit source isExchangeable isEnabled sortOrder createTime updateTime',
    variableTypes: <String, String>{
      'couponId': 'Long!',
      'isEnabled': 'Boolean!',
    },
  );

  static const TkwfOperation setGrant = TkwfOperation(
    field: 'setGrant',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id permissionName providerName providerKey isGranted',
    variableTypes: <String, String>{
      'permissionName': 'String!',
      'providerName': 'String!',
      'providerKey': 'String!',
      'isGranted': 'Boolean!',
    },
  );

  static const TkwfOperation setLotteryActivityEnabled = TkwfOperation(
    field: 'setLotteryActivityEnabled',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id merchantUId activityId templateType costPoints costPointsType dailyLimit totalLimit description isEnabled createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'lotteryActivityId': 'Long!',
      'isEnabled': 'Boolean!',
    },
  );

  static const TkwfOperation setShareActivityEnabled = TkwfOperation(
    field: 'setShareActivityEnabled',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id merchantUId activityId shareTitle shareDescription shareIcon shareLink rewardDescription inviteRewardPoints dailyShareLimit isEnabled createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'shareActivityId': 'Long!',
      'isEnabled': 'Boolean!',
    },
  );

  static const TkwfOperation shareActivity = TkwfOperation(
    field: 'shareActivity',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id merchantUId activityId shareTitle shareDescription shareIcon shareLink rewardDescription inviteRewardPoints dailyShareLimit isEnabled createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'shareActivityId': 'Long!',
    },
  );

  static const TkwfOperation shareActivityStats = TkwfOperation(
    field: 'shareActivityStats',
    kind: TkwfOperationKind.query,
    selection: 'shareCount inviteCount registeredCount',
    variableTypes: <String, String>{
      'shareActivityId': 'Long!',
    },
  );

  static const TkwfOperation shareInviteRanking = TkwfOperation(
    field: 'shareInviteRanking',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { isFromPersistentSource id shareActivityId inviterMemberUId inviteCount rank } } nodes { isFromPersistentSource id shareActivityId inviterMemberUId inviteCount rank } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'ShareInviteRankingFilterInput',
      'order': '[ShareInviteRankingSortInput!]',
    },
  );

  static const TkwfOperation softDeleteBatch = TkwfOperation(
    field: 'softDeleteBatch',
    kind: TkwfOperationKind.query,
    variableTypes: <String, String>{
      'batchId': 'String!',
    },
  );

  static const TkwfOperation stats = TkwfOperation(
    field: 'stats',
    kind: TkwfOperationKind.query,
    selection: 'total succeeded failed avgDurationMs maxDurationMs',
    variableTypes: <String, String>{
      'fromUtc': 'DateTime',
      'toUtc': 'DateTime',
    },
  );

  static const TkwfOperation statusSummary = TkwfOperation(
    field: 'statusSummary',
    kind: TkwfOperationKind.query,
    selection: 'connected connectedDetail todayMessageCount autoReplyHitRate forwardSuccessRate',
    variableTypes: <String, String>{
      'channelId': 'String!',
    },
  );

  static const TkwfOperation store = TkwfOperation(
    field: 'store',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id uId name isMainStore contactName contactPhone businessTime crossNightHour address createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'storeId': 'Long!',
    },
  );

  static const TkwfOperation storeCount = TkwfOperation(
    field: 'storeCount',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id totalStoreCount isFromPersistentSource } } nodes { id totalStoreCount isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'StoreCountFilterInput',
      'order': '[StoreCountSortInput!]',
    },
  );

  static const TkwfOperation storeRankingByBizDate = TkwfOperation(
    field: 'storeRankingByBizDate',
    kind: TkwfOperationKind.query,
    selection: 'rank storeName salesAmount orderCount avgOrderValue',
    variableTypes: <String, String>{
      'bizDate': 'LocalDate!',
      'top': 'Int!',
    },
  );

  static const TkwfOperation storeRankingView = TkwfOperation(
    field: 'storeRankingView',
    kind: TkwfOperationKind.query,
    selection: 'pageInfo { hasNextPage hasPreviousPage startCursor endCursor } edges { cursor node { id bizDate storeUid storeName salesAmount orderCount isFromPersistentSource } } nodes { id bizDate storeUid storeName salesAmount orderCount isFromPersistentSource } totalCount',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'last': 'Int',
      'before': 'String',
      'where': 'StoreRankingViewFilterInput',
      'order': '[StoreRankingViewSortInput!]',
    },
  );

  static const TkwfOperation submitShare = TkwfOperation(
    field: 'submitShare',
    kind: TkwfOperationKind.query,
    selection: 'success errorMessage',
    variableTypes: <String, String>{
      'request': 'SubmitShareRequestDtoInput!',
    },
  );

  static const TkwfOperation summary = TkwfOperation(
    field: 'summary',
    kind: TkwfOperationKind.query,
    selection: 'totalSubscribe totalUnsubscribe netCount netCountRaw isNetNegative dailyAverageSubscribe dailyAverageUnsubscribe dayCount growthRate growthRateUndeterminable',
    variableTypes: <String, String>{
      'channelId': 'String!',
      'from': 'DateTime!',
      'to': 'DateTime!',
      'source': 'String',
    },
  );

  static const TkwfOperation ticket = TkwfOperation(
    field: 'ticket',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id mode ttlSeconds version updatedAt updatedBy',
  );

  static const TkwfOperation toggleActivityStatus = TkwfOperation(
    field: 'toggleActivityStatus',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id merchantUId activityName rechargeAmount bonusAmount totalAmount description validStartTime validEndTime totalQuantity remainingQuantity memberLimit status sortOrder createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'activityId': 'Long!',
      'isEnabled': 'Boolean!',
    },
  );

  static const TkwfOperation trend = TkwfOperation(
    field: 'trend',
    kind: TkwfOperationKind.query,
    selection: 'date newFollows unsubscribes netGrowth source',
    variableTypes: <String, String>{
      'channelId': 'String!',
      'from': 'DateTime!',
      'to': 'DateTime!',
      'source': 'String',
    },
  );

  static const TkwfOperation unlockMerchantUser = TkwfOperation(
    field: 'unlockMerchantUser',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id uId platformUserUId userName wxUnionId wxOpenId isWxBound nickName mobile email avatar gender birthdayDate description merchantUid department roles userStatus isLocked createTime updateTime lastLoginTime lastLoginIp isDeleted',
    variableTypes: <String, String>{
      'userUId': 'String!',
    },
  );

  static const TkwfOperation updateActivity = TkwfOperation(
    field: 'updateActivity',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id merchantUId activityName rechargeAmount bonusAmount totalAmount description validStartTime validEndTime totalQuantity remainingQuantity memberLimit status sortOrder createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'activityId': 'Long!',
      'activityName': 'String',
      'rechargeAmount': 'Decimal',
      'bonusAmount': 'Decimal',
      'validStartTime': 'DateTime',
      'validEndTime': 'DateTime',
      'description': 'String',
      'totalQuantity': 'Int',
      'memberLimit': 'Int',
      'sortOrder': 'Int',
    },
  );

  static const TkwfOperation updateActivityDefinition = TkwfOperation(
    field: 'updateActivityDefinition',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id merchantUId title description category type status limitType limitValue gridPosition qrCodeDuration verificationType startTime endTime createTime updateTime isEnabled isDeleted',
    variableTypes: <String, String>{
      'activityId': 'Long!',
      'title': 'String',
      'description': 'String',
      'startTime': 'DateTime',
      'endTime': 'DateTime',
      'category': 'ActivityCategoryEnum',
      'type': 'ActivityTypeEnum',
      'status': 'ActivityStatusEnum',
      'isEnabled': 'Boolean',
    },
  );

  static const TkwfOperation updateCoupon = TkwfOperation(
    field: 'updateCoupon',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id merchantUId couponType couponName description faceValue discountRate minConsumption usageDescription validDays validStartTime validEndTime totalQuantity claimLimit source isExchangeable isEnabled sortOrder createTime updateTime',
    variableTypes: <String, String>{
      'couponId': 'Long!',
      'couponName': 'String',
      'couponType': 'CouponTypeEnum',
      'faceValue': 'Decimal',
      'description': 'String',
      'discountRate': 'Decimal',
      'minConsumption': 'Decimal',
      'usageDescription': 'String',
      'validDays': 'Int',
      'validStartTime': 'DateTime',
      'validEndTime': 'DateTime',
      'totalQuantity': 'Int',
      'claimLimit': 'Int',
      'isExchangeable': 'Boolean',
      'sortOrder': 'Int',
    },
  );

  static const TkwfOperation updateLotteryActivity = TkwfOperation(
    field: 'updateLotteryActivity',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id merchantUId activityId templateType costPoints costPointsType dailyLimit totalLimit description isEnabled createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'lotteryActivityId': 'Long!',
      'templateType': 'LotteryTemplateEnum',
      'costPoints': 'Decimal',
      'costPointsType': 'String',
      'dailyLimit': 'Int',
      'totalLimit': 'Int',
      'description': 'String',
    },
  );

  static const TkwfOperation updateMerchantUser = TkwfOperation(
    field: 'updateMerchantUser',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id uId platformUserUId userName wxUnionId wxOpenId isWxBound nickName mobile email avatar gender birthdayDate description merchantUid department roles userStatus isLocked createTime updateTime lastLoginTime lastLoginIp isDeleted',
    variableTypes: <String, String>{
      'userUId': 'String!',
      'nickName': 'String',
      'mobile': 'String',
      'email': 'String',
      'department': 'String',
      'roles': 'String',
    },
  );

  static const TkwfOperation updateMyUserInfo = TkwfOperation(
    field: 'updateMyUserInfo',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id uId code userName wxUnionId wxOpenId isWxBound nickName mobile email avatar gender birthdayDate signature userStatus isPlatformAdmin platformRoles memberLevel lastLoginTime lastLoginIp createTime updateTime isDeleted mustChangePassword',
    variableTypes: <String, String>{
      'nickName': 'String',
      'mobile': 'String',
      'email': 'String',
      'avatar': 'String',
    },
  );

  static const TkwfOperation updateProfile = TkwfOperation(
    field: 'updateProfile',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id uId merchantUId memberUId platformUId displayName avatar mobile email nickName gender birthdayDate isMobileVerified totalEarnedPoints totalSpentPoints totalPoints activePoints consumptionPoints experiencePoints currentLevelId currentLevelName registerSource status freezeReasons createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'memberUId': 'String!',
      'nickName': 'String',
      'avatar': 'String',
      'gender': 'GenderEnum',
      'birthdayDate': 'DateTime',
    },
  );

  static const TkwfOperation updateShareActivity = TkwfOperation(
    field: 'updateShareActivity',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id merchantUId activityId shareTitle shareDescription shareIcon shareLink rewardDescription inviteRewardPoints dailyShareLimit isEnabled createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'shareActivityId': 'Long!',
      'shareTitle': 'String',
      'shareDescription': 'String',
      'shareIcon': 'String',
      'shareLink': 'String',
      'rewardDescription': 'String',
      'inviteRewardPoints': 'Decimal',
      'dailyShareLimit': 'Int',
    },
  );

  static const TkwfOperation updateStore = TkwfOperation(
    field: 'updateStore',
    kind: TkwfOperationKind.mutation,
    selection: 'isFromPersistentSource id uId name isMainStore contactName contactPhone businessTime crossNightHour address createTime updateTime isDeleted',
    variableTypes: <String, String>{
      'storeId': 'Long!',
      'name': 'String',
      'contactName': 'String',
      'contactPhone': 'String',
      'businessTime': 'String',
      'address': 'String',
      'isMainStore': 'Boolean',
      'crossNightHour': 'Int',
    },
  );

  static const TkwfOperation validateToken = TkwfOperation(
    field: 'validateToken',
    kind: TkwfOperationKind.query,
    selection: 'userId authType authLevel jti expiresAtUtc claims { key value } channelType',
    variableTypes: <String, String>{
      'accessToken': 'String!',
    },
  );

  static const TkwfOperation verify = TkwfOperation(
    field: 'verify',
    kind: TkwfOperationKind.query,
    selection: 'success errorMessage rewards { type value name }',
    variableTypes: <String, String>{
      'request': 'VerifyActivityRequestDtoInput!',
    },
  );

  static const TkwfOperation verifyCode = TkwfOperation(
    field: 'verifyCode',
    kind: TkwfOperationKind.query,
    selection: 'verified',
    variableTypes: <String, String>{
      'request': 'SmsVerifyRequestInput!',
    },
  );

  static const TkwfOperation verifyMfaChallenge = TkwfOperation(
    field: 'verifyMfaChallenge',
    kind: TkwfOperationKind.query,
    selection: 'success pending pendingTicket method sessionKey userName displayName error',
    variableTypes: <String, String>{
      'pendingTicket': 'String!',
      'code': 'String!',
      'merchantId': 'String',
    },
  );

  static const TkwfOperation weakIdentity = TkwfOperation(
    field: 'weakIdentity',
    kind: TkwfOperationKind.query,
    selection: 'isFromPersistentSource id enabled inactiveDays action recoveryWindowDays excludeBound version updatedAt updatedBy',
  );
}
