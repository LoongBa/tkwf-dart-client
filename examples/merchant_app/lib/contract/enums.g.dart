// GENERATED — DO NOT EDIT. schemaHash=sha256:074663c3e645cf630c6eaf53eb459d8ce3571087a5ad5810e58b2558335a986b contractHash=sha256:bbb0659b027324cf57d29f7884fdf7222ccd0d8b697136973adad266659f16a8 generator=tkwf_dart_codegen v0.1.0

enum ActivityCategoryEnum {
  task('TASK'),
  promotion('PROMOTION'),
  benefit('BENEFIT');

  const ActivityCategoryEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static ActivityCategoryEnum fromWire(String value) {
    switch (value) {
      case 'TASK':
        return ActivityCategoryEnum.task;
      case 'PROMOTION':
        return ActivityCategoryEnum.promotion;
      case 'BENEFIT':
        return ActivityCategoryEnum.benefit;
      default:
        throw FormatException('Unknown ActivityCategoryEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum ActivityStatusEnum {
  draft('DRAFT'),
  active('ACTIVE'),
  ended('ENDED'),
  upcoming('UPCOMING');

  const ActivityStatusEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static ActivityStatusEnum fromWire(String value) {
    switch (value) {
      case 'DRAFT':
        return ActivityStatusEnum.draft;
      case 'ACTIVE':
        return ActivityStatusEnum.active;
      case 'ENDED':
        return ActivityStatusEnum.ended;
      case 'UPCOMING':
        return ActivityStatusEnum.upcoming;
      default:
        throw FormatException('Unknown ActivityStatusEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum ActivityTypeEnum {
  normal('NORMAL'),
  verification('VERIFICATION');

  const ActivityTypeEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static ActivityTypeEnum fromWire(String value) {
    switch (value) {
      case 'NORMAL':
        return ActivityTypeEnum.normal;
      case 'VERIFICATION':
        return ActivityTypeEnum.verification;
      default:
        throw FormatException('Unknown ActivityTypeEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum ApplyPolicy {
  beforeResolver('BEFORE_RESOLVER'),
  afterResolver('AFTER_RESOLVER'),
  validation('VALIDATION');

  const ApplyPolicy(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static ApplyPolicy fromWire(String value) {
    switch (value) {
      case 'BEFORE_RESOLVER':
        return ApplyPolicy.beforeResolver;
      case 'AFTER_RESOLVER':
        return ApplyPolicy.afterResolver;
      case 'VALIDATION':
        return ApplyPolicy.validation;
      default:
        throw FormatException('Unknown ApplyPolicy wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum BalanceActivityStatusEnum {
  active('ACTIVE'),
  ended('ENDED'),
  soldOut('SOLD_OUT'),
  disabled('DISABLED');

  const BalanceActivityStatusEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static BalanceActivityStatusEnum fromWire(String value) {
    switch (value) {
      case 'ACTIVE':
        return BalanceActivityStatusEnum.active;
      case 'ENDED':
        return BalanceActivityStatusEnum.ended;
      case 'SOLD_OUT':
        return BalanceActivityStatusEnum.soldOut;
      case 'DISABLED':
        return BalanceActivityStatusEnum.disabled;
      default:
        throw FormatException('Unknown BalanceActivityStatusEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum BalanceChangeTypeEnum {
  recharge('RECHARGE'),
  consumption('CONSUMPTION'),
  refund('REFUND'),
  adminAdjust('ADMIN_ADJUST'),
  systemRefund('SYSTEM_REFUND');

  const BalanceChangeTypeEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static BalanceChangeTypeEnum fromWire(String value) {
    switch (value) {
      case 'RECHARGE':
        return BalanceChangeTypeEnum.recharge;
      case 'CONSUMPTION':
        return BalanceChangeTypeEnum.consumption;
      case 'REFUND':
        return BalanceChangeTypeEnum.refund;
      case 'ADMIN_ADJUST':
        return BalanceChangeTypeEnum.adminAdjust;
      case 'SYSTEM_REFUND':
        return BalanceChangeTypeEnum.systemRefund;
      default:
        throw FormatException('Unknown BalanceChangeTypeEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum BalancePaymentMethodEnum {
  weChatPay('WE_CHAT_PAY'),
  alipay('ALIPAY'),
  balancePay('BALANCE_PAY');

  const BalancePaymentMethodEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static BalancePaymentMethodEnum fromWire(String value) {
    switch (value) {
      case 'WE_CHAT_PAY':
        return BalancePaymentMethodEnum.weChatPay;
      case 'ALIPAY':
        return BalancePaymentMethodEnum.alipay;
      case 'BALANCE_PAY':
        return BalancePaymentMethodEnum.balancePay;
      default:
        throw FormatException('Unknown BalancePaymentMethodEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum BalanceSourceEnum {
  rechargeActivity('RECHARGE_ACTIVITY'),
  directRecharge('DIRECT_RECHARGE'),
  orderConsumption('ORDER_CONSUMPTION'),
  orderRefund('ORDER_REFUND'),
  manualAdjust('MANUAL_ADJUST'),
  accountClose('ACCOUNT_CLOSE');

  const BalanceSourceEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static BalanceSourceEnum fromWire(String value) {
    switch (value) {
      case 'RECHARGE_ACTIVITY':
        return BalanceSourceEnum.rechargeActivity;
      case 'DIRECT_RECHARGE':
        return BalanceSourceEnum.directRecharge;
      case 'ORDER_CONSUMPTION':
        return BalanceSourceEnum.orderConsumption;
      case 'ORDER_REFUND':
        return BalanceSourceEnum.orderRefund;
      case 'MANUAL_ADJUST':
        return BalanceSourceEnum.manualAdjust;
      case 'ACCOUNT_CLOSE':
        return BalanceSourceEnum.accountClose;
      default:
        throw FormatException('Unknown BalanceSourceEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum BatchStatusEnum {
  draft('DRAFT'),
  pending('PENDING'),
  done('DONE'),
  invalid('INVALID'),
  rollback('ROLLBACK');

  const BatchStatusEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static BatchStatusEnum fromWire(String value) {
    switch (value) {
      case 'DRAFT':
        return BatchStatusEnum.draft;
      case 'PENDING':
        return BatchStatusEnum.pending;
      case 'DONE':
        return BatchStatusEnum.done;
      case 'INVALID':
        return BatchStatusEnum.invalid;
      case 'ROLLBACK':
        return BatchStatusEnum.rollback;
      default:
        throw FormatException('Unknown BatchStatusEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum CashierSystemTypeEnum {
  unset('UNSET'),
  moshushi('MOSHUSHI');

  const CashierSystemTypeEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static CashierSystemTypeEnum fromWire(String value) {
    switch (value) {
      case 'UNSET':
        return CashierSystemTypeEnum.unset;
      case 'MOSHUSHI':
        return CashierSystemTypeEnum.moshushi;
      default:
        throw FormatException('Unknown CashierSystemTypeEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum ClaimSourceEnum {
  directClaim('DIRECT_CLAIM'),
  activityReward('ACTIVITY_REWARD'),
  exchange('EXCHANGE'),
  lottery('LOTTERY'),
  adminGrant('ADMIN_GRANT'),
  registerGift('REGISTER_GIFT');

  const ClaimSourceEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static ClaimSourceEnum fromWire(String value) {
    switch (value) {
      case 'DIRECT_CLAIM':
        return ClaimSourceEnum.directClaim;
      case 'ACTIVITY_REWARD':
        return ClaimSourceEnum.activityReward;
      case 'EXCHANGE':
        return ClaimSourceEnum.exchange;
      case 'LOTTERY':
        return ClaimSourceEnum.lottery;
      case 'ADMIN_GRANT':
        return ClaimSourceEnum.adminGrant;
      case 'REGISTER_GIFT':
        return ClaimSourceEnum.registerGift;
      default:
        throw FormatException('Unknown ClaimSourceEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum CouponMatchStatusEnum {
  unmatched('UNMATCHED'),
  matched('MATCHED'),
  outScope('OUT_SCOPE'),
  unset('UNSET');

  const CouponMatchStatusEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static CouponMatchStatusEnum fromWire(String value) {
    switch (value) {
      case 'UNMATCHED':
        return CouponMatchStatusEnum.unmatched;
      case 'MATCHED':
        return CouponMatchStatusEnum.matched;
      case 'OUT_SCOPE':
        return CouponMatchStatusEnum.outScope;
      case 'UNSET':
        return CouponMatchStatusEnum.unset;
      default:
        throw FormatException('Unknown CouponMatchStatusEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum CouponMatchTypeEnum {
  unset('UNSET'),
  exactMatch('EXACT_MATCH'),
  fuzzyMatch('FUZZY_MATCH'),
  manualMatch('MANUAL_MATCH');

  const CouponMatchTypeEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static CouponMatchTypeEnum fromWire(String value) {
    switch (value) {
      case 'UNSET':
        return CouponMatchTypeEnum.unset;
      case 'EXACT_MATCH':
        return CouponMatchTypeEnum.exactMatch;
      case 'FUZZY_MATCH':
        return CouponMatchTypeEnum.fuzzyMatch;
      case 'MANUAL_MATCH':
        return CouponMatchTypeEnum.manualMatch;
      default:
        throw FormatException('Unknown CouponMatchTypeEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum CouponPlatformEnum {
  other('OTHER'),
  selfOwned('SELF_OWNED'),
  meituan('MEITUAN'),
  douyin('DOUYIN'),
  aliPay('ALI_PAY'),
  unset('UNSET');

  const CouponPlatformEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static CouponPlatformEnum fromWire(String value) {
    switch (value) {
      case 'OTHER':
        return CouponPlatformEnum.other;
      case 'SELF_OWNED':
        return CouponPlatformEnum.selfOwned;
      case 'MEITUAN':
        return CouponPlatformEnum.meituan;
      case 'DOUYIN':
        return CouponPlatformEnum.douyin;
      case 'ALI_PAY':
        return CouponPlatformEnum.aliPay;
      case 'UNSET':
        return CouponPlatformEnum.unset;
      default:
        throw FormatException('Unknown CouponPlatformEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum CouponReconRiskLevelEnum {
  noRisk('NO_RISK'),
  lowRisk('LOW_RISK'),
  mediumRisk('MEDIUM_RISK'),
  highRisk('HIGH_RISK');

  const CouponReconRiskLevelEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static CouponReconRiskLevelEnum fromWire(String value) {
    switch (value) {
      case 'NO_RISK':
        return CouponReconRiskLevelEnum.noRisk;
      case 'LOW_RISK':
        return CouponReconRiskLevelEnum.lowRisk;
      case 'MEDIUM_RISK':
        return CouponReconRiskLevelEnum.mediumRisk;
      case 'HIGH_RISK':
        return CouponReconRiskLevelEnum.highRisk;
      default:
        throw FormatException('Unknown CouponReconRiskLevelEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum CouponReconStatusEnum {
  pending('PENDING'),
  completed('COMPLETED'),
  needReview('NEED_REVIEW'),
  reviewCompleted('REVIEW_COMPLETED');

  const CouponReconStatusEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static CouponReconStatusEnum fromWire(String value) {
    switch (value) {
      case 'PENDING':
        return CouponReconStatusEnum.pending;
      case 'COMPLETED':
        return CouponReconStatusEnum.completed;
      case 'NEED_REVIEW':
        return CouponReconStatusEnum.needReview;
      case 'REVIEW_COMPLETED':
        return CouponReconStatusEnum.reviewCompleted;
      default:
        throw FormatException('Unknown CouponReconStatusEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum CouponSourceEnum {
  direct('DIRECT'),
  activity('ACTIVITY'),
  exchange('EXCHANGE'),
  admin('ADMIN');

  const CouponSourceEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static CouponSourceEnum fromWire(String value) {
    switch (value) {
      case 'DIRECT':
        return CouponSourceEnum.direct;
      case 'ACTIVITY':
        return CouponSourceEnum.activity;
      case 'EXCHANGE':
        return CouponSourceEnum.exchange;
      case 'ADMIN':
        return CouponSourceEnum.admin;
      default:
        throw FormatException('Unknown CouponSourceEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum CouponStatusEnum {
  unused('UNUSED'),
  used('USED'),
  expired('EXPIRED'),
  frozen('FROZEN');

  const CouponStatusEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static CouponStatusEnum fromWire(String value) {
    switch (value) {
      case 'UNUSED':
        return CouponStatusEnum.unused;
      case 'USED':
        return CouponStatusEnum.used;
      case 'EXPIRED':
        return CouponStatusEnum.expired;
      case 'FROZEN':
        return CouponStatusEnum.frozen;
      default:
        throw FormatException('Unknown CouponStatusEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum CouponTypeEnum {
  cashVoucher('CASH_VOUCHER'),
  discountVoucher('DISCOUNT_VOUCHER'),
  exchangeVoucher('EXCHANGE_VOUCHER'),
  giftVoucher('GIFT_VOUCHER');

  const CouponTypeEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static CouponTypeEnum fromWire(String value) {
    switch (value) {
      case 'CASH_VOUCHER':
        return CouponTypeEnum.cashVoucher;
      case 'DISCOUNT_VOUCHER':
        return CouponTypeEnum.discountVoucher;
      case 'EXCHANGE_VOUCHER':
        return CouponTypeEnum.exchangeVoucher;
      case 'GIFT_VOUCHER':
        return CouponTypeEnum.giftVoucher;
      default:
        throw FormatException('Unknown CouponTypeEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum CouponVerificationStatusEnum {
  unredeemed('UNREDEEMED'),
  redeemed('REDEEMED'),
  redeemedAndRefunded('REDEEMED_AND_REFUNDED');

  const CouponVerificationStatusEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static CouponVerificationStatusEnum fromWire(String value) {
    switch (value) {
      case 'UNREDEEMED':
        return CouponVerificationStatusEnum.unredeemed;
      case 'REDEEMED':
        return CouponVerificationStatusEnum.redeemed;
      case 'REDEEMED_AND_REFUNDED':
        return CouponVerificationStatusEnum.redeemedAndRefunded;
      default:
        throw FormatException('Unknown CouponVerificationStatusEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum EnumLoginAuthType {
  password('PASSWORD'),
  smsCode('SMS_CODE'),
  weChatScan('WE_CHAT_SCAN'),
  weChatApplet('WE_CHAT_APPLET'),
  oAuth('O_AUTH'),
  securePassword('SECURE_PASSWORD'),
  federated('FEDERATED'),
  unset('UNSET');

  const EnumLoginAuthType(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static EnumLoginAuthType fromWire(String value) {
    switch (value) {
      case 'PASSWORD':
        return EnumLoginAuthType.password;
      case 'SMS_CODE':
        return EnumLoginAuthType.smsCode;
      case 'WE_CHAT_SCAN':
        return EnumLoginAuthType.weChatScan;
      case 'WE_CHAT_APPLET':
        return EnumLoginAuthType.weChatApplet;
      case 'O_AUTH':
        return EnumLoginAuthType.oAuth;
      case 'SECURE_PASSWORD':
        return EnumLoginAuthType.securePassword;
      case 'FEDERATED':
        return EnumLoginAuthType.federated;
      case 'UNSET':
        return EnumLoginAuthType.unset;
      default:
        throw FormatException('Unknown EnumLoginAuthType wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum EnumLoginFrom {
  customized('CUSTOMIZED'),
  pcWeb('PC_WEB'),
  mobileWeb('MOBILE_WEB'),
  app('APP'),
  wechatWep('WECHAT_WEP'),
  wechatApp('WECHAT_APP'),
  aliPayWeb('ALI_PAY_WEB'),
  aliPayApp('ALI_PAY_APP'),
  eLinkApp('E_LINK_APP'),
  system('SYSTEM'),
  tester('TESTER'),
  unset('UNSET');

  const EnumLoginFrom(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static EnumLoginFrom fromWire(String value) {
    switch (value) {
      case 'CUSTOMIZED':
        return EnumLoginFrom.customized;
      case 'PC_WEB':
        return EnumLoginFrom.pcWeb;
      case 'MOBILE_WEB':
        return EnumLoginFrom.mobileWeb;
      case 'APP':
        return EnumLoginFrom.app;
      case 'WECHAT_WEP':
        return EnumLoginFrom.wechatWep;
      case 'WECHAT_APP':
        return EnumLoginFrom.wechatApp;
      case 'ALI_PAY_WEB':
        return EnumLoginFrom.aliPayWeb;
      case 'ALI_PAY_APP':
        return EnumLoginFrom.aliPayApp;
      case 'E_LINK_APP':
        return EnumLoginFrom.eLinkApp;
      case 'SYSTEM':
        return EnumLoginFrom.system;
      case 'TESTER':
        return EnumLoginFrom.tester;
      case 'UNSET':
        return EnumLoginFrom.unset;
      default:
        throw FormatException('Unknown EnumLoginFrom wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum FeatureValueType {
  boolean('BOOLEAN'),
  string('STRING'),
  int_('INT'),
  decimal('DECIMAL'),
  dateTime('DATE_TIME'),
  json('JSON');

  const FeatureValueType(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static FeatureValueType fromWire(String value) {
    switch (value) {
      case 'BOOLEAN':
        return FeatureValueType.boolean;
      case 'STRING':
        return FeatureValueType.string;
      case 'INT':
        return FeatureValueType.int_;
      case 'DECIMAL':
        return FeatureValueType.decimal;
      case 'DATE_TIME':
        return FeatureValueType.dateTime;
      case 'JSON':
        return FeatureValueType.json;
      default:
        throw FormatException('Unknown FeatureValueType wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum GenderEnum {
  unknown('UNKNOWN'),
  male('MALE'),
  female('FEMALE'),
  unset('UNSET');

  const GenderEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static GenderEnum fromWire(String value) {
    switch (value) {
      case 'UNKNOWN':
        return GenderEnum.unknown;
      case 'MALE':
        return GenderEnum.male;
      case 'FEMALE':
        return GenderEnum.female;
      case 'UNSET':
        return GenderEnum.unset;
      default:
        throw FormatException('Unknown GenderEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum InviteStatusEnum {
  pending('PENDING'),
  registered('REGISTERED'),
  expired('EXPIRED'),
  rewarded('REWARDED');

  const InviteStatusEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static InviteStatusEnum fromWire(String value) {
    switch (value) {
      case 'PENDING':
        return InviteStatusEnum.pending;
      case 'REGISTERED':
        return InviteStatusEnum.registered;
      case 'EXPIRED':
        return InviteStatusEnum.expired;
      case 'REWARDED':
        return InviteStatusEnum.rewarded;
      default:
        throw FormatException('Unknown InviteStatusEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum LimitTypeEnum {
  daily('DAILY'),
  monthly('MONTHLY'),
  once('ONCE');

  const LimitTypeEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static LimitTypeEnum fromWire(String value) {
    switch (value) {
      case 'DAILY':
        return LimitTypeEnum.daily;
      case 'MONTHLY':
        return LimitTypeEnum.monthly;
      case 'ONCE':
        return LimitTypeEnum.once;
      default:
        throw FormatException('Unknown LimitTypeEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum LotteryPrizeTypeEnum {
  activePoints('ACTIVE_POINTS'),
  consumptionPoints('CONSUMPTION_POINTS'),
  coupon('COUPON'),
  none('NONE');

  const LotteryPrizeTypeEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static LotteryPrizeTypeEnum fromWire(String value) {
    switch (value) {
      case 'ACTIVE_POINTS':
        return LotteryPrizeTypeEnum.activePoints;
      case 'CONSUMPTION_POINTS':
        return LotteryPrizeTypeEnum.consumptionPoints;
      case 'COUPON':
        return LotteryPrizeTypeEnum.coupon;
      case 'NONE':
        return LotteryPrizeTypeEnum.none;
      default:
        throw FormatException('Unknown LotteryPrizeTypeEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum LotteryTemplateEnum {
  wheel('WHEEL'),
  scratchCard('SCRATCH_CARD'),
  mysteryBox('MYSTERY_BOX');

  const LotteryTemplateEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static LotteryTemplateEnum fromWire(String value) {
    switch (value) {
      case 'WHEEL':
        return LotteryTemplateEnum.wheel;
      case 'SCRATCH_CARD':
        return LotteryTemplateEnum.scratchCard;
      case 'MYSTERY_BOX':
        return LotteryTemplateEnum.mysteryBox;
      default:
        throw FormatException('Unknown LotteryTemplateEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum MemberStatusEnum {
  normal('NORMAL'),
  frozen('FROZEN'),
  disabled('DISABLED');

  const MemberStatusEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static MemberStatusEnum fromWire(String value) {
    switch (value) {
      case 'NORMAL':
        return MemberStatusEnum.normal;
      case 'FROZEN':
        return MemberStatusEnum.frozen;
      case 'DISABLED':
        return MemberStatusEnum.disabled;
      default:
        throw FormatException('Unknown MemberStatusEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum MerchantStatusEnum {
  inactive('INACTIVE'),
  normal('NORMAL'),
  suspended('SUSPENDED'),
  terminated('TERMINATED'),
  unknown('UNKNOWN');

  const MerchantStatusEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static MerchantStatusEnum fromWire(String value) {
    switch (value) {
      case 'INACTIVE':
        return MerchantStatusEnum.inactive;
      case 'NORMAL':
        return MerchantStatusEnum.normal;
      case 'SUSPENDED':
        return MerchantStatusEnum.suspended;
      case 'TERMINATED':
        return MerchantStatusEnum.terminated;
      case 'UNKNOWN':
        return MerchantStatusEnum.unknown;
      default:
        throw FormatException('Unknown MerchantStatusEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum OrderChannelEnum {
  otherChannel('OTHER_CHANNEL'),
  merchantApp('MERCHANT_APP'),
  merchantWechat('MERCHANT_WECHAT'),
  merchantStore('MERCHANT_STORE'),
  alipay('ALIPAY'),
  meituan('MEITUAN'),
  douyin('DOUYIN');

  const OrderChannelEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static OrderChannelEnum fromWire(String value) {
    switch (value) {
      case 'OTHER_CHANNEL':
        return OrderChannelEnum.otherChannel;
      case 'MERCHANT_APP':
        return OrderChannelEnum.merchantApp;
      case 'MERCHANT_WECHAT':
        return OrderChannelEnum.merchantWechat;
      case 'MERCHANT_STORE':
        return OrderChannelEnum.merchantStore;
      case 'ALIPAY':
        return OrderChannelEnum.alipay;
      case 'MEITUAN':
        return OrderChannelEnum.meituan;
      case 'DOUYIN':
        return OrderChannelEnum.douyin;
      default:
        throw FormatException('Unknown OrderChannelEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum OrderStatusTypeEnum {
  cancelled('CANCELLED'),
  completed('COMPLETED'),
  refunded('REFUNDED');

  const OrderStatusTypeEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static OrderStatusTypeEnum fromWire(String value) {
    switch (value) {
      case 'CANCELLED':
        return OrderStatusTypeEnum.cancelled;
      case 'COMPLETED':
        return OrderStatusTypeEnum.completed;
      case 'REFUNDED':
        return OrderStatusTypeEnum.refunded;
      default:
        throw FormatException('Unknown OrderStatusTypeEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum PaymentStatusTypeEnum {
  unpaid('UNPAID'),
  paid('PAID'),
  refunded('REFUNDED'),
  failed('FAILED');

  const PaymentStatusTypeEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static PaymentStatusTypeEnum fromWire(String value) {
    switch (value) {
      case 'UNPAID':
        return PaymentStatusTypeEnum.unpaid;
      case 'PAID':
        return PaymentStatusTypeEnum.paid;
      case 'REFUNDED':
        return PaymentStatusTypeEnum.refunded;
      case 'FAILED':
        return PaymentStatusTypeEnum.failed;
      default:
        throw FormatException('Unknown PaymentStatusTypeEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum PrizeTypeEnum {
  points('POINTS'),
  coupon('COUPON');

  const PrizeTypeEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static PrizeTypeEnum fromWire(String value) {
    switch (value) {
      case 'POINTS':
        return PrizeTypeEnum.points;
      case 'COUPON':
        return PrizeTypeEnum.coupon;
      default:
        throw FormatException('Unknown PrizeTypeEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum SortEnumType {
  asc('ASC'),
  desc('DESC');

  const SortEnumType(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static SortEnumType fromWire(String value) {
    switch (value) {
      case 'ASC':
        return SortEnumType.asc;
      case 'DESC':
        return SortEnumType.desc;
      default:
        throw FormatException('Unknown SortEnumType wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum TradeTypeEnum {
  receive('RECEIVE'),
  pay('PAY'),
  refund('REFUND');

  const TradeTypeEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static TradeTypeEnum fromWire(String value) {
    switch (value) {
      case 'RECEIVE':
        return TradeTypeEnum.receive;
      case 'PAY':
        return TradeTypeEnum.pay;
      case 'REFUND':
        return TradeTypeEnum.refund;
      default:
        throw FormatException('Unknown TradeTypeEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum UserStatusEnum {
  normal('NORMAL'),
  pending('PENDING'),
  locked('LOCKED'),
  disabled('DISABLED');

  const UserStatusEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static UserStatusEnum fromWire(String value) {
    switch (value) {
      case 'NORMAL':
        return UserStatusEnum.normal;
      case 'PENDING':
        return UserStatusEnum.pending;
      case 'LOCKED':
        return UserStatusEnum.locked;
      case 'DISABLED':
        return UserStatusEnum.disabled;
      default:
        throw FormatException('Unknown UserStatusEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum VerificationTypeEnum {
  scanQr('SCAN_QR'),
  manual('MANUAL');

  const VerificationTypeEnum(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static VerificationTypeEnum fromWire(String value) {
    switch (value) {
      case 'SCAN_QR':
        return VerificationTypeEnum.scanQr;
      case 'MANUAL':
        return VerificationTypeEnum.manual;
      default:
        throw FormatException('Unknown VerificationTypeEnum wire value: $value');
    }
  }

  String toJson() => wireValue;
}
