// GENERATED — DO NOT EDIT. schemaHash=sha256:3df9b30303c3990a7be296295d553430fee96880abd2a1e3c2be976745436827 contractHash=sha256:d6ac02997acfeac5fb7934426579ade9845f1581abc2511f1b5547e1e24a6ec7 generator=tkwf_dart_codegen v0.1.0

import 'package:tkwf_dart_client/tkwf_dart_client.dart';
import 'enums.g.dart';

class BooleanOperationFilterInput {
  const BooleanOperationFilterInput({
    this.eq,
    this.neq,
  });

  final bool? eq;
  final bool? neq;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
  };

  factory BooleanOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return BooleanOperationFilterInput(
      eq: json['eq'] == null ? null : tkwfDecodeBool(json['eq'], 'BooleanOperationFilterInput.eq'),
      neq: json['neq'] == null ? null : tkwfDecodeBool(json['neq'], 'BooleanOperationFilterInput.neq'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (eq != null) 'eq': eq,
      if (neq != null) 'neq': neq,
    };
  }
}

class ChannelConfig {
  const ChannelConfig({
    required this.id,
    this.labels,
    required this.tags,
    this.notes,
    required this.regions,
    required this.enabled,
  });

  final int id;
  final List<String?>? labels;
  final List<String> tags;
  final List<String>? notes;
  final List<String?> regions;
  final bool enabled;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'labels': 'labels',
    'tags': 'tags',
    'notes': 'notes',
    'regions': 'regions',
    'enabled': 'enabled',
  };

  factory ChannelConfig.fromJson(Map<String, dynamic> json) {
    return ChannelConfig(
      id: tkwfDecodeInt(json['id'], 'ChannelConfig.id'),
      labels: json['labels'] == null ? null : tkwfDecodeListOf<String?>(json['labels'], 'ChannelConfig.labels', (item, itemPath) => item == null ? null : tkwfDecodeString(item, itemPath)),
      tags: tkwfDecodeListOf<String>(json['tags'], 'ChannelConfig.tags', (item, itemPath) => tkwfDecodeString(item, itemPath)),
      notes: json['notes'] == null ? null : tkwfDecodeListOf<String>(json['notes'], 'ChannelConfig.notes', (item, itemPath) => tkwfDecodeString(item, itemPath)),
      regions: tkwfDecodeListOf<String?>(json['regions'], 'ChannelConfig.regions', (item, itemPath) => item == null ? null : tkwfDecodeString(item, itemPath)),
      enabled: tkwfDecodeBool(json['enabled'], 'ChannelConfig.enabled'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      if (labels != null) 'labels': labels,
      'tags': tags,
      if (notes != null) 'notes': notes,
      'regions': regions,
      'enabled': enabled,
    };
  }
}

class ChannelConfigConnection {
  const ChannelConfigConnection({
    required this.totalCount,
    required this.nodes,
    required this.pageInfo,
  });

  final int totalCount;
  final List<ChannelConfig> nodes;
  final PageInfo pageInfo;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'totalCount': 'totalCount',
    'nodes': 'nodes',
    'pageInfo': 'pageInfo',
  };

  factory ChannelConfigConnection.fromJson(Map<String, dynamic> json) {
    return ChannelConfigConnection(
      totalCount: tkwfDecodeInt(json['totalCount'], 'ChannelConfigConnection.totalCount'),
      nodes: tkwfDecodeListOf<ChannelConfig>(json['nodes'], 'ChannelConfigConnection.nodes', (item, itemPath) => ChannelConfig.fromJson(tkwfDecodeMap(item, itemPath))),
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'ChannelConfigConnection.pageInfo')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'totalCount': totalCount,
      'nodes': nodes.map((e) => e.toJson()).toList(),
      'pageInfo': pageInfo.toJson(),
    };
  }
}

class ChannelConfigFilterInput {
  const ChannelConfigFilterInput({
    this.and,
    this.or,
    this.id,
    this.enabled,
  });

  final List<ChannelConfigFilterInput>? and;
  final List<ChannelConfigFilterInput>? or;
  final LongOperationFilterInput? id;
  final BooleanOperationFilterInput? enabled;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'enabled': 'enabled',
  };

  factory ChannelConfigFilterInput.fromJson(Map<String, dynamic> json) {
    return ChannelConfigFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<ChannelConfigFilterInput>(json['and'], 'ChannelConfigFilterInput.and', (item, itemPath) => ChannelConfigFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<ChannelConfigFilterInput>(json['or'], 'ChannelConfigFilterInput.or', (item, itemPath) => ChannelConfigFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'ChannelConfigFilterInput.id')),
      enabled: json['enabled'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['enabled'], 'ChannelConfigFilterInput.enabled')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (enabled != null) 'enabled': enabled!.toJson(),
    };
  }
}

class DateTimeOperationFilterInput {
  const DateTimeOperationFilterInput({
    this.eq,
    this.neq,
    this.gt,
    this.gte,
    this.lt,
    this.lte,
  });

  final DateTime? eq;
  final DateTime? neq;
  final DateTime? gt;
  final DateTime? gte;
  final DateTime? lt;
  final DateTime? lte;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'gt': 'gt',
    'gte': 'gte',
    'lt': 'lt',
    'lte': 'lte',
  };

  factory DateTimeOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return DateTimeOperationFilterInput(
      eq: json['eq'] == null ? null : tkwfDecodeDateTime(json['eq'], 'DateTimeOperationFilterInput.eq'),
      neq: json['neq'] == null ? null : tkwfDecodeDateTime(json['neq'], 'DateTimeOperationFilterInput.neq'),
      gt: json['gt'] == null ? null : tkwfDecodeDateTime(json['gt'], 'DateTimeOperationFilterInput.gt'),
      gte: json['gte'] == null ? null : tkwfDecodeDateTime(json['gte'], 'DateTimeOperationFilterInput.gte'),
      lt: json['lt'] == null ? null : tkwfDecodeDateTime(json['lt'], 'DateTimeOperationFilterInput.lt'),
      lte: json['lte'] == null ? null : tkwfDecodeDateTime(json['lte'], 'DateTimeOperationFilterInput.lte'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (eq != null) 'eq': tkwfEncodeDateTime(eq!),
      if (neq != null) 'neq': tkwfEncodeDateTime(neq!),
      if (gt != null) 'gt': tkwfEncodeDateTime(gt!),
      if (gte != null) 'gte': tkwfEncodeDateTime(gte!),
      if (lt != null) 'lt': tkwfEncodeDateTime(lt!),
      if (lte != null) 'lte': tkwfEncodeDateTime(lte!),
    };
  }
}

class DecimalOperationFilterInput {
  const DecimalOperationFilterInput({
    this.eq,
    this.neq,
    this.gt,
    this.gte,
    this.lt,
    this.lte,
    this.in_,
    this.nin,
  });

  final String? eq;
  final String? neq;
  final String? gt;
  final String? gte;
  final String? lt;
  final String? lte;
  final List<String>? in_;
  final List<String>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'gt': 'gt',
    'gte': 'gte',
    'lt': 'lt',
    'lte': 'lte',
    'in_': 'in',
    'nin': 'nin',
  };

  factory DecimalOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return DecimalOperationFilterInput(
      eq: json['eq'] == null ? null : tkwfDecodeDecimal(json['eq'], 'DecimalOperationFilterInput.eq'),
      neq: json['neq'] == null ? null : tkwfDecodeDecimal(json['neq'], 'DecimalOperationFilterInput.neq'),
      gt: json['gt'] == null ? null : tkwfDecodeDecimal(json['gt'], 'DecimalOperationFilterInput.gt'),
      gte: json['gte'] == null ? null : tkwfDecodeDecimal(json['gte'], 'DecimalOperationFilterInput.gte'),
      lt: json['lt'] == null ? null : tkwfDecodeDecimal(json['lt'], 'DecimalOperationFilterInput.lt'),
      lte: json['lte'] == null ? null : tkwfDecodeDecimal(json['lte'], 'DecimalOperationFilterInput.lte'),
      in_: json['in'] == null ? null : tkwfDecodeListOf<String>(json['in'], 'DecimalOperationFilterInput.in', (item, itemPath) => tkwfDecodeDecimal(item, itemPath)),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<String>(json['nin'], 'DecimalOperationFilterInput.nin', (item, itemPath) => tkwfDecodeDecimal(item, itemPath)),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (eq != null) 'eq': eq,
      if (neq != null) 'neq': neq,
      if (gt != null) 'gt': gt,
      if (gte != null) 'gte': gte,
      if (lt != null) 'lt': lt,
      if (lte != null) 'lte': lte,
      if (in_ != null) 'in': in_,
      if (nin != null) 'nin': nin,
    };
  }
}

class LoginPayload {
  const LoginPayload({
    required this.success,
    this.userName,
    this.displayName,
    this.sessionKey,
  });

  final bool success;
  final String? userName;
  final String? displayName;
  final String? sessionKey;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'success': 'success',
    'userName': 'userName',
    'displayName': 'displayName',
    'sessionKey': 'sessionKey',
  };

  factory LoginPayload.fromJson(Map<String, dynamic> json) {
    return LoginPayload(
      success: tkwfDecodeBool(json['success'], 'LoginPayload.success'),
      userName: json['userName'] == null ? null : tkwfDecodeString(json['userName'], 'LoginPayload.userName'),
      displayName: json['displayName'] == null ? null : tkwfDecodeString(json['displayName'], 'LoginPayload.displayName'),
      sessionKey: json['sessionKey'] == null ? null : tkwfDecodeString(json['sessionKey'], 'LoginPayload.sessionKey'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'success': success,
      if (userName != null) 'userName': userName,
      if (displayName != null) 'displayName': displayName,
      if (sessionKey != null) 'sessionKey': sessionKey,
    };
  }
}

class LongOperationFilterInput {
  const LongOperationFilterInput({
    this.eq,
    this.neq,
    this.gt,
    this.gte,
    this.lt,
    this.lte,
    this.in_,
    this.nin,
  });

  final int? eq;
  final int? neq;
  final int? gt;
  final int? gte;
  final int? lt;
  final int? lte;
  final List<int>? in_;
  final List<int>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'gt': 'gt',
    'gte': 'gte',
    'lt': 'lt',
    'lte': 'lte',
    'in_': 'in',
    'nin': 'nin',
  };

  factory LongOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return LongOperationFilterInput(
      eq: json['eq'] == null ? null : tkwfDecodeInt(json['eq'], 'LongOperationFilterInput.eq'),
      neq: json['neq'] == null ? null : tkwfDecodeInt(json['neq'], 'LongOperationFilterInput.neq'),
      gt: json['gt'] == null ? null : tkwfDecodeInt(json['gt'], 'LongOperationFilterInput.gt'),
      gte: json['gte'] == null ? null : tkwfDecodeInt(json['gte'], 'LongOperationFilterInput.gte'),
      lt: json['lt'] == null ? null : tkwfDecodeInt(json['lt'], 'LongOperationFilterInput.lt'),
      lte: json['lte'] == null ? null : tkwfDecodeInt(json['lte'], 'LongOperationFilterInput.lte'),
      in_: json['in'] == null ? null : tkwfDecodeListOf<int>(json['in'], 'LongOperationFilterInput.in', (item, itemPath) => tkwfDecodeInt(item, itemPath)),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<int>(json['nin'], 'LongOperationFilterInput.nin', (item, itemPath) => tkwfDecodeInt(item, itemPath)),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (eq != null) 'eq': eq,
      if (neq != null) 'neq': neq,
      if (gt != null) 'gt': gt,
      if (gte != null) 'gte': gte,
      if (lt != null) 'lt': lt,
      if (lte != null) 'lte': lte,
      if (in_ != null) 'in': in_,
      if (nin != null) 'nin': nin,
    };
  }
}

class PageInfo {
  const PageInfo({
    this.endCursor,
    required this.hasNextPage,
  });

  final String? endCursor;
  final bool hasNextPage;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'endCursor': 'endCursor',
    'hasNextPage': 'hasNextPage',
  };

  factory PageInfo.fromJson(Map<String, dynamic> json) {
    return PageInfo(
      endCursor: json['endCursor'] == null ? null : tkwfDecodeString(json['endCursor'], 'PageInfo.endCursor'),
      hasNextPage: tkwfDecodeBool(json['hasNextPage'], 'PageInfo.hasNextPage'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (endCursor != null) 'endCursor': endCursor,
      'hasNextPage': hasNextPage,
    };
  }
}

class PaymentLog {
  const PaymentLog({
    required this.id,
    required this.amount,
    required this.paymentTime,
    required this.status,
    this.remark,
    this.tags,
  });

  final int id;
  final String amount;
  final DateTime paymentTime;
  final PaymentLogStatus status;
  final String? remark;
  final List<String>? tags;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'amount': 'amount',
    'paymentTime': 'paymentTime',
    'status': 'status',
    'remark': 'remark',
    'tags': 'tags',
  };

  factory PaymentLog.fromJson(Map<String, dynamic> json) {
    return PaymentLog(
      id: tkwfDecodeInt(json['id'], 'PaymentLog.id'),
      amount: tkwfDecodeDecimal(json['amount'], 'PaymentLog.amount'),
      paymentTime: tkwfDecodeDateTime(json['paymentTime'], 'PaymentLog.paymentTime'),
      status: PaymentLogStatus.fromWire(tkwfDecodeString(json['status'], 'PaymentLog.status')),
      remark: json['remark'] == null ? null : tkwfDecodeString(json['remark'], 'PaymentLog.remark'),
      tags: json['tags'] == null ? null : tkwfDecodeListOf<String>(json['tags'], 'PaymentLog.tags', (item, itemPath) => tkwfDecodeString(item, itemPath)),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'amount': amount,
      'paymentTime': tkwfEncodeDateTime(paymentTime),
      'status': status.toJson(),
      if (remark != null) 'remark': remark,
      if (tags != null) 'tags': tags,
    };
  }
}

class PaymentLogConnection {
  const PaymentLogConnection({
    required this.totalCount,
    required this.nodes,
    required this.pageInfo,
  });

  final int totalCount;
  final List<PaymentLog> nodes;
  final PageInfo pageInfo;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'totalCount': 'totalCount',
    'nodes': 'nodes',
    'pageInfo': 'pageInfo',
  };

  factory PaymentLogConnection.fromJson(Map<String, dynamic> json) {
    return PaymentLogConnection(
      totalCount: tkwfDecodeInt(json['totalCount'], 'PaymentLogConnection.totalCount'),
      nodes: tkwfDecodeListOf<PaymentLog>(json['nodes'], 'PaymentLogConnection.nodes', (item, itemPath) => PaymentLog.fromJson(tkwfDecodeMap(item, itemPath))),
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'PaymentLogConnection.pageInfo')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'totalCount': totalCount,
      'nodes': nodes.map((e) => e.toJson()).toList(),
      'pageInfo': pageInfo.toJson(),
    };
  }
}

class PaymentLogFilterInput {
  const PaymentLogFilterInput({
    this.and,
    this.or,
    this.id,
    this.amount,
    this.paymentTime,
    this.status,
    this.remark,
  });

  final List<PaymentLogFilterInput>? and;
  final List<PaymentLogFilterInput>? or;
  final LongOperationFilterInput? id;
  final DecimalOperationFilterInput? amount;
  final DateTimeOperationFilterInput? paymentTime;
  final PaymentLogStatusOperationFilterInput? status;
  final StringOperationFilterInput? remark;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'amount': 'amount',
    'paymentTime': 'paymentTime',
    'status': 'status',
    'remark': 'remark',
  };

  factory PaymentLogFilterInput.fromJson(Map<String, dynamic> json) {
    return PaymentLogFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<PaymentLogFilterInput>(json['and'], 'PaymentLogFilterInput.and', (item, itemPath) => PaymentLogFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<PaymentLogFilterInput>(json['or'], 'PaymentLogFilterInput.or', (item, itemPath) => PaymentLogFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'PaymentLogFilterInput.id')),
      amount: json['amount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['amount'], 'PaymentLogFilterInput.amount')),
      paymentTime: json['paymentTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['paymentTime'], 'PaymentLogFilterInput.paymentTime')),
      status: json['status'] == null ? null : PaymentLogStatusOperationFilterInput.fromJson(tkwfDecodeMap(json['status'], 'PaymentLogFilterInput.status')),
      remark: json['remark'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['remark'], 'PaymentLogFilterInput.remark')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (amount != null) 'amount': amount!.toJson(),
      if (paymentTime != null) 'paymentTime': paymentTime!.toJson(),
      if (status != null) 'status': status!.toJson(),
      if (remark != null) 'remark': remark!.toJson(),
    };
  }
}

class PaymentLogSortInput {
  const PaymentLogSortInput({
    this.id,
    this.amount,
    this.paymentTime,
  });

  final SortEnumType? id;
  final SortEnumType? amount;
  final SortEnumType? paymentTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'amount': 'amount',
    'paymentTime': 'paymentTime',
  };

  factory PaymentLogSortInput.fromJson(Map<String, dynamic> json) {
    return PaymentLogSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'PaymentLogSortInput.id')),
      amount: json['amount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['amount'], 'PaymentLogSortInput.amount')),
      paymentTime: json['paymentTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['paymentTime'], 'PaymentLogSortInput.paymentTime')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (amount != null) 'amount': amount!.toJson(),
      if (paymentTime != null) 'paymentTime': paymentTime!.toJson(),
    };
  }
}

class PaymentLogStatusOperationFilterInput {
  const PaymentLogStatusOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
  });

  final PaymentLogStatus? eq;
  final PaymentLogStatus? neq;
  final List<PaymentLogStatus>? in_;
  final List<PaymentLogStatus>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
  };

  factory PaymentLogStatusOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return PaymentLogStatusOperationFilterInput(
      eq: json['eq'] == null ? null : PaymentLogStatus.fromWire(tkwfDecodeString(json['eq'], 'PaymentLogStatusOperationFilterInput.eq')),
      neq: json['neq'] == null ? null : PaymentLogStatus.fromWire(tkwfDecodeString(json['neq'], 'PaymentLogStatusOperationFilterInput.neq')),
      in_: json['in'] == null ? null : tkwfDecodeListOf<PaymentLogStatus>(json['in'], 'PaymentLogStatusOperationFilterInput.in', (item, itemPath) => PaymentLogStatus.fromWire(tkwfDecodeString(item, itemPath))),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<PaymentLogStatus>(json['nin'], 'PaymentLogStatusOperationFilterInput.nin', (item, itemPath) => PaymentLogStatus.fromWire(tkwfDecodeString(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (eq != null) 'eq': eq!.toJson(),
      if (neq != null) 'neq': neq!.toJson(),
      if (in_ != null) 'in': in_!.map((e) => e.toJson()).toList(),
      if (nin != null) 'nin': nin!.map((e) => e.toJson()).toList(),
    };
  }
}

class StringOperationFilterInput {
  const StringOperationFilterInput({
    this.eq,
    this.neq,
    this.contains,
    this.startsWith,
    this.endsWith,
    this.in_,
    this.nin,
  });

  final String? eq;
  final String? neq;
  final String? contains;
  final String? startsWith;
  final String? endsWith;
  final List<String>? in_;
  final List<String>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'contains': 'contains',
    'startsWith': 'startsWith',
    'endsWith': 'endsWith',
    'in_': 'in',
    'nin': 'nin',
  };

  factory StringOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return StringOperationFilterInput(
      eq: json['eq'] == null ? null : tkwfDecodeString(json['eq'], 'StringOperationFilterInput.eq'),
      neq: json['neq'] == null ? null : tkwfDecodeString(json['neq'], 'StringOperationFilterInput.neq'),
      contains: json['contains'] == null ? null : tkwfDecodeString(json['contains'], 'StringOperationFilterInput.contains'),
      startsWith: json['startsWith'] == null ? null : tkwfDecodeString(json['startsWith'], 'StringOperationFilterInput.startsWith'),
      endsWith: json['endsWith'] == null ? null : tkwfDecodeString(json['endsWith'], 'StringOperationFilterInput.endsWith'),
      in_: json['in'] == null ? null : tkwfDecodeListOf<String>(json['in'], 'StringOperationFilterInput.in', (item, itemPath) => tkwfDecodeString(item, itemPath)),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<String>(json['nin'], 'StringOperationFilterInput.nin', (item, itemPath) => tkwfDecodeString(item, itemPath)),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (eq != null) 'eq': eq,
      if (neq != null) 'neq': neq,
      if (contains != null) 'contains': contains,
      if (startsWith != null) 'startsWith': startsWith,
      if (endsWith != null) 'endsWith': endsWith,
      if (in_ != null) 'in': in_,
      if (nin != null) 'nin': nin,
    };
  }
}
