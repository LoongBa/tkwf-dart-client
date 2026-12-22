// GENERATED — DO NOT EDIT. schemaHash=sha256:074663c3e645cf630c6eaf53eb459d8ce3571087a5ad5810e58b2558335a986b contractHash=sha256:bbb0659b027324cf57d29f7884fdf7222ccd0d8b697136973adad266659f16a8 generator=tkwf_dart_codegen v0.1.0

import 'package:tkwf_dart_client/tkwf_dart_client.dart';
import 'enums.g.dart';

class ActivityDefinitionDto {
  const ActivityDefinitionDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.merchantUId,
    required this.title,
    this.description,
    required this.category,
    required this.type_,
    required this.status,
    this.limitType,
    this.limitValue,
    this.gridPosition,
    this.qrCodeDuration,
    this.verificationType,
    this.startTime,
    this.endTime,
    required this.createTime,
    required this.updateTime,
    required this.isEnabled,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String merchantUId;
  final String title;
  final String? description;
  final ActivityCategoryEnum category;
  final ActivityTypeEnum type_;
  final ActivityStatusEnum status;
  final LimitTypeEnum? limitType;
  final int? limitValue;
  final int? gridPosition;
  final int? qrCodeDuration;
  final VerificationTypeEnum? verificationType;
  final DateTime? startTime;
  final DateTime? endTime;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isEnabled;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'title': 'title',
    'description': 'description',
    'category': 'category',
    'type_': 'type',
    'status': 'status',
    'limitType': 'limitType',
    'limitValue': 'limitValue',
    'gridPosition': 'gridPosition',
    'qrCodeDuration': 'qrCodeDuration',
    'verificationType': 'verificationType',
    'startTime': 'startTime',
    'endTime': 'endTime',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isEnabled': 'isEnabled',
    'isDeleted': 'isDeleted',
  };

  factory ActivityDefinitionDto.fromJson(Map<String, dynamic> json) {
    return ActivityDefinitionDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ActivityDefinitionDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'ActivityDefinitionDto.id'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'ActivityDefinitionDto.merchantUId'),
      title: tkwfDecodeString(json['title'], 'ActivityDefinitionDto.title'),
      description: json['description'] == null ? null : tkwfDecodeString(json['description'], 'ActivityDefinitionDto.description'),
      category: ActivityCategoryEnum.fromWire(tkwfDecodeString(json['category'], 'ActivityDefinitionDto.category')),
      type_: ActivityTypeEnum.fromWire(tkwfDecodeString(json['type'], 'ActivityDefinitionDto.type')),
      status: ActivityStatusEnum.fromWire(tkwfDecodeString(json['status'], 'ActivityDefinitionDto.status')),
      limitType: json['limitType'] == null ? null : LimitTypeEnum.fromWire(tkwfDecodeString(json['limitType'], 'ActivityDefinitionDto.limitType')),
      limitValue: json['limitValue'] == null ? null : tkwfDecodeInt(json['limitValue'], 'ActivityDefinitionDto.limitValue'),
      gridPosition: json['gridPosition'] == null ? null : tkwfDecodeInt(json['gridPosition'], 'ActivityDefinitionDto.gridPosition'),
      qrCodeDuration: json['qrCodeDuration'] == null ? null : tkwfDecodeInt(json['qrCodeDuration'], 'ActivityDefinitionDto.qrCodeDuration'),
      verificationType: json['verificationType'] == null ? null : VerificationTypeEnum.fromWire(tkwfDecodeString(json['verificationType'], 'ActivityDefinitionDto.verificationType')),
      startTime: json['startTime'] == null ? null : tkwfDecodeDateTime(json['startTime'], 'ActivityDefinitionDto.startTime'),
      endTime: json['endTime'] == null ? null : tkwfDecodeDateTime(json['endTime'], 'ActivityDefinitionDto.endTime'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'ActivityDefinitionDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'ActivityDefinitionDto.updateTime'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'ActivityDefinitionDto.isEnabled'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'ActivityDefinitionDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'merchantUId': merchantUId,
      'title': title,
      if (description != null) 'description': description,
      'category': category.toJson(),
      'type': type_.toJson(),
      'status': status.toJson(),
      if (limitType != null) 'limitType': limitType!.toJson(),
      if (limitValue != null) 'limitValue': limitValue,
      if (gridPosition != null) 'gridPosition': gridPosition,
      if (qrCodeDuration != null) 'qrCodeDuration': qrCodeDuration,
      if (verificationType != null) 'verificationType': verificationType!.toJson(),
      if (startTime != null) 'startTime': tkwfEncodeDateTime(startTime!),
      if (endTime != null) 'endTime': tkwfEncodeDateTime(endTime!),
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isEnabled': isEnabled,
      'isDeleted': isDeleted,
    };
  }
}

class ActivityListResponseDto {
  const ActivityListResponseDto({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.total,
  });

  final List<ActivityDefinitionDto> items;
  final int page;
  final int pageSize;
  final int total;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'page': 'page',
    'pageSize': 'pageSize',
    'total': 'total',
  };

  factory ActivityListResponseDto.fromJson(Map<String, dynamic> json) {
    return ActivityListResponseDto(
      items: tkwfDecodeListOf<ActivityDefinitionDto>(json['items'], 'ActivityListResponseDto.items', (item, itemPath) => ActivityDefinitionDto.fromJson(tkwfDecodeMap(item, itemPath))),
      page: tkwfDecodeInt(json['page'], 'ActivityListResponseDto.page'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'ActivityListResponseDto.pageSize'),
      total: tkwfDecodeInt(json['total'], 'ActivityListResponseDto.total'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'page': page,
      'pageSize': pageSize,
      'total': total,
    };
  }
}

class ActivityOverviewItemDto {
  const ActivityOverviewItemDto({
    required this.activityType,
    required this.title,
    required this.participantCount,
    this.daysRemaining,
    this.startTime,
    this.endTime,
  });

  final int activityType;
  final String title;
  final int participantCount;
  final int? daysRemaining;
  final DateTime? startTime;
  final DateTime? endTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'activityType': 'activityType',
    'title': 'title',
    'participantCount': 'participantCount',
    'daysRemaining': 'daysRemaining',
    'startTime': 'startTime',
    'endTime': 'endTime',
  };

  factory ActivityOverviewItemDto.fromJson(Map<String, dynamic> json) {
    return ActivityOverviewItemDto(
      activityType: tkwfDecodeInt(json['activityType'], 'ActivityOverviewItemDto.activityType'),
      title: tkwfDecodeString(json['title'], 'ActivityOverviewItemDto.title'),
      participantCount: tkwfDecodeInt(json['participantCount'], 'ActivityOverviewItemDto.participantCount'),
      daysRemaining: json['daysRemaining'] == null ? null : tkwfDecodeInt(json['daysRemaining'], 'ActivityOverviewItemDto.daysRemaining'),
      startTime: json['startTime'] == null ? null : tkwfDecodeDateTime(json['startTime'], 'ActivityOverviewItemDto.startTime'),
      endTime: json['endTime'] == null ? null : tkwfDecodeDateTime(json['endTime'], 'ActivityOverviewItemDto.endTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'activityType': activityType,
      'title': title,
      'participantCount': participantCount,
      if (daysRemaining != null) 'daysRemaining': daysRemaining,
      if (startTime != null) 'startTime': tkwfEncodeDateTime(startTime!),
      if (endTime != null) 'endTime': tkwfEncodeDateTime(endTime!),
    };
  }
}

class ActivityParticipationCount {
  const ActivityParticipationCount({
    required this.isFromPersistentSource,
    required this.id,
    required this.merchantUId,
    required this.activityId,
    required this.participationDate,
    required this.participantCount,
  });

  final bool isFromPersistentSource;
  final int id;
  final String merchantUId;
  final int activityId;
  final String participationDate;
  final int participantCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'activityId': 'activityId',
    'participationDate': 'participationDate',
    'participantCount': 'participantCount',
  };

  factory ActivityParticipationCount.fromJson(Map<String, dynamic> json) {
    return ActivityParticipationCount(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ActivityParticipationCount.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'ActivityParticipationCount.id'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'ActivityParticipationCount.merchantUId'),
      activityId: tkwfDecodeInt(json['activityId'], 'ActivityParticipationCount.activityId'),
      participationDate: tkwfDecodeString(json['participationDate'], 'ActivityParticipationCount.participationDate'),
      participantCount: tkwfDecodeInt(json['participantCount'], 'ActivityParticipationCount.participantCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'merchantUId': merchantUId,
      'activityId': activityId,
      'participationDate': participationDate,
      'participantCount': participantCount,
    };
  }
}

class ActivityParticipationCountAggregate {
  const ActivityParticipationCountAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final ActivityParticipationCountSumFields? sum;
  final ActivityParticipationCountAvgFields? avg;
  final ActivityParticipationCountMinFields? min;
  final ActivityParticipationCountMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory ActivityParticipationCountAggregate.fromJson(Map<String, dynamic> json) {
    return ActivityParticipationCountAggregate(
      count: tkwfDecodeInt(json['count'], 'ActivityParticipationCountAggregate.count'),
      sum: json['sum'] == null ? null : ActivityParticipationCountSumFields.fromJson(tkwfDecodeMap(json['sum'], 'ActivityParticipationCountAggregate.sum')),
      avg: json['avg'] == null ? null : ActivityParticipationCountAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'ActivityParticipationCountAggregate.avg')),
      min: json['min'] == null ? null : ActivityParticipationCountMinFields.fromJson(tkwfDecodeMap(json['min'], 'ActivityParticipationCountAggregate.min')),
      max: json['max'] == null ? null : ActivityParticipationCountMaxFields.fromJson(tkwfDecodeMap(json['max'], 'ActivityParticipationCountAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class ActivityParticipationCountAvgFields {
  const ActivityParticipationCountAvgFields({
    this.id,
    this.activityId,
    this.participantCount,
  });

  final String? id;
  final String? activityId;
  final String? participantCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'activityId': 'activityId',
    'participantCount': 'participantCount',
  };

  factory ActivityParticipationCountAvgFields.fromJson(Map<String, dynamic> json) {
    return ActivityParticipationCountAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'ActivityParticipationCountAvgFields.id'),
      activityId: json['activityId'] == null ? null : tkwfDecodeDecimal(json['activityId'], 'ActivityParticipationCountAvgFields.activityId'),
      participantCount: json['participantCount'] == null ? null : tkwfDecodeDecimal(json['participantCount'], 'ActivityParticipationCountAvgFields.participantCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (activityId != null) 'activityId': activityId,
      if (participantCount != null) 'participantCount': participantCount,
    };
  }
}

class ActivityParticipationCountConnection {
  const ActivityParticipationCountConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<ActivityParticipationCountEdge>? edges;
  final List<ActivityParticipationCount?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory ActivityParticipationCountConnection.fromJson(Map<String, dynamic> json) {
    return ActivityParticipationCountConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'ActivityParticipationCountConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<ActivityParticipationCountEdge>(json['edges'], 'ActivityParticipationCountConnection.edges', (item, itemPath) => ActivityParticipationCountEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<ActivityParticipationCount?>(json['nodes'], 'ActivityParticipationCountConnection.nodes', (item, itemPath) => item == null ? null : ActivityParticipationCount.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'ActivityParticipationCountConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class ActivityParticipationCountDto {
  const ActivityParticipationCountDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.merchantUId,
    required this.activityId,
    required this.participationDate,
    required this.participantCount,
  });

  final bool isFromPersistentSource;
  final int id;
  final String merchantUId;
  final int activityId;
  final String participationDate;
  final int participantCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'activityId': 'activityId',
    'participationDate': 'participationDate',
    'participantCount': 'participantCount',
  };

  factory ActivityParticipationCountDto.fromJson(Map<String, dynamic> json) {
    return ActivityParticipationCountDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ActivityParticipationCountDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'ActivityParticipationCountDto.id'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'ActivityParticipationCountDto.merchantUId'),
      activityId: tkwfDecodeInt(json['activityId'], 'ActivityParticipationCountDto.activityId'),
      participationDate: tkwfDecodeString(json['participationDate'], 'ActivityParticipationCountDto.participationDate'),
      participantCount: tkwfDecodeInt(json['participantCount'], 'ActivityParticipationCountDto.participantCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'merchantUId': merchantUId,
      'activityId': activityId,
      'participationDate': participationDate,
      'participantCount': participantCount,
    };
  }
}

class ActivityParticipationCountEdge {
  const ActivityParticipationCountEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final ActivityParticipationCount? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory ActivityParticipationCountEdge.fromJson(Map<String, dynamic> json) {
    return ActivityParticipationCountEdge(
      cursor: tkwfDecodeString(json['cursor'], 'ActivityParticipationCountEdge.cursor'),
      node: json['node'] == null ? null : ActivityParticipationCount.fromJson(tkwfDecodeMap(json['node'], 'ActivityParticipationCountEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class ActivityParticipationCountFilterInput {
  const ActivityParticipationCountFilterInput({
    this.and,
    this.or,
    this.isFromPersistentSource,
    this.id,
    this.merchantUId,
    this.activityId,
    this.participationDate,
    this.participantCount,
  });

  final List<ActivityParticipationCountFilterInput>? and;
  final List<ActivityParticipationCountFilterInput>? or;
  final BooleanOperationFilterInput? isFromPersistentSource;
  final LongOperationFilterInput? id;
  final StringOperationFilterInput? merchantUId;
  final LongOperationFilterInput? activityId;
  final LocalDateOperationFilterInput? participationDate;
  final LongOperationFilterInput? participantCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'activityId': 'activityId',
    'participationDate': 'participationDate',
    'participantCount': 'participantCount',
  };

  factory ActivityParticipationCountFilterInput.fromJson(Map<String, dynamic> json) {
    return ActivityParticipationCountFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<ActivityParticipationCountFilterInput>(json['and'], 'ActivityParticipationCountFilterInput.and', (item, itemPath) => ActivityParticipationCountFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<ActivityParticipationCountFilterInput>(json['or'], 'ActivityParticipationCountFilterInput.or', (item, itemPath) => ActivityParticipationCountFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'ActivityParticipationCountFilterInput.isFromPersistentSource')),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'ActivityParticipationCountFilterInput.id')),
      merchantUId: json['merchantUId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['merchantUId'], 'ActivityParticipationCountFilterInput.merchantUId')),
      activityId: json['activityId'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['activityId'], 'ActivityParticipationCountFilterInput.activityId')),
      participationDate: json['participationDate'] == null ? null : LocalDateOperationFilterInput.fromJson(tkwfDecodeMap(json['participationDate'], 'ActivityParticipationCountFilterInput.participationDate')),
      participantCount: json['participantCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['participantCount'], 'ActivityParticipationCountFilterInput.participantCount')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
      if (id != null) 'id': id!.toJson(),
      if (merchantUId != null) 'merchantUId': merchantUId!.toJson(),
      if (activityId != null) 'activityId': activityId!.toJson(),
      if (participationDate != null) 'participationDate': participationDate!.toJson(),
      if (participantCount != null) 'participantCount': participantCount!.toJson(),
    };
  }
}

class ActivityParticipationCountMaxFields {
  const ActivityParticipationCountMaxFields({
    this.id,
    this.activityId,
    this.participantCount,
  });

  final String? id;
  final String? activityId;
  final String? participantCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'activityId': 'activityId',
    'participantCount': 'participantCount',
  };

  factory ActivityParticipationCountMaxFields.fromJson(Map<String, dynamic> json) {
    return ActivityParticipationCountMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'ActivityParticipationCountMaxFields.id'),
      activityId: json['activityId'] == null ? null : tkwfDecodeDecimal(json['activityId'], 'ActivityParticipationCountMaxFields.activityId'),
      participantCount: json['participantCount'] == null ? null : tkwfDecodeDecimal(json['participantCount'], 'ActivityParticipationCountMaxFields.participantCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (activityId != null) 'activityId': activityId,
      if (participantCount != null) 'participantCount': participantCount,
    };
  }
}

class ActivityParticipationCountMinFields {
  const ActivityParticipationCountMinFields({
    this.id,
    this.activityId,
    this.participantCount,
  });

  final String? id;
  final String? activityId;
  final String? participantCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'activityId': 'activityId',
    'participantCount': 'participantCount',
  };

  factory ActivityParticipationCountMinFields.fromJson(Map<String, dynamic> json) {
    return ActivityParticipationCountMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'ActivityParticipationCountMinFields.id'),
      activityId: json['activityId'] == null ? null : tkwfDecodeDecimal(json['activityId'], 'ActivityParticipationCountMinFields.activityId'),
      participantCount: json['participantCount'] == null ? null : tkwfDecodeDecimal(json['participantCount'], 'ActivityParticipationCountMinFields.participantCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (activityId != null) 'activityId': activityId,
      if (participantCount != null) 'participantCount': participantCount,
    };
  }
}

class ActivityParticipationCountSortInput {
  const ActivityParticipationCountSortInput({
    this.isFromPersistentSource,
    this.id,
    this.merchantUId,
    this.activityId,
    this.participationDate,
    this.participantCount,
  });

  final SortEnumType? isFromPersistentSource;
  final SortEnumType? id;
  final SortEnumType? merchantUId;
  final SortEnumType? activityId;
  final SortEnumType? participationDate;
  final SortEnumType? participantCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'activityId': 'activityId',
    'participationDate': 'participationDate',
    'participantCount': 'participantCount',
  };

  factory ActivityParticipationCountSortInput.fromJson(Map<String, dynamic> json) {
    return ActivityParticipationCountSortInput(
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'ActivityParticipationCountSortInput.isFromPersistentSource')),
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'ActivityParticipationCountSortInput.id')),
      merchantUId: json['merchantUId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['merchantUId'], 'ActivityParticipationCountSortInput.merchantUId')),
      activityId: json['activityId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['activityId'], 'ActivityParticipationCountSortInput.activityId')),
      participationDate: json['participationDate'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['participationDate'], 'ActivityParticipationCountSortInput.participationDate')),
      participantCount: json['participantCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['participantCount'], 'ActivityParticipationCountSortInput.participantCount')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
      if (id != null) 'id': id!.toJson(),
      if (merchantUId != null) 'merchantUId': merchantUId!.toJson(),
      if (activityId != null) 'activityId': activityId!.toJson(),
      if (participationDate != null) 'participationDate': participationDate!.toJson(),
      if (participantCount != null) 'participantCount': participantCount!.toJson(),
    };
  }
}

class ActivityParticipationCountSumFields {
  const ActivityParticipationCountSumFields({
    this.id,
    this.activityId,
    this.participantCount,
  });

  final String? id;
  final String? activityId;
  final String? participantCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'activityId': 'activityId',
    'participantCount': 'participantCount',
  };

  factory ActivityParticipationCountSumFields.fromJson(Map<String, dynamic> json) {
    return ActivityParticipationCountSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'ActivityParticipationCountSumFields.id'),
      activityId: json['activityId'] == null ? null : tkwfDecodeDecimal(json['activityId'], 'ActivityParticipationCountSumFields.activityId'),
      participantCount: json['participantCount'] == null ? null : tkwfDecodeDecimal(json['participantCount'], 'ActivityParticipationCountSumFields.participantCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (activityId != null) 'activityId': activityId,
      if (participantCount != null) 'participantCount': participantCount,
    };
  }
}

class ActivityPrizeDto {
  const ActivityPrizeDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.merchantUId,
    required this.activityId,
    required this.prizeType,
    required this.prizeName,
    required this.prizeValue,
    this.totalQuantity,
    this.remainingQuantity,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String merchantUId;
  final int activityId;
  final PrizeTypeEnum prizeType;
  final String prizeName;
  final String prizeValue;
  final int? totalQuantity;
  final int? remainingQuantity;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'activityId': 'activityId',
    'prizeType': 'prizeType',
    'prizeName': 'prizeName',
    'prizeValue': 'prizeValue',
    'totalQuantity': 'totalQuantity',
    'remainingQuantity': 'remainingQuantity',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory ActivityPrizeDto.fromJson(Map<String, dynamic> json) {
    return ActivityPrizeDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ActivityPrizeDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'ActivityPrizeDto.id'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'ActivityPrizeDto.merchantUId'),
      activityId: tkwfDecodeInt(json['activityId'], 'ActivityPrizeDto.activityId'),
      prizeType: PrizeTypeEnum.fromWire(tkwfDecodeString(json['prizeType'], 'ActivityPrizeDto.prizeType')),
      prizeName: tkwfDecodeString(json['prizeName'], 'ActivityPrizeDto.prizeName'),
      prizeValue: tkwfDecodeDecimal(json['prizeValue'], 'ActivityPrizeDto.prizeValue'),
      totalQuantity: json['totalQuantity'] == null ? null : tkwfDecodeInt(json['totalQuantity'], 'ActivityPrizeDto.totalQuantity'),
      remainingQuantity: json['remainingQuantity'] == null ? null : tkwfDecodeInt(json['remainingQuantity'], 'ActivityPrizeDto.remainingQuantity'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'ActivityPrizeDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'ActivityPrizeDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'ActivityPrizeDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'merchantUId': merchantUId,
      'activityId': activityId,
      'prizeType': prizeType.toJson(),
      'prizeName': prizeName,
      'prizeValue': prizeValue,
      if (totalQuantity != null) 'totalQuantity': totalQuantity,
      if (remainingQuantity != null) 'remainingQuantity': remainingQuantity,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class AnalysisMetricDto {
  const AnalysisMetricDto({
    required this.value,
    required this.dayChangePct,
    required this.weekChangePct,
    required this.monthAvg,
  });

  final String value;
  final double dayChangePct;
  final double weekChangePct;
  final String monthAvg;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'value': 'value',
    'dayChangePct': 'dayChangePct',
    'weekChangePct': 'weekChangePct',
    'monthAvg': 'monthAvg',
  };

  factory AnalysisMetricDto.fromJson(Map<String, dynamic> json) {
    return AnalysisMetricDto(
      value: tkwfDecodeDecimal(json['value'], 'AnalysisMetricDto.value'),
      dayChangePct: tkwfDecodeDouble(json['dayChangePct'], 'AnalysisMetricDto.dayChangePct'),
      weekChangePct: tkwfDecodeDouble(json['weekChangePct'], 'AnalysisMetricDto.weekChangePct'),
      monthAvg: tkwfDecodeDecimal(json['monthAvg'], 'AnalysisMetricDto.monthAvg'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'value': value,
      'dayChangePct': dayChangePct,
      'weekChangePct': weekChangePct,
      'monthAvg': monthAvg,
    };
  }
}

class AnalysisSummaryDto {
  const AnalysisSummaryDto({
    required this.orderCount,
    required this.salesAmount,
    required this.avgOrderValue,
    required this.newMemberCount,
    required this.browseCount,
  });

  final AnalysisMetricDto orderCount;
  final AnalysisMetricDto salesAmount;
  final AnalysisMetricDto avgOrderValue;
  final AnalysisMetricDto newMemberCount;
  final AnalysisMetricDto browseCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'orderCount': 'orderCount',
    'salesAmount': 'salesAmount',
    'avgOrderValue': 'avgOrderValue',
    'newMemberCount': 'newMemberCount',
    'browseCount': 'browseCount',
  };

  factory AnalysisSummaryDto.fromJson(Map<String, dynamic> json) {
    return AnalysisSummaryDto(
      orderCount: AnalysisMetricDto.fromJson(tkwfDecodeMap(json['orderCount'], 'AnalysisSummaryDto.orderCount')),
      salesAmount: AnalysisMetricDto.fromJson(tkwfDecodeMap(json['salesAmount'], 'AnalysisSummaryDto.salesAmount')),
      avgOrderValue: AnalysisMetricDto.fromJson(tkwfDecodeMap(json['avgOrderValue'], 'AnalysisSummaryDto.avgOrderValue')),
      newMemberCount: AnalysisMetricDto.fromJson(tkwfDecodeMap(json['newMemberCount'], 'AnalysisSummaryDto.newMemberCount')),
      browseCount: AnalysisMetricDto.fromJson(tkwfDecodeMap(json['browseCount'], 'AnalysisSummaryDto.browseCount')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'orderCount': orderCount.toJson(),
      'salesAmount': salesAmount.toJson(),
      'avgOrderValue': avgOrderValue.toJson(),
      'newMemberCount': newMemberCount.toJson(),
      'browseCount': browseCount.toJson(),
    };
  }
}

class ArticleReplyOpsConfigEntityDto {
  const ArticleReplyOpsConfigEntityDto({
    required this.isFromPersistentSource,
    required this.id,
    this.urlTemplate,
    required this.version,
    required this.updatedAt,
    this.updatedBy,
  });

  final bool isFromPersistentSource;
  final int id;
  final String? urlTemplate;
  final int version;
  final DateTime updatedAt;
  final String? updatedBy;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'urlTemplate': 'urlTemplate',
    'version': 'version',
    'updatedAt': 'updatedAt',
    'updatedBy': 'updatedBy',
  };

  factory ArticleReplyOpsConfigEntityDto.fromJson(Map<String, dynamic> json) {
    return ArticleReplyOpsConfigEntityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ArticleReplyOpsConfigEntityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'ArticleReplyOpsConfigEntityDto.id'),
      urlTemplate: json['urlTemplate'] == null ? null : tkwfDecodeString(json['urlTemplate'], 'ArticleReplyOpsConfigEntityDto.urlTemplate'),
      version: tkwfDecodeInt(json['version'], 'ArticleReplyOpsConfigEntityDto.version'),
      updatedAt: tkwfDecodeDateTime(json['updatedAt'], 'ArticleReplyOpsConfigEntityDto.updatedAt'),
      updatedBy: json['updatedBy'] == null ? null : tkwfDecodeString(json['updatedBy'], 'ArticleReplyOpsConfigEntityDto.updatedBy'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      if (urlTemplate != null) 'urlTemplate': urlTemplate,
      'version': version,
      'updatedAt': tkwfEncodeDateTime(updatedAt),
      if (updatedBy != null) 'updatedBy': updatedBy,
    };
  }
}

class AuditLogDetailDto {
  const AuditLogDetailDto({
    required this.id,
    this.userName,
    this.userId,
    required this.serviceName,
    required this.methodName,
    this.argumentsJson,
    required this.executionTime,
    required this.durationMs,
    required this.success,
    this.exception,
    this.correlationId,
    required this.createTime,
  });

  final int id;
  final String? userName;
  final String? userId;
  final String serviceName;
  final String methodName;
  final String? argumentsJson;
  final DateTime executionTime;
  final int durationMs;
  final bool success;
  final String? exception;
  final String? correlationId;
  final DateTime createTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'userName': 'userName',
    'userId': 'userId',
    'serviceName': 'serviceName',
    'methodName': 'methodName',
    'argumentsJson': 'argumentsJson',
    'executionTime': 'executionTime',
    'durationMs': 'durationMs',
    'success': 'success',
    'exception': 'exception',
    'correlationId': 'correlationId',
    'createTime': 'createTime',
  };

  factory AuditLogDetailDto.fromJson(Map<String, dynamic> json) {
    return AuditLogDetailDto(
      id: tkwfDecodeInt(json['id'], 'AuditLogDetailDto.id'),
      userName: json['userName'] == null ? null : tkwfDecodeString(json['userName'], 'AuditLogDetailDto.userName'),
      userId: json['userId'] == null ? null : tkwfDecodeString(json['userId'], 'AuditLogDetailDto.userId'),
      serviceName: tkwfDecodeString(json['serviceName'], 'AuditLogDetailDto.serviceName'),
      methodName: tkwfDecodeString(json['methodName'], 'AuditLogDetailDto.methodName'),
      argumentsJson: json['argumentsJson'] == null ? null : tkwfDecodeString(json['argumentsJson'], 'AuditLogDetailDto.argumentsJson'),
      executionTime: tkwfDecodeDateTime(json['executionTime'], 'AuditLogDetailDto.executionTime'),
      durationMs: tkwfDecodeInt(json['durationMs'], 'AuditLogDetailDto.durationMs'),
      success: tkwfDecodeBool(json['success'], 'AuditLogDetailDto.success'),
      exception: json['exception'] == null ? null : tkwfDecodeString(json['exception'], 'AuditLogDetailDto.exception'),
      correlationId: json['correlationId'] == null ? null : tkwfDecodeString(json['correlationId'], 'AuditLogDetailDto.correlationId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'AuditLogDetailDto.createTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      if (userName != null) 'userName': userName,
      if (userId != null) 'userId': userId,
      'serviceName': serviceName,
      'methodName': methodName,
      if (argumentsJson != null) 'argumentsJson': argumentsJson,
      'executionTime': tkwfEncodeDateTime(executionTime),
      'durationMs': durationMs,
      'success': success,
      if (exception != null) 'exception': exception,
      if (correlationId != null) 'correlationId': correlationId,
      'createTime': tkwfEncodeDateTime(createTime),
    };
  }
}

class AuditLogDimensionCount {
  const AuditLogDimensionCount({
    required this.dimension,
    required this.count,
  });

  final String dimension;
  final int count;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'dimension': 'dimension',
    'count': 'count',
  };

  factory AuditLogDimensionCount.fromJson(Map<String, dynamic> json) {
    return AuditLogDimensionCount(
      dimension: tkwfDecodeString(json['dimension'], 'AuditLogDimensionCount.dimension'),
      count: tkwfDecodeInt(json['count'], 'AuditLogDimensionCount.count'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'dimension': dimension,
      'count': count,
    };
  }
}

class AuditLogListItemDto {
  const AuditLogListItemDto({
    required this.id,
    this.userName,
    this.userId,
    required this.serviceName,
    required this.methodName,
    required this.executionTime,
    required this.durationMs,
    required this.success,
    this.exception,
    this.correlationId,
    required this.createTime,
  });

  final int id;
  final String? userName;
  final String? userId;
  final String serviceName;
  final String methodName;
  final DateTime executionTime;
  final int durationMs;
  final bool success;
  final String? exception;
  final String? correlationId;
  final DateTime createTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'userName': 'userName',
    'userId': 'userId',
    'serviceName': 'serviceName',
    'methodName': 'methodName',
    'executionTime': 'executionTime',
    'durationMs': 'durationMs',
    'success': 'success',
    'exception': 'exception',
    'correlationId': 'correlationId',
    'createTime': 'createTime',
  };

  factory AuditLogListItemDto.fromJson(Map<String, dynamic> json) {
    return AuditLogListItemDto(
      id: tkwfDecodeInt(json['id'], 'AuditLogListItemDto.id'),
      userName: json['userName'] == null ? null : tkwfDecodeString(json['userName'], 'AuditLogListItemDto.userName'),
      userId: json['userId'] == null ? null : tkwfDecodeString(json['userId'], 'AuditLogListItemDto.userId'),
      serviceName: tkwfDecodeString(json['serviceName'], 'AuditLogListItemDto.serviceName'),
      methodName: tkwfDecodeString(json['methodName'], 'AuditLogListItemDto.methodName'),
      executionTime: tkwfDecodeDateTime(json['executionTime'], 'AuditLogListItemDto.executionTime'),
      durationMs: tkwfDecodeInt(json['durationMs'], 'AuditLogListItemDto.durationMs'),
      success: tkwfDecodeBool(json['success'], 'AuditLogListItemDto.success'),
      exception: json['exception'] == null ? null : tkwfDecodeString(json['exception'], 'AuditLogListItemDto.exception'),
      correlationId: json['correlationId'] == null ? null : tkwfDecodeString(json['correlationId'], 'AuditLogListItemDto.correlationId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'AuditLogListItemDto.createTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      if (userName != null) 'userName': userName,
      if (userId != null) 'userId': userId,
      'serviceName': serviceName,
      'methodName': methodName,
      'executionTime': tkwfEncodeDateTime(executionTime),
      'durationMs': durationMs,
      'success': success,
      if (exception != null) 'exception': exception,
      if (correlationId != null) 'correlationId': correlationId,
      'createTime': tkwfEncodeDateTime(createTime),
    };
  }
}

class AuditLogPagedResult {
  const AuditLogPagedResult({
    required this.total,
    required this.items,
  });

  final int total;
  final List<AuditLogListItemDto> items;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'total': 'total',
    'items': 'items',
  };

  factory AuditLogPagedResult.fromJson(Map<String, dynamic> json) {
    return AuditLogPagedResult(
      total: tkwfDecodeInt(json['total'], 'AuditLogPagedResult.total'),
      items: tkwfDecodeListOf<AuditLogListItemDto>(json['items'], 'AuditLogPagedResult.items', (item, itemPath) => AuditLogListItemDto.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'total': total,
      'items': items.map((e) => e.toJson()).toList(),
    };
  }
}

class AuditLogQueryInput {
  const AuditLogQueryInput({
    this.startTime,
    this.endTime,
    this.userName,
    this.userId,
    this.serviceName,
    this.methodName,
    this.success,
    this.correlationId,
    this.minDurationMs,
    this.maxDurationMs,
    required this.skip,
    required this.take,
  });

  final DateTime? startTime;
  final DateTime? endTime;
  final String? userName;
  final String? userId;
  final String? serviceName;
  final String? methodName;
  final bool? success;
  final String? correlationId;
  final int? minDurationMs;
  final int? maxDurationMs;
  final int skip;
  final int take;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'startTime': 'startTime',
    'endTime': 'endTime',
    'userName': 'userName',
    'userId': 'userId',
    'serviceName': 'serviceName',
    'methodName': 'methodName',
    'success': 'success',
    'correlationId': 'correlationId',
    'minDurationMs': 'minDurationMs',
    'maxDurationMs': 'maxDurationMs',
    'skip': 'skip',
    'take': 'take',
  };

  factory AuditLogQueryInput.fromJson(Map<String, dynamic> json) {
    return AuditLogQueryInput(
      startTime: json['startTime'] == null ? null : tkwfDecodeDateTime(json['startTime'], 'AuditLogQueryInput.startTime'),
      endTime: json['endTime'] == null ? null : tkwfDecodeDateTime(json['endTime'], 'AuditLogQueryInput.endTime'),
      userName: json['userName'] == null ? null : tkwfDecodeString(json['userName'], 'AuditLogQueryInput.userName'),
      userId: json['userId'] == null ? null : tkwfDecodeString(json['userId'], 'AuditLogQueryInput.userId'),
      serviceName: json['serviceName'] == null ? null : tkwfDecodeString(json['serviceName'], 'AuditLogQueryInput.serviceName'),
      methodName: json['methodName'] == null ? null : tkwfDecodeString(json['methodName'], 'AuditLogQueryInput.methodName'),
      success: json['success'] == null ? null : tkwfDecodeBool(json['success'], 'AuditLogQueryInput.success'),
      correlationId: json['correlationId'] == null ? null : tkwfDecodeString(json['correlationId'], 'AuditLogQueryInput.correlationId'),
      minDurationMs: json['minDurationMs'] == null ? null : tkwfDecodeInt(json['minDurationMs'], 'AuditLogQueryInput.minDurationMs'),
      maxDurationMs: json['maxDurationMs'] == null ? null : tkwfDecodeInt(json['maxDurationMs'], 'AuditLogQueryInput.maxDurationMs'),
      skip: tkwfDecodeInt(json['skip'], 'AuditLogQueryInput.skip'),
      take: tkwfDecodeInt(json['take'], 'AuditLogQueryInput.take'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (startTime != null) 'startTime': tkwfEncodeDateTime(startTime!),
      if (endTime != null) 'endTime': tkwfEncodeDateTime(endTime!),
      if (userName != null) 'userName': userName,
      if (userId != null) 'userId': userId,
      if (serviceName != null) 'serviceName': serviceName,
      if (methodName != null) 'methodName': methodName,
      if (success != null) 'success': success,
      if (correlationId != null) 'correlationId': correlationId,
      if (minDurationMs != null) 'minDurationMs': minDurationMs,
      if (maxDurationMs != null) 'maxDurationMs': maxDurationMs,
      'skip': skip,
      'take': take,
    };
  }
}

class AuditLogStats {
  const AuditLogStats({
    required this.total,
    required this.succeeded,
    required this.failed,
    required this.avgDurationMs,
    required this.maxDurationMs,
  });

  final int total;
  final int succeeded;
  final int failed;
  final double avgDurationMs;
  final int maxDurationMs;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'total': 'total',
    'succeeded': 'succeeded',
    'failed': 'failed',
    'avgDurationMs': 'avgDurationMs',
    'maxDurationMs': 'maxDurationMs',
  };

  factory AuditLogStats.fromJson(Map<String, dynamic> json) {
    return AuditLogStats(
      total: tkwfDecodeInt(json['total'], 'AuditLogStats.total'),
      succeeded: tkwfDecodeInt(json['succeeded'], 'AuditLogStats.succeeded'),
      failed: tkwfDecodeInt(json['failed'], 'AuditLogStats.failed'),
      avgDurationMs: tkwfDecodeDouble(json['avgDurationMs'], 'AuditLogStats.avgDurationMs'),
      maxDurationMs: tkwfDecodeInt(json['maxDurationMs'], 'AuditLogStats.maxDurationMs'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'total': total,
      'succeeded': succeeded,
      'failed': failed,
      'avgDurationMs': avgDurationMs,
      'maxDurationMs': maxDurationMs,
    };
  }
}

class BalanceActivityDto {
  const BalanceActivityDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.merchantUId,
    required this.activityName,
    required this.rechargeAmount,
    required this.bonusAmount,
    required this.totalAmount,
    this.description,
    required this.validStartTime,
    required this.validEndTime,
    this.totalQuantity,
    this.remainingQuantity,
    this.memberLimit,
    required this.status,
    required this.sortOrder,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String merchantUId;
  final String activityName;
  final String rechargeAmount;
  final String bonusAmount;
  final String totalAmount;
  final String? description;
  final DateTime validStartTime;
  final DateTime validEndTime;
  final int? totalQuantity;
  final int? remainingQuantity;
  final int? memberLimit;
  final BalanceActivityStatusEnum status;
  final int sortOrder;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'activityName': 'activityName',
    'rechargeAmount': 'rechargeAmount',
    'bonusAmount': 'bonusAmount',
    'totalAmount': 'totalAmount',
    'description': 'description',
    'validStartTime': 'validStartTime',
    'validEndTime': 'validEndTime',
    'totalQuantity': 'totalQuantity',
    'remainingQuantity': 'remainingQuantity',
    'memberLimit': 'memberLimit',
    'status': 'status',
    'sortOrder': 'sortOrder',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory BalanceActivityDto.fromJson(Map<String, dynamic> json) {
    return BalanceActivityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'BalanceActivityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'BalanceActivityDto.id'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'BalanceActivityDto.merchantUId'),
      activityName: tkwfDecodeString(json['activityName'], 'BalanceActivityDto.activityName'),
      rechargeAmount: tkwfDecodeDecimal(json['rechargeAmount'], 'BalanceActivityDto.rechargeAmount'),
      bonusAmount: tkwfDecodeDecimal(json['bonusAmount'], 'BalanceActivityDto.bonusAmount'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'BalanceActivityDto.totalAmount'),
      description: json['description'] == null ? null : tkwfDecodeString(json['description'], 'BalanceActivityDto.description'),
      validStartTime: tkwfDecodeDateTime(json['validStartTime'], 'BalanceActivityDto.validStartTime'),
      validEndTime: tkwfDecodeDateTime(json['validEndTime'], 'BalanceActivityDto.validEndTime'),
      totalQuantity: json['totalQuantity'] == null ? null : tkwfDecodeInt(json['totalQuantity'], 'BalanceActivityDto.totalQuantity'),
      remainingQuantity: json['remainingQuantity'] == null ? null : tkwfDecodeInt(json['remainingQuantity'], 'BalanceActivityDto.remainingQuantity'),
      memberLimit: json['memberLimit'] == null ? null : tkwfDecodeInt(json['memberLimit'], 'BalanceActivityDto.memberLimit'),
      status: BalanceActivityStatusEnum.fromWire(tkwfDecodeString(json['status'], 'BalanceActivityDto.status')),
      sortOrder: tkwfDecodeInt(json['sortOrder'], 'BalanceActivityDto.sortOrder'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'BalanceActivityDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'BalanceActivityDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'BalanceActivityDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'merchantUId': merchantUId,
      'activityName': activityName,
      'rechargeAmount': rechargeAmount,
      'bonusAmount': bonusAmount,
      'totalAmount': totalAmount,
      if (description != null) 'description': description,
      'validStartTime': tkwfEncodeDateTime(validStartTime),
      'validEndTime': tkwfEncodeDateTime(validEndTime),
      if (totalQuantity != null) 'totalQuantity': totalQuantity,
      if (remainingQuantity != null) 'remainingQuantity': remainingQuantity,
      if (memberLimit != null) 'memberLimit': memberLimit,
      'status': status.toJson(),
      'sortOrder': sortOrder,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class BalanceActivityListResponseDto {
  const BalanceActivityListResponseDto({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.total,
  });

  final List<BalanceActivityDto> items;
  final int page;
  final int pageSize;
  final int total;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'page': 'page',
    'pageSize': 'pageSize',
    'total': 'total',
  };

  factory BalanceActivityListResponseDto.fromJson(Map<String, dynamic> json) {
    return BalanceActivityListResponseDto(
      items: tkwfDecodeListOf<BalanceActivityDto>(json['items'], 'BalanceActivityListResponseDto.items', (item, itemPath) => BalanceActivityDto.fromJson(tkwfDecodeMap(item, itemPath))),
      page: tkwfDecodeInt(json['page'], 'BalanceActivityListResponseDto.page'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'BalanceActivityListResponseDto.pageSize'),
      total: tkwfDecodeInt(json['total'], 'BalanceActivityListResponseDto.total'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'page': page,
      'pageSize': pageSize,
      'total': total,
    };
  }
}

class BalanceLogDto {
  const BalanceLogDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.merchantUId,
    required this.memberUId,
    required this.balanceAccountId,
    required this.changeType,
    required this.changeAmount,
    required this.balanceBefore,
    required this.balanceAfter,
    required this.title,
    this.description,
    required this.source,
    this.sourceId,
    this.paymentMethod,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String merchantUId;
  final String memberUId;
  final int balanceAccountId;
  final BalanceChangeTypeEnum changeType;
  final String changeAmount;
  final String balanceBefore;
  final String balanceAfter;
  final String title;
  final String? description;
  final BalanceSourceEnum source;
  final int? sourceId;
  final BalancePaymentMethodEnum? paymentMethod;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'memberUId': 'memberUId',
    'balanceAccountId': 'balanceAccountId',
    'changeType': 'changeType',
    'changeAmount': 'changeAmount',
    'balanceBefore': 'balanceBefore',
    'balanceAfter': 'balanceAfter',
    'title': 'title',
    'description': 'description',
    'source': 'source',
    'sourceId': 'sourceId',
    'paymentMethod': 'paymentMethod',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory BalanceLogDto.fromJson(Map<String, dynamic> json) {
    return BalanceLogDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'BalanceLogDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'BalanceLogDto.id'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'BalanceLogDto.merchantUId'),
      memberUId: tkwfDecodeString(json['memberUId'], 'BalanceLogDto.memberUId'),
      balanceAccountId: tkwfDecodeInt(json['balanceAccountId'], 'BalanceLogDto.balanceAccountId'),
      changeType: BalanceChangeTypeEnum.fromWire(tkwfDecodeString(json['changeType'], 'BalanceLogDto.changeType')),
      changeAmount: tkwfDecodeDecimal(json['changeAmount'], 'BalanceLogDto.changeAmount'),
      balanceBefore: tkwfDecodeDecimal(json['balanceBefore'], 'BalanceLogDto.balanceBefore'),
      balanceAfter: tkwfDecodeDecimal(json['balanceAfter'], 'BalanceLogDto.balanceAfter'),
      title: tkwfDecodeString(json['title'], 'BalanceLogDto.title'),
      description: json['description'] == null ? null : tkwfDecodeString(json['description'], 'BalanceLogDto.description'),
      source: BalanceSourceEnum.fromWire(tkwfDecodeString(json['source'], 'BalanceLogDto.source')),
      sourceId: json['sourceId'] == null ? null : tkwfDecodeInt(json['sourceId'], 'BalanceLogDto.sourceId'),
      paymentMethod: json['paymentMethod'] == null ? null : BalancePaymentMethodEnum.fromWire(tkwfDecodeString(json['paymentMethod'], 'BalanceLogDto.paymentMethod')),
      createTime: tkwfDecodeDateTime(json['createTime'], 'BalanceLogDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'BalanceLogDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'BalanceLogDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'merchantUId': merchantUId,
      'memberUId': memberUId,
      'balanceAccountId': balanceAccountId,
      'changeType': changeType.toJson(),
      'changeAmount': changeAmount,
      'balanceBefore': balanceBefore,
      'balanceAfter': balanceAfter,
      'title': title,
      if (description != null) 'description': description,
      'source': source.toJson(),
      if (sourceId != null) 'sourceId': sourceId,
      if (paymentMethod != null) 'paymentMethod': paymentMethod!.toJson(),
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class BatchStatusEnumOperationFilterInput {
  const BatchStatusEnumOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
  });

  final BatchStatusEnum? eq;
  final BatchStatusEnum? neq;
  final List<BatchStatusEnum>? in_;
  final List<BatchStatusEnum>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
  };

  factory BatchStatusEnumOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return BatchStatusEnumOperationFilterInput(
      eq: json['eq'] == null ? null : BatchStatusEnum.fromWire(tkwfDecodeString(json['eq'], 'BatchStatusEnumOperationFilterInput.eq')),
      neq: json['neq'] == null ? null : BatchStatusEnum.fromWire(tkwfDecodeString(json['neq'], 'BatchStatusEnumOperationFilterInput.neq')),
      in_: json['in'] == null ? null : tkwfDecodeListOf<BatchStatusEnum>(json['in'], 'BatchStatusEnumOperationFilterInput.in', (item, itemPath) => BatchStatusEnum.fromWire(tkwfDecodeString(item, itemPath))),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<BatchStatusEnum>(json['nin'], 'BatchStatusEnumOperationFilterInput.nin', (item, itemPath) => BatchStatusEnum.fromWire(tkwfDecodeString(item, itemPath))),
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

class CategorySalesView {
  const CategorySalesView({
    required this.id,
    required this.bizDate,
    required this.projectName,
    required this.groupName,
    required this.totalAmount,
    required this.orderCount,
    required this.isFromPersistentSource,
  });

  final int id;
  final String bizDate;
  final String projectName;
  final String groupName;
  final String totalAmount;
  final int orderCount;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'bizDate': 'bizDate',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'totalAmount': 'totalAmount',
    'orderCount': 'orderCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory CategorySalesView.fromJson(Map<String, dynamic> json) {
    return CategorySalesView(
      id: tkwfDecodeInt(json['id'], 'CategorySalesView.id'),
      bizDate: tkwfDecodeString(json['bizDate'], 'CategorySalesView.bizDate'),
      projectName: tkwfDecodeString(json['projectName'], 'CategorySalesView.projectName'),
      groupName: tkwfDecodeString(json['groupName'], 'CategorySalesView.groupName'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'CategorySalesView.totalAmount'),
      orderCount: tkwfDecodeInt(json['orderCount'], 'CategorySalesView.orderCount'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'CategorySalesView.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'bizDate': bizDate,
      'projectName': projectName,
      'groupName': groupName,
      'totalAmount': totalAmount,
      'orderCount': orderCount,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class CategorySalesViewAggregate {
  const CategorySalesViewAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final CategorySalesViewSumFields? sum;
  final CategorySalesViewAvgFields? avg;
  final CategorySalesViewMinFields? min;
  final CategorySalesViewMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory CategorySalesViewAggregate.fromJson(Map<String, dynamic> json) {
    return CategorySalesViewAggregate(
      count: tkwfDecodeInt(json['count'], 'CategorySalesViewAggregate.count'),
      sum: json['sum'] == null ? null : CategorySalesViewSumFields.fromJson(tkwfDecodeMap(json['sum'], 'CategorySalesViewAggregate.sum')),
      avg: json['avg'] == null ? null : CategorySalesViewAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'CategorySalesViewAggregate.avg')),
      min: json['min'] == null ? null : CategorySalesViewMinFields.fromJson(tkwfDecodeMap(json['min'], 'CategorySalesViewAggregate.min')),
      max: json['max'] == null ? null : CategorySalesViewMaxFields.fromJson(tkwfDecodeMap(json['max'], 'CategorySalesViewAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class CategorySalesViewAvgFields {
  const CategorySalesViewAvgFields({
    this.id,
    this.totalAmount,
    this.orderCount,
  });

  final String? id;
  final String? totalAmount;
  final String? orderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalAmount': 'totalAmount',
    'orderCount': 'orderCount',
  };

  factory CategorySalesViewAvgFields.fromJson(Map<String, dynamic> json) {
    return CategorySalesViewAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'CategorySalesViewAvgFields.id'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'CategorySalesViewAvgFields.totalAmount'),
      orderCount: json['orderCount'] == null ? null : tkwfDecodeDecimal(json['orderCount'], 'CategorySalesViewAvgFields.orderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (orderCount != null) 'orderCount': orderCount,
    };
  }
}

class CategorySalesViewConnection {
  const CategorySalesViewConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<CategorySalesViewEdge>? edges;
  final List<CategorySalesView?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory CategorySalesViewConnection.fromJson(Map<String, dynamic> json) {
    return CategorySalesViewConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'CategorySalesViewConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<CategorySalesViewEdge>(json['edges'], 'CategorySalesViewConnection.edges', (item, itemPath) => CategorySalesViewEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<CategorySalesView?>(json['nodes'], 'CategorySalesViewConnection.nodes', (item, itemPath) => item == null ? null : CategorySalesView.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'CategorySalesViewConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class CategorySalesViewDto {
  const CategorySalesViewDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.bizDate,
    required this.projectName,
    required this.groupName,
    required this.totalAmount,
    required this.orderCount,
  });

  final bool isFromPersistentSource;
  final int id;
  final String bizDate;
  final String projectName;
  final String groupName;
  final String totalAmount;
  final int orderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'bizDate': 'bizDate',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'totalAmount': 'totalAmount',
    'orderCount': 'orderCount',
  };

  factory CategorySalesViewDto.fromJson(Map<String, dynamic> json) {
    return CategorySalesViewDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'CategorySalesViewDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'CategorySalesViewDto.id'),
      bizDate: tkwfDecodeString(json['bizDate'], 'CategorySalesViewDto.bizDate'),
      projectName: tkwfDecodeString(json['projectName'], 'CategorySalesViewDto.projectName'),
      groupName: tkwfDecodeString(json['groupName'], 'CategorySalesViewDto.groupName'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'CategorySalesViewDto.totalAmount'),
      orderCount: tkwfDecodeInt(json['orderCount'], 'CategorySalesViewDto.orderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'bizDate': bizDate,
      'projectName': projectName,
      'groupName': groupName,
      'totalAmount': totalAmount,
      'orderCount': orderCount,
    };
  }
}

class CategorySalesViewEdge {
  const CategorySalesViewEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final CategorySalesView? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory CategorySalesViewEdge.fromJson(Map<String, dynamic> json) {
    return CategorySalesViewEdge(
      cursor: tkwfDecodeString(json['cursor'], 'CategorySalesViewEdge.cursor'),
      node: json['node'] == null ? null : CategorySalesView.fromJson(tkwfDecodeMap(json['node'], 'CategorySalesViewEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class CategorySalesViewFilterInput {
  const CategorySalesViewFilterInput({
    this.and,
    this.or,
    this.id,
    this.bizDate,
    this.projectName,
    this.groupName,
    this.totalAmount,
    this.orderCount,
    this.isFromPersistentSource,
  });

  final List<CategorySalesViewFilterInput>? and;
  final List<CategorySalesViewFilterInput>? or;
  final LongOperationFilterInput? id;
  final LocalDateOperationFilterInput? bizDate;
  final StringOperationFilterInput? projectName;
  final StringOperationFilterInput? groupName;
  final DecimalOperationFilterInput? totalAmount;
  final LongOperationFilterInput? orderCount;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'bizDate': 'bizDate',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'totalAmount': 'totalAmount',
    'orderCount': 'orderCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory CategorySalesViewFilterInput.fromJson(Map<String, dynamic> json) {
    return CategorySalesViewFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<CategorySalesViewFilterInput>(json['and'], 'CategorySalesViewFilterInput.and', (item, itemPath) => CategorySalesViewFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<CategorySalesViewFilterInput>(json['or'], 'CategorySalesViewFilterInput.or', (item, itemPath) => CategorySalesViewFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'CategorySalesViewFilterInput.id')),
      bizDate: json['bizDate'] == null ? null : LocalDateOperationFilterInput.fromJson(tkwfDecodeMap(json['bizDate'], 'CategorySalesViewFilterInput.bizDate')),
      projectName: json['projectName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['projectName'], 'CategorySalesViewFilterInput.projectName')),
      groupName: json['groupName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['groupName'], 'CategorySalesViewFilterInput.groupName')),
      totalAmount: json['totalAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['totalAmount'], 'CategorySalesViewFilterInput.totalAmount')),
      orderCount: json['orderCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['orderCount'], 'CategorySalesViewFilterInput.orderCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'CategorySalesViewFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (bizDate != null) 'bizDate': bizDate!.toJson(),
      if (projectName != null) 'projectName': projectName!.toJson(),
      if (groupName != null) 'groupName': groupName!.toJson(),
      if (totalAmount != null) 'totalAmount': totalAmount!.toJson(),
      if (orderCount != null) 'orderCount': orderCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class CategorySalesViewMaxFields {
  const CategorySalesViewMaxFields({
    this.id,
    this.totalAmount,
    this.orderCount,
  });

  final String? id;
  final String? totalAmount;
  final String? orderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalAmount': 'totalAmount',
    'orderCount': 'orderCount',
  };

  factory CategorySalesViewMaxFields.fromJson(Map<String, dynamic> json) {
    return CategorySalesViewMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'CategorySalesViewMaxFields.id'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'CategorySalesViewMaxFields.totalAmount'),
      orderCount: json['orderCount'] == null ? null : tkwfDecodeDecimal(json['orderCount'], 'CategorySalesViewMaxFields.orderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (orderCount != null) 'orderCount': orderCount,
    };
  }
}

class CategorySalesViewMinFields {
  const CategorySalesViewMinFields({
    this.id,
    this.totalAmount,
    this.orderCount,
  });

  final String? id;
  final String? totalAmount;
  final String? orderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalAmount': 'totalAmount',
    'orderCount': 'orderCount',
  };

  factory CategorySalesViewMinFields.fromJson(Map<String, dynamic> json) {
    return CategorySalesViewMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'CategorySalesViewMinFields.id'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'CategorySalesViewMinFields.totalAmount'),
      orderCount: json['orderCount'] == null ? null : tkwfDecodeDecimal(json['orderCount'], 'CategorySalesViewMinFields.orderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (orderCount != null) 'orderCount': orderCount,
    };
  }
}

class CategorySalesViewSortInput {
  const CategorySalesViewSortInput({
    this.id,
    this.bizDate,
    this.projectName,
    this.groupName,
    this.totalAmount,
    this.orderCount,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? bizDate;
  final SortEnumType? projectName;
  final SortEnumType? groupName;
  final SortEnumType? totalAmount;
  final SortEnumType? orderCount;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'bizDate': 'bizDate',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'totalAmount': 'totalAmount',
    'orderCount': 'orderCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory CategorySalesViewSortInput.fromJson(Map<String, dynamic> json) {
    return CategorySalesViewSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'CategorySalesViewSortInput.id')),
      bizDate: json['bizDate'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['bizDate'], 'CategorySalesViewSortInput.bizDate')),
      projectName: json['projectName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['projectName'], 'CategorySalesViewSortInput.projectName')),
      groupName: json['groupName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['groupName'], 'CategorySalesViewSortInput.groupName')),
      totalAmount: json['totalAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['totalAmount'], 'CategorySalesViewSortInput.totalAmount')),
      orderCount: json['orderCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['orderCount'], 'CategorySalesViewSortInput.orderCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'CategorySalesViewSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (bizDate != null) 'bizDate': bizDate!.toJson(),
      if (projectName != null) 'projectName': projectName!.toJson(),
      if (groupName != null) 'groupName': groupName!.toJson(),
      if (totalAmount != null) 'totalAmount': totalAmount!.toJson(),
      if (orderCount != null) 'orderCount': orderCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class CategorySalesViewSumFields {
  const CategorySalesViewSumFields({
    this.id,
    this.totalAmount,
    this.orderCount,
  });

  final String? id;
  final String? totalAmount;
  final String? orderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalAmount': 'totalAmount',
    'orderCount': 'orderCount',
  };

  factory CategorySalesViewSumFields.fromJson(Map<String, dynamic> json) {
    return CategorySalesViewSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'CategorySalesViewSumFields.id'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'CategorySalesViewSumFields.totalAmount'),
      orderCount: json['orderCount'] == null ? null : tkwfDecodeDecimal(json['orderCount'], 'CategorySalesViewSumFields.orderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (orderCount != null) 'orderCount': orderCount,
    };
  }
}

class ChallengeResponse {
  const ChallengeResponse({
    required this.challengeToken,
    required this.salt,
    required this.iterations,
  });

  final String challengeToken;
  final String salt;
  final int iterations;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'challengeToken': 'challengeToken',
    'salt': 'salt',
    'iterations': 'iterations',
  };

  factory ChallengeResponse.fromJson(Map<String, dynamic> json) {
    return ChallengeResponse(
      challengeToken: tkwfDecodeString(json['challengeToken'], 'ChallengeResponse.challengeToken'),
      salt: tkwfDecodeString(json['salt'], 'ChallengeResponse.salt'),
      iterations: tkwfDecodeInt(json['iterations'], 'ChallengeResponse.iterations'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'challengeToken': challengeToken,
      'salt': salt,
      'iterations': iterations,
    };
  }
}

class ChangePasswordSecureInput {
  const ChangePasswordSecureInput({
    required this.oldChallengeResponse,
    required this.challengeToken,
    required this.newClientHash,
    required this.newSalt,
  });

  final String oldChallengeResponse;
  final String challengeToken;
  final String newClientHash;
  final String newSalt;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'oldChallengeResponse': 'oldChallengeResponse',
    'challengeToken': 'challengeToken',
    'newClientHash': 'newClientHash',
    'newSalt': 'newSalt',
  };

  factory ChangePasswordSecureInput.fromJson(Map<String, dynamic> json) {
    return ChangePasswordSecureInput(
      oldChallengeResponse: tkwfDecodeString(json['oldChallengeResponse'], 'ChangePasswordSecureInput.oldChallengeResponse'),
      challengeToken: tkwfDecodeString(json['challengeToken'], 'ChangePasswordSecureInput.challengeToken'),
      newClientHash: tkwfDecodeString(json['newClientHash'], 'ChangePasswordSecureInput.newClientHash'),
      newSalt: tkwfDecodeString(json['newSalt'], 'ChangePasswordSecureInput.newSalt'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'oldChallengeResponse': oldChallengeResponse,
      'challengeToken': challengeToken,
      'newClientHash': newClientHash,
      'newSalt': newSalt,
    };
  }
}

class ClaimCouponRequestDtoInput {
  const ClaimCouponRequestDtoInput({
    required this.requestId,
    required this.memberUId,
    required this.couponDefinitionId,
  });

  final String requestId;
  final String memberUId;
  final int couponDefinitionId;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'requestId': 'requestId',
    'memberUId': 'memberUId',
    'couponDefinitionId': 'couponDefinitionId',
  };

  factory ClaimCouponRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return ClaimCouponRequestDtoInput(
      requestId: tkwfDecodeString(json['requestId'], 'ClaimCouponRequestDtoInput.requestId'),
      memberUId: tkwfDecodeString(json['memberUId'], 'ClaimCouponRequestDtoInput.memberUId'),
      couponDefinitionId: tkwfDecodeInt(json['couponDefinitionId'], 'ClaimCouponRequestDtoInput.couponDefinitionId'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'requestId': requestId,
      'memberUId': memberUId,
      'couponDefinitionId': couponDefinitionId,
    };
  }
}

class ClaimCouponResponseDto {
  const ClaimCouponResponseDto({
    required this.success,
    this.errorMessage,
    this.couponAssignmentId,
  });

  final bool success;
  final String? errorMessage;
  final int? couponAssignmentId;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'success': 'success',
    'errorMessage': 'errorMessage',
    'couponAssignmentId': 'couponAssignmentId',
  };

  factory ClaimCouponResponseDto.fromJson(Map<String, dynamic> json) {
    return ClaimCouponResponseDto(
      success: tkwfDecodeBool(json['success'], 'ClaimCouponResponseDto.success'),
      errorMessage: json['errorMessage'] == null ? null : tkwfDecodeString(json['errorMessage'], 'ClaimCouponResponseDto.errorMessage'),
      couponAssignmentId: json['couponAssignmentId'] == null ? null : tkwfDecodeInt(json['couponAssignmentId'], 'ClaimCouponResponseDto.couponAssignmentId'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'success': success,
      if (errorMessage != null) 'errorMessage': errorMessage,
      if (couponAssignmentId != null) 'couponAssignmentId': couponAssignmentId,
    };
  }
}

class CouponAssignmentDto {
  const CouponAssignmentDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.merchantUId,
    required this.memberUId,
    required this.couponDefinitionId,
    required this.couponCode,
    required this.couponName,
    required this.couponType,
    required this.faceValue,
    this.discountRate,
    this.usageDescription,
    required this.status,
    required this.claimSource,
    required this.claimedAt,
    required this.validStartTime,
    required this.validEndTime,
    this.usedAt,
    this.usedOrderId,
    required this.createTime,
    required this.updateTime,
    this.requestId,
  });

  final bool isFromPersistentSource;
  final int id;
  final String merchantUId;
  final String memberUId;
  final int couponDefinitionId;
  final String couponCode;
  final String couponName;
  final CouponTypeEnum couponType;
  final String faceValue;
  final String? discountRate;
  final String? usageDescription;
  final CouponStatusEnum status;
  final ClaimSourceEnum claimSource;
  final DateTime claimedAt;
  final DateTime validStartTime;
  final DateTime validEndTime;
  final DateTime? usedAt;
  final String? usedOrderId;
  final DateTime createTime;
  final DateTime updateTime;
  final String? requestId;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'memberUId': 'memberUId',
    'couponDefinitionId': 'couponDefinitionId',
    'couponCode': 'couponCode',
    'couponName': 'couponName',
    'couponType': 'couponType',
    'faceValue': 'faceValue',
    'discountRate': 'discountRate',
    'usageDescription': 'usageDescription',
    'status': 'status',
    'claimSource': 'claimSource',
    'claimedAt': 'claimedAt',
    'validStartTime': 'validStartTime',
    'validEndTime': 'validEndTime',
    'usedAt': 'usedAt',
    'usedOrderId': 'usedOrderId',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'requestId': 'requestId',
  };

  factory CouponAssignmentDto.fromJson(Map<String, dynamic> json) {
    return CouponAssignmentDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'CouponAssignmentDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'CouponAssignmentDto.id'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'CouponAssignmentDto.merchantUId'),
      memberUId: tkwfDecodeString(json['memberUId'], 'CouponAssignmentDto.memberUId'),
      couponDefinitionId: tkwfDecodeInt(json['couponDefinitionId'], 'CouponAssignmentDto.couponDefinitionId'),
      couponCode: tkwfDecodeString(json['couponCode'], 'CouponAssignmentDto.couponCode'),
      couponName: tkwfDecodeString(json['couponName'], 'CouponAssignmentDto.couponName'),
      couponType: CouponTypeEnum.fromWire(tkwfDecodeString(json['couponType'], 'CouponAssignmentDto.couponType')),
      faceValue: tkwfDecodeDecimal(json['faceValue'], 'CouponAssignmentDto.faceValue'),
      discountRate: json['discountRate'] == null ? null : tkwfDecodeDecimal(json['discountRate'], 'CouponAssignmentDto.discountRate'),
      usageDescription: json['usageDescription'] == null ? null : tkwfDecodeString(json['usageDescription'], 'CouponAssignmentDto.usageDescription'),
      status: CouponStatusEnum.fromWire(tkwfDecodeString(json['status'], 'CouponAssignmentDto.status')),
      claimSource: ClaimSourceEnum.fromWire(tkwfDecodeString(json['claimSource'], 'CouponAssignmentDto.claimSource')),
      claimedAt: tkwfDecodeDateTime(json['claimedAt'], 'CouponAssignmentDto.claimedAt'),
      validStartTime: tkwfDecodeDateTime(json['validStartTime'], 'CouponAssignmentDto.validStartTime'),
      validEndTime: tkwfDecodeDateTime(json['validEndTime'], 'CouponAssignmentDto.validEndTime'),
      usedAt: json['usedAt'] == null ? null : tkwfDecodeDateTime(json['usedAt'], 'CouponAssignmentDto.usedAt'),
      usedOrderId: json['usedOrderId'] == null ? null : tkwfDecodeString(json['usedOrderId'], 'CouponAssignmentDto.usedOrderId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'CouponAssignmentDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'CouponAssignmentDto.updateTime'),
      requestId: json['requestId'] == null ? null : tkwfDecodeString(json['requestId'], 'CouponAssignmentDto.requestId'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'merchantUId': merchantUId,
      'memberUId': memberUId,
      'couponDefinitionId': couponDefinitionId,
      'couponCode': couponCode,
      'couponName': couponName,
      'couponType': couponType.toJson(),
      'faceValue': faceValue,
      if (discountRate != null) 'discountRate': discountRate,
      if (usageDescription != null) 'usageDescription': usageDescription,
      'status': status.toJson(),
      'claimSource': claimSource.toJson(),
      'claimedAt': tkwfEncodeDateTime(claimedAt),
      'validStartTime': tkwfEncodeDateTime(validStartTime),
      'validEndTime': tkwfEncodeDateTime(validEndTime),
      if (usedAt != null) 'usedAt': tkwfEncodeDateTime(usedAt!),
      if (usedOrderId != null) 'usedOrderId': usedOrderId,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      if (requestId != null) 'requestId': requestId,
    };
  }
}

class CouponDefinitionDto {
  const CouponDefinitionDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.merchantUId,
    required this.couponType,
    required this.couponName,
    this.description,
    required this.faceValue,
    this.discountRate,
    this.minConsumption,
    this.usageDescription,
    this.validDays,
    this.validStartTime,
    this.validEndTime,
    this.totalQuantity,
    this.claimLimit,
    required this.source,
    required this.isExchangeable,
    required this.isEnabled,
    required this.sortOrder,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String merchantUId;
  final CouponTypeEnum couponType;
  final String couponName;
  final String? description;
  final String faceValue;
  final String? discountRate;
  final String? minConsumption;
  final String? usageDescription;
  final int? validDays;
  final DateTime? validStartTime;
  final DateTime? validEndTime;
  final int? totalQuantity;
  final int? claimLimit;
  final CouponSourceEnum source;
  final bool isExchangeable;
  final bool isEnabled;
  final int sortOrder;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'couponType': 'couponType',
    'couponName': 'couponName',
    'description': 'description',
    'faceValue': 'faceValue',
    'discountRate': 'discountRate',
    'minConsumption': 'minConsumption',
    'usageDescription': 'usageDescription',
    'validDays': 'validDays',
    'validStartTime': 'validStartTime',
    'validEndTime': 'validEndTime',
    'totalQuantity': 'totalQuantity',
    'claimLimit': 'claimLimit',
    'source': 'source',
    'isExchangeable': 'isExchangeable',
    'isEnabled': 'isEnabled',
    'sortOrder': 'sortOrder',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory CouponDefinitionDto.fromJson(Map<String, dynamic> json) {
    return CouponDefinitionDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'CouponDefinitionDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'CouponDefinitionDto.id'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'CouponDefinitionDto.merchantUId'),
      couponType: CouponTypeEnum.fromWire(tkwfDecodeString(json['couponType'], 'CouponDefinitionDto.couponType')),
      couponName: tkwfDecodeString(json['couponName'], 'CouponDefinitionDto.couponName'),
      description: json['description'] == null ? null : tkwfDecodeString(json['description'], 'CouponDefinitionDto.description'),
      faceValue: tkwfDecodeDecimal(json['faceValue'], 'CouponDefinitionDto.faceValue'),
      discountRate: json['discountRate'] == null ? null : tkwfDecodeDecimal(json['discountRate'], 'CouponDefinitionDto.discountRate'),
      minConsumption: json['minConsumption'] == null ? null : tkwfDecodeDecimal(json['minConsumption'], 'CouponDefinitionDto.minConsumption'),
      usageDescription: json['usageDescription'] == null ? null : tkwfDecodeString(json['usageDescription'], 'CouponDefinitionDto.usageDescription'),
      validDays: json['validDays'] == null ? null : tkwfDecodeInt(json['validDays'], 'CouponDefinitionDto.validDays'),
      validStartTime: json['validStartTime'] == null ? null : tkwfDecodeDateTime(json['validStartTime'], 'CouponDefinitionDto.validStartTime'),
      validEndTime: json['validEndTime'] == null ? null : tkwfDecodeDateTime(json['validEndTime'], 'CouponDefinitionDto.validEndTime'),
      totalQuantity: json['totalQuantity'] == null ? null : tkwfDecodeInt(json['totalQuantity'], 'CouponDefinitionDto.totalQuantity'),
      claimLimit: json['claimLimit'] == null ? null : tkwfDecodeInt(json['claimLimit'], 'CouponDefinitionDto.claimLimit'),
      source: CouponSourceEnum.fromWire(tkwfDecodeString(json['source'], 'CouponDefinitionDto.source')),
      isExchangeable: tkwfDecodeBool(json['isExchangeable'], 'CouponDefinitionDto.isExchangeable'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'CouponDefinitionDto.isEnabled'),
      sortOrder: tkwfDecodeInt(json['sortOrder'], 'CouponDefinitionDto.sortOrder'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'CouponDefinitionDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'CouponDefinitionDto.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'merchantUId': merchantUId,
      'couponType': couponType.toJson(),
      'couponName': couponName,
      if (description != null) 'description': description,
      'faceValue': faceValue,
      if (discountRate != null) 'discountRate': discountRate,
      if (minConsumption != null) 'minConsumption': minConsumption,
      if (usageDescription != null) 'usageDescription': usageDescription,
      if (validDays != null) 'validDays': validDays,
      if (validStartTime != null) 'validStartTime': tkwfEncodeDateTime(validStartTime!),
      if (validEndTime != null) 'validEndTime': tkwfEncodeDateTime(validEndTime!),
      if (totalQuantity != null) 'totalQuantity': totalQuantity,
      if (claimLimit != null) 'claimLimit': claimLimit,
      'source': source.toJson(),
      'isExchangeable': isExchangeable,
      'isEnabled': isEnabled,
      'sortOrder': sortOrder,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class CouponDefinitionListResponseDto {
  const CouponDefinitionListResponseDto({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.total,
  });

  final List<CouponDefinitionDto> items;
  final int page;
  final int pageSize;
  final int total;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'page': 'page',
    'pageSize': 'pageSize',
    'total': 'total',
  };

  factory CouponDefinitionListResponseDto.fromJson(Map<String, dynamic> json) {
    return CouponDefinitionListResponseDto(
      items: tkwfDecodeListOf<CouponDefinitionDto>(json['items'], 'CouponDefinitionListResponseDto.items', (item, itemPath) => CouponDefinitionDto.fromJson(tkwfDecodeMap(item, itemPath))),
      page: tkwfDecodeInt(json['page'], 'CouponDefinitionListResponseDto.page'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'CouponDefinitionListResponseDto.pageSize'),
      total: tkwfDecodeInt(json['total'], 'CouponDefinitionListResponseDto.total'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'page': page,
      'pageSize': pageSize,
      'total': total,
    };
  }
}

class CouponMatchStatusEnumOperationFilterInput {
  const CouponMatchStatusEnumOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
  });

  final CouponMatchStatusEnum? eq;
  final CouponMatchStatusEnum? neq;
  final List<CouponMatchStatusEnum>? in_;
  final List<CouponMatchStatusEnum>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
  };

  factory CouponMatchStatusEnumOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return CouponMatchStatusEnumOperationFilterInput(
      eq: json['eq'] == null ? null : CouponMatchStatusEnum.fromWire(tkwfDecodeString(json['eq'], 'CouponMatchStatusEnumOperationFilterInput.eq')),
      neq: json['neq'] == null ? null : CouponMatchStatusEnum.fromWire(tkwfDecodeString(json['neq'], 'CouponMatchStatusEnumOperationFilterInput.neq')),
      in_: json['in'] == null ? null : tkwfDecodeListOf<CouponMatchStatusEnum>(json['in'], 'CouponMatchStatusEnumOperationFilterInput.in', (item, itemPath) => CouponMatchStatusEnum.fromWire(tkwfDecodeString(item, itemPath))),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<CouponMatchStatusEnum>(json['nin'], 'CouponMatchStatusEnumOperationFilterInput.nin', (item, itemPath) => CouponMatchStatusEnum.fromWire(tkwfDecodeString(item, itemPath))),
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

class CouponMatchTypeEnumOperationFilterInput {
  const CouponMatchTypeEnumOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
  });

  final CouponMatchTypeEnum? eq;
  final CouponMatchTypeEnum? neq;
  final List<CouponMatchTypeEnum>? in_;
  final List<CouponMatchTypeEnum>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
  };

  factory CouponMatchTypeEnumOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return CouponMatchTypeEnumOperationFilterInput(
      eq: json['eq'] == null ? null : CouponMatchTypeEnum.fromWire(tkwfDecodeString(json['eq'], 'CouponMatchTypeEnumOperationFilterInput.eq')),
      neq: json['neq'] == null ? null : CouponMatchTypeEnum.fromWire(tkwfDecodeString(json['neq'], 'CouponMatchTypeEnumOperationFilterInput.neq')),
      in_: json['in'] == null ? null : tkwfDecodeListOf<CouponMatchTypeEnum>(json['in'], 'CouponMatchTypeEnumOperationFilterInput.in', (item, itemPath) => CouponMatchTypeEnum.fromWire(tkwfDecodeString(item, itemPath))),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<CouponMatchTypeEnum>(json['nin'], 'CouponMatchTypeEnumOperationFilterInput.nin', (item, itemPath) => CouponMatchTypeEnum.fromWire(tkwfDecodeString(item, itemPath))),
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

class CouponReconLog {
  const CouponReconLog({
    required this.id,
    required this.uId,
    required this.accountName,
    required this.verificationStatus,
    required this.billingPaymentNumber,
    required this.billingPaymentStatus,
    required this.businessType,
    required this.couponNumber,
    required this.orderTime,
    this.verificationTime,
    required this.postingTime,
    required this.groupIdOrVoucherId,
    required this.packageName,
    required this.consumptionStoreId,
    required this.consumptionStoreName,
    required this.orderType,
    required this.totalIncome,
    required this.technicalServiceFeeRate,
    required this.technicalServiceFee,
    required this.merchantMarketingFee,
    required this.otherAdjustments,
    required this.packingFee,
    required this.deliveryFee,
    required this.settlementPrice,
    required this.remarks,
    required this.billingCycle,
    required this.billingPeriodIdentifier,
    required this.batchId,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
    this.couponReconRecord,
    required this.isFromPersistentSource,
  });

  final int id;
  final String uId;
  final String accountName;
  final CouponVerificationStatusEnum verificationStatus;
  final String billingPaymentNumber;
  final String billingPaymentStatus;
  final String businessType;
  final String couponNumber;
  final DateTime orderTime;
  final DateTime? verificationTime;
  final DateTime postingTime;
  final String groupIdOrVoucherId;
  final String packageName;
  final String consumptionStoreId;
  final String consumptionStoreName;
  final String orderType;
  final String totalIncome;
  final String technicalServiceFeeRate;
  final String technicalServiceFee;
  final String merchantMarketingFee;
  final String otherAdjustments;
  final String packingFee;
  final String deliveryFee;
  final String settlementPrice;
  final String remarks;
  final String billingCycle;
  final String billingPeriodIdentifier;
  final String batchId;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;
  final CouponReconRecord? couponReconRecord;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'accountName': 'accountName',
    'verificationStatus': 'verificationStatus',
    'billingPaymentNumber': 'billingPaymentNumber',
    'billingPaymentStatus': 'billingPaymentStatus',
    'businessType': 'businessType',
    'couponNumber': 'couponNumber',
    'orderTime': 'orderTime',
    'verificationTime': 'verificationTime',
    'postingTime': 'postingTime',
    'groupIdOrVoucherId': 'groupIdOrVoucherId',
    'packageName': 'packageName',
    'consumptionStoreId': 'consumptionStoreId',
    'consumptionStoreName': 'consumptionStoreName',
    'orderType': 'orderType',
    'totalIncome': 'totalIncome',
    'technicalServiceFeeRate': 'technicalServiceFeeRate',
    'technicalServiceFee': 'technicalServiceFee',
    'merchantMarketingFee': 'merchantMarketingFee',
    'otherAdjustments': 'otherAdjustments',
    'packingFee': 'packingFee',
    'deliveryFee': 'deliveryFee',
    'settlementPrice': 'settlementPrice',
    'remarks': 'remarks',
    'billingCycle': 'billingCycle',
    'billingPeriodIdentifier': 'billingPeriodIdentifier',
    'batchId': 'batchId',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'couponReconRecord': 'couponReconRecord',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory CouponReconLog.fromJson(Map<String, dynamic> json) {
    return CouponReconLog(
      id: tkwfDecodeInt(json['id'], 'CouponReconLog.id'),
      uId: tkwfDecodeString(json['uId'], 'CouponReconLog.uId'),
      accountName: tkwfDecodeString(json['accountName'], 'CouponReconLog.accountName'),
      verificationStatus: CouponVerificationStatusEnum.fromWire(tkwfDecodeString(json['verificationStatus'], 'CouponReconLog.verificationStatus')),
      billingPaymentNumber: tkwfDecodeString(json['billingPaymentNumber'], 'CouponReconLog.billingPaymentNumber'),
      billingPaymentStatus: tkwfDecodeString(json['billingPaymentStatus'], 'CouponReconLog.billingPaymentStatus'),
      businessType: tkwfDecodeString(json['businessType'], 'CouponReconLog.businessType'),
      couponNumber: tkwfDecodeString(json['couponNumber'], 'CouponReconLog.couponNumber'),
      orderTime: tkwfDecodeDateTime(json['orderTime'], 'CouponReconLog.orderTime'),
      verificationTime: json['verificationTime'] == null ? null : tkwfDecodeDateTime(json['verificationTime'], 'CouponReconLog.verificationTime'),
      postingTime: tkwfDecodeDateTime(json['postingTime'], 'CouponReconLog.postingTime'),
      groupIdOrVoucherId: tkwfDecodeString(json['groupIdOrVoucherId'], 'CouponReconLog.groupIdOrVoucherId'),
      packageName: tkwfDecodeString(json['packageName'], 'CouponReconLog.packageName'),
      consumptionStoreId: tkwfDecodeString(json['consumptionStoreId'], 'CouponReconLog.consumptionStoreId'),
      consumptionStoreName: tkwfDecodeString(json['consumptionStoreName'], 'CouponReconLog.consumptionStoreName'),
      orderType: tkwfDecodeString(json['orderType'], 'CouponReconLog.orderType'),
      totalIncome: tkwfDecodeDecimal(json['totalIncome'], 'CouponReconLog.totalIncome'),
      technicalServiceFeeRate: tkwfDecodeDecimal(json['technicalServiceFeeRate'], 'CouponReconLog.technicalServiceFeeRate'),
      technicalServiceFee: tkwfDecodeDecimal(json['technicalServiceFee'], 'CouponReconLog.technicalServiceFee'),
      merchantMarketingFee: tkwfDecodeDecimal(json['merchantMarketingFee'], 'CouponReconLog.merchantMarketingFee'),
      otherAdjustments: tkwfDecodeDecimal(json['otherAdjustments'], 'CouponReconLog.otherAdjustments'),
      packingFee: tkwfDecodeDecimal(json['packingFee'], 'CouponReconLog.packingFee'),
      deliveryFee: tkwfDecodeDecimal(json['deliveryFee'], 'CouponReconLog.deliveryFee'),
      settlementPrice: tkwfDecodeDecimal(json['settlementPrice'], 'CouponReconLog.settlementPrice'),
      remarks: tkwfDecodeString(json['remarks'], 'CouponReconLog.remarks'),
      billingCycle: tkwfDecodeString(json['billingCycle'], 'CouponReconLog.billingCycle'),
      billingPeriodIdentifier: tkwfDecodeString(json['billingPeriodIdentifier'], 'CouponReconLog.billingPeriodIdentifier'),
      batchId: tkwfDecodeString(json['batchId'], 'CouponReconLog.batchId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'CouponReconLog.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'CouponReconLog.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'CouponReconLog.isDeleted'),
      couponReconRecord: json['couponReconRecord'] == null ? null : CouponReconRecord.fromJson(tkwfDecodeMap(json['couponReconRecord'], 'CouponReconLog.couponReconRecord')),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'CouponReconLog.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'uId': uId,
      'accountName': accountName,
      'verificationStatus': verificationStatus.toJson(),
      'billingPaymentNumber': billingPaymentNumber,
      'billingPaymentStatus': billingPaymentStatus,
      'businessType': businessType,
      'couponNumber': couponNumber,
      'orderTime': tkwfEncodeDateTime(orderTime),
      if (verificationTime != null) 'verificationTime': tkwfEncodeDateTime(verificationTime!),
      'postingTime': tkwfEncodeDateTime(postingTime),
      'groupIdOrVoucherId': groupIdOrVoucherId,
      'packageName': packageName,
      'consumptionStoreId': consumptionStoreId,
      'consumptionStoreName': consumptionStoreName,
      'orderType': orderType,
      'totalIncome': totalIncome,
      'technicalServiceFeeRate': technicalServiceFeeRate,
      'technicalServiceFee': technicalServiceFee,
      'merchantMarketingFee': merchantMarketingFee,
      'otherAdjustments': otherAdjustments,
      'packingFee': packingFee,
      'deliveryFee': deliveryFee,
      'settlementPrice': settlementPrice,
      'remarks': remarks,
      'billingCycle': billingCycle,
      'billingPeriodIdentifier': billingPeriodIdentifier,
      'batchId': batchId,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
      if (couponReconRecord != null) 'couponReconRecord': couponReconRecord!.toJson(),
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class CouponReconLogAggregate {
  const CouponReconLogAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final CouponReconLogSumFields? sum;
  final CouponReconLogAvgFields? avg;
  final CouponReconLogMinFields? min;
  final CouponReconLogMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory CouponReconLogAggregate.fromJson(Map<String, dynamic> json) {
    return CouponReconLogAggregate(
      count: tkwfDecodeInt(json['count'], 'CouponReconLogAggregate.count'),
      sum: json['sum'] == null ? null : CouponReconLogSumFields.fromJson(tkwfDecodeMap(json['sum'], 'CouponReconLogAggregate.sum')),
      avg: json['avg'] == null ? null : CouponReconLogAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'CouponReconLogAggregate.avg')),
      min: json['min'] == null ? null : CouponReconLogMinFields.fromJson(tkwfDecodeMap(json['min'], 'CouponReconLogAggregate.min')),
      max: json['max'] == null ? null : CouponReconLogMaxFields.fromJson(tkwfDecodeMap(json['max'], 'CouponReconLogAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class CouponReconLogAvgFields {
  const CouponReconLogAvgFields({
    this.id,
    this.totalIncome,
    this.technicalServiceFeeRate,
    this.technicalServiceFee,
    this.merchantMarketingFee,
    this.otherAdjustments,
    this.packingFee,
    this.deliveryFee,
    this.settlementPrice,
  });

  final String? id;
  final String? totalIncome;
  final String? technicalServiceFeeRate;
  final String? technicalServiceFee;
  final String? merchantMarketingFee;
  final String? otherAdjustments;
  final String? packingFee;
  final String? deliveryFee;
  final String? settlementPrice;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalIncome': 'totalIncome',
    'technicalServiceFeeRate': 'technicalServiceFeeRate',
    'technicalServiceFee': 'technicalServiceFee',
    'merchantMarketingFee': 'merchantMarketingFee',
    'otherAdjustments': 'otherAdjustments',
    'packingFee': 'packingFee',
    'deliveryFee': 'deliveryFee',
    'settlementPrice': 'settlementPrice',
  };

  factory CouponReconLogAvgFields.fromJson(Map<String, dynamic> json) {
    return CouponReconLogAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'CouponReconLogAvgFields.id'),
      totalIncome: json['totalIncome'] == null ? null : tkwfDecodeDecimal(json['totalIncome'], 'CouponReconLogAvgFields.totalIncome'),
      technicalServiceFeeRate: json['technicalServiceFeeRate'] == null ? null : tkwfDecodeDecimal(json['technicalServiceFeeRate'], 'CouponReconLogAvgFields.technicalServiceFeeRate'),
      technicalServiceFee: json['technicalServiceFee'] == null ? null : tkwfDecodeDecimal(json['technicalServiceFee'], 'CouponReconLogAvgFields.technicalServiceFee'),
      merchantMarketingFee: json['merchantMarketingFee'] == null ? null : tkwfDecodeDecimal(json['merchantMarketingFee'], 'CouponReconLogAvgFields.merchantMarketingFee'),
      otherAdjustments: json['otherAdjustments'] == null ? null : tkwfDecodeDecimal(json['otherAdjustments'], 'CouponReconLogAvgFields.otherAdjustments'),
      packingFee: json['packingFee'] == null ? null : tkwfDecodeDecimal(json['packingFee'], 'CouponReconLogAvgFields.packingFee'),
      deliveryFee: json['deliveryFee'] == null ? null : tkwfDecodeDecimal(json['deliveryFee'], 'CouponReconLogAvgFields.deliveryFee'),
      settlementPrice: json['settlementPrice'] == null ? null : tkwfDecodeDecimal(json['settlementPrice'], 'CouponReconLogAvgFields.settlementPrice'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalIncome != null) 'totalIncome': totalIncome,
      if (technicalServiceFeeRate != null) 'technicalServiceFeeRate': technicalServiceFeeRate,
      if (technicalServiceFee != null) 'technicalServiceFee': technicalServiceFee,
      if (merchantMarketingFee != null) 'merchantMarketingFee': merchantMarketingFee,
      if (otherAdjustments != null) 'otherAdjustments': otherAdjustments,
      if (packingFee != null) 'packingFee': packingFee,
      if (deliveryFee != null) 'deliveryFee': deliveryFee,
      if (settlementPrice != null) 'settlementPrice': settlementPrice,
    };
  }
}

class CouponReconLogConnection {
  const CouponReconLogConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<CouponReconLogEdge>? edges;
  final List<CouponReconLog?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory CouponReconLogConnection.fromJson(Map<String, dynamic> json) {
    return CouponReconLogConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'CouponReconLogConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<CouponReconLogEdge>(json['edges'], 'CouponReconLogConnection.edges', (item, itemPath) => CouponReconLogEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<CouponReconLog?>(json['nodes'], 'CouponReconLogConnection.nodes', (item, itemPath) => item == null ? null : CouponReconLog.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'CouponReconLogConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class CouponReconLogDto {
  const CouponReconLogDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.uId,
    required this.accountName,
    required this.verificationStatus,
    required this.billingPaymentNumber,
    required this.billingPaymentStatus,
    required this.businessType,
    required this.couponNumber,
    required this.orderTime,
    this.verificationTime,
    required this.postingTime,
    required this.groupIdOrVoucherId,
    required this.packageName,
    required this.consumptionStoreId,
    required this.consumptionStoreName,
    required this.orderType,
    required this.totalIncome,
    required this.technicalServiceFeeRate,
    required this.technicalServiceFee,
    required this.merchantMarketingFee,
    required this.otherAdjustments,
    required this.packingFee,
    required this.deliveryFee,
    required this.settlementPrice,
    required this.remarks,
    required this.billingCycle,
    required this.billingPeriodIdentifier,
    required this.batchId,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String uId;
  final String accountName;
  final CouponVerificationStatusEnum verificationStatus;
  final String billingPaymentNumber;
  final String billingPaymentStatus;
  final String businessType;
  final String couponNumber;
  final DateTime orderTime;
  final DateTime? verificationTime;
  final DateTime postingTime;
  final String groupIdOrVoucherId;
  final String packageName;
  final String consumptionStoreId;
  final String consumptionStoreName;
  final String orderType;
  final String totalIncome;
  final String technicalServiceFeeRate;
  final String technicalServiceFee;
  final String merchantMarketingFee;
  final String otherAdjustments;
  final String packingFee;
  final String deliveryFee;
  final String settlementPrice;
  final String remarks;
  final String billingCycle;
  final String billingPeriodIdentifier;
  final String batchId;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'uId': 'uId',
    'accountName': 'accountName',
    'verificationStatus': 'verificationStatus',
    'billingPaymentNumber': 'billingPaymentNumber',
    'billingPaymentStatus': 'billingPaymentStatus',
    'businessType': 'businessType',
    'couponNumber': 'couponNumber',
    'orderTime': 'orderTime',
    'verificationTime': 'verificationTime',
    'postingTime': 'postingTime',
    'groupIdOrVoucherId': 'groupIdOrVoucherId',
    'packageName': 'packageName',
    'consumptionStoreId': 'consumptionStoreId',
    'consumptionStoreName': 'consumptionStoreName',
    'orderType': 'orderType',
    'totalIncome': 'totalIncome',
    'technicalServiceFeeRate': 'technicalServiceFeeRate',
    'technicalServiceFee': 'technicalServiceFee',
    'merchantMarketingFee': 'merchantMarketingFee',
    'otherAdjustments': 'otherAdjustments',
    'packingFee': 'packingFee',
    'deliveryFee': 'deliveryFee',
    'settlementPrice': 'settlementPrice',
    'remarks': 'remarks',
    'billingCycle': 'billingCycle',
    'billingPeriodIdentifier': 'billingPeriodIdentifier',
    'batchId': 'batchId',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory CouponReconLogDto.fromJson(Map<String, dynamic> json) {
    return CouponReconLogDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'CouponReconLogDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'CouponReconLogDto.id'),
      uId: tkwfDecodeString(json['uId'], 'CouponReconLogDto.uId'),
      accountName: tkwfDecodeString(json['accountName'], 'CouponReconLogDto.accountName'),
      verificationStatus: CouponVerificationStatusEnum.fromWire(tkwfDecodeString(json['verificationStatus'], 'CouponReconLogDto.verificationStatus')),
      billingPaymentNumber: tkwfDecodeString(json['billingPaymentNumber'], 'CouponReconLogDto.billingPaymentNumber'),
      billingPaymentStatus: tkwfDecodeString(json['billingPaymentStatus'], 'CouponReconLogDto.billingPaymentStatus'),
      businessType: tkwfDecodeString(json['businessType'], 'CouponReconLogDto.businessType'),
      couponNumber: tkwfDecodeString(json['couponNumber'], 'CouponReconLogDto.couponNumber'),
      orderTime: tkwfDecodeDateTime(json['orderTime'], 'CouponReconLogDto.orderTime'),
      verificationTime: json['verificationTime'] == null ? null : tkwfDecodeDateTime(json['verificationTime'], 'CouponReconLogDto.verificationTime'),
      postingTime: tkwfDecodeDateTime(json['postingTime'], 'CouponReconLogDto.postingTime'),
      groupIdOrVoucherId: tkwfDecodeString(json['groupIdOrVoucherId'], 'CouponReconLogDto.groupIdOrVoucherId'),
      packageName: tkwfDecodeString(json['packageName'], 'CouponReconLogDto.packageName'),
      consumptionStoreId: tkwfDecodeString(json['consumptionStoreId'], 'CouponReconLogDto.consumptionStoreId'),
      consumptionStoreName: tkwfDecodeString(json['consumptionStoreName'], 'CouponReconLogDto.consumptionStoreName'),
      orderType: tkwfDecodeString(json['orderType'], 'CouponReconLogDto.orderType'),
      totalIncome: tkwfDecodeDecimal(json['totalIncome'], 'CouponReconLogDto.totalIncome'),
      technicalServiceFeeRate: tkwfDecodeDecimal(json['technicalServiceFeeRate'], 'CouponReconLogDto.technicalServiceFeeRate'),
      technicalServiceFee: tkwfDecodeDecimal(json['technicalServiceFee'], 'CouponReconLogDto.technicalServiceFee'),
      merchantMarketingFee: tkwfDecodeDecimal(json['merchantMarketingFee'], 'CouponReconLogDto.merchantMarketingFee'),
      otherAdjustments: tkwfDecodeDecimal(json['otherAdjustments'], 'CouponReconLogDto.otherAdjustments'),
      packingFee: tkwfDecodeDecimal(json['packingFee'], 'CouponReconLogDto.packingFee'),
      deliveryFee: tkwfDecodeDecimal(json['deliveryFee'], 'CouponReconLogDto.deliveryFee'),
      settlementPrice: tkwfDecodeDecimal(json['settlementPrice'], 'CouponReconLogDto.settlementPrice'),
      remarks: tkwfDecodeString(json['remarks'], 'CouponReconLogDto.remarks'),
      billingCycle: tkwfDecodeString(json['billingCycle'], 'CouponReconLogDto.billingCycle'),
      billingPeriodIdentifier: tkwfDecodeString(json['billingPeriodIdentifier'], 'CouponReconLogDto.billingPeriodIdentifier'),
      batchId: tkwfDecodeString(json['batchId'], 'CouponReconLogDto.batchId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'CouponReconLogDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'CouponReconLogDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'CouponReconLogDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'uId': uId,
      'accountName': accountName,
      'verificationStatus': verificationStatus.toJson(),
      'billingPaymentNumber': billingPaymentNumber,
      'billingPaymentStatus': billingPaymentStatus,
      'businessType': businessType,
      'couponNumber': couponNumber,
      'orderTime': tkwfEncodeDateTime(orderTime),
      if (verificationTime != null) 'verificationTime': tkwfEncodeDateTime(verificationTime!),
      'postingTime': tkwfEncodeDateTime(postingTime),
      'groupIdOrVoucherId': groupIdOrVoucherId,
      'packageName': packageName,
      'consumptionStoreId': consumptionStoreId,
      'consumptionStoreName': consumptionStoreName,
      'orderType': orderType,
      'totalIncome': totalIncome,
      'technicalServiceFeeRate': technicalServiceFeeRate,
      'technicalServiceFee': technicalServiceFee,
      'merchantMarketingFee': merchantMarketingFee,
      'otherAdjustments': otherAdjustments,
      'packingFee': packingFee,
      'deliveryFee': deliveryFee,
      'settlementPrice': settlementPrice,
      'remarks': remarks,
      'billingCycle': billingCycle,
      'billingPeriodIdentifier': billingPeriodIdentifier,
      'batchId': batchId,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class CouponReconLogEdge {
  const CouponReconLogEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final CouponReconLog? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory CouponReconLogEdge.fromJson(Map<String, dynamic> json) {
    return CouponReconLogEdge(
      cursor: tkwfDecodeString(json['cursor'], 'CouponReconLogEdge.cursor'),
      node: json['node'] == null ? null : CouponReconLog.fromJson(tkwfDecodeMap(json['node'], 'CouponReconLogEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class CouponReconLogFilterInput {
  const CouponReconLogFilterInput({
    this.and,
    this.or,
    this.id,
    this.uId,
    this.accountName,
    this.verificationStatus,
    this.billingPaymentNumber,
    this.billingPaymentStatus,
    this.businessType,
    this.couponNumber,
    this.orderTime,
    this.verificationTime,
    this.postingTime,
    this.groupIdOrVoucherId,
    this.packageName,
    this.consumptionStoreId,
    this.consumptionStoreName,
    this.orderType,
    this.totalIncome,
    this.technicalServiceFeeRate,
    this.technicalServiceFee,
    this.merchantMarketingFee,
    this.otherAdjustments,
    this.packingFee,
    this.deliveryFee,
    this.settlementPrice,
    this.remarks,
    this.billingCycle,
    this.billingPeriodIdentifier,
    this.batchId,
    this.createTime,
    this.updateTime,
    this.isDeleted,
    this.isFromPersistentSource,
  });

  final List<CouponReconLogFilterInput>? and;
  final List<CouponReconLogFilterInput>? or;
  final LongOperationFilterInput? id;
  final StringOperationFilterInput? uId;
  final StringOperationFilterInput? accountName;
  final CouponVerificationStatusEnumOperationFilterInput? verificationStatus;
  final StringOperationFilterInput? billingPaymentNumber;
  final StringOperationFilterInput? billingPaymentStatus;
  final StringOperationFilterInput? businessType;
  final StringOperationFilterInput? couponNumber;
  final DateTimeOperationFilterInput? orderTime;
  final DateTimeOperationFilterInput? verificationTime;
  final DateTimeOperationFilterInput? postingTime;
  final StringOperationFilterInput? groupIdOrVoucherId;
  final StringOperationFilterInput? packageName;
  final StringOperationFilterInput? consumptionStoreId;
  final StringOperationFilterInput? consumptionStoreName;
  final StringOperationFilterInput? orderType;
  final DecimalOperationFilterInput? totalIncome;
  final DecimalOperationFilterInput? technicalServiceFeeRate;
  final DecimalOperationFilterInput? technicalServiceFee;
  final DecimalOperationFilterInput? merchantMarketingFee;
  final DecimalOperationFilterInput? otherAdjustments;
  final DecimalOperationFilterInput? packingFee;
  final DecimalOperationFilterInput? deliveryFee;
  final DecimalOperationFilterInput? settlementPrice;
  final StringOperationFilterInput? remarks;
  final StringOperationFilterInput? billingCycle;
  final StringOperationFilterInput? billingPeriodIdentifier;
  final StringOperationFilterInput? batchId;
  final DateTimeOperationFilterInput? createTime;
  final DateTimeOperationFilterInput? updateTime;
  final BooleanOperationFilterInput? isDeleted;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'uId': 'uId',
    'accountName': 'accountName',
    'verificationStatus': 'verificationStatus',
    'billingPaymentNumber': 'billingPaymentNumber',
    'billingPaymentStatus': 'billingPaymentStatus',
    'businessType': 'businessType',
    'couponNumber': 'couponNumber',
    'orderTime': 'orderTime',
    'verificationTime': 'verificationTime',
    'postingTime': 'postingTime',
    'groupIdOrVoucherId': 'groupIdOrVoucherId',
    'packageName': 'packageName',
    'consumptionStoreId': 'consumptionStoreId',
    'consumptionStoreName': 'consumptionStoreName',
    'orderType': 'orderType',
    'totalIncome': 'totalIncome',
    'technicalServiceFeeRate': 'technicalServiceFeeRate',
    'technicalServiceFee': 'technicalServiceFee',
    'merchantMarketingFee': 'merchantMarketingFee',
    'otherAdjustments': 'otherAdjustments',
    'packingFee': 'packingFee',
    'deliveryFee': 'deliveryFee',
    'settlementPrice': 'settlementPrice',
    'remarks': 'remarks',
    'billingCycle': 'billingCycle',
    'billingPeriodIdentifier': 'billingPeriodIdentifier',
    'batchId': 'batchId',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory CouponReconLogFilterInput.fromJson(Map<String, dynamic> json) {
    return CouponReconLogFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<CouponReconLogFilterInput>(json['and'], 'CouponReconLogFilterInput.and', (item, itemPath) => CouponReconLogFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<CouponReconLogFilterInput>(json['or'], 'CouponReconLogFilterInput.or', (item, itemPath) => CouponReconLogFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'CouponReconLogFilterInput.id')),
      uId: json['uId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['uId'], 'CouponReconLogFilterInput.uId')),
      accountName: json['accountName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['accountName'], 'CouponReconLogFilterInput.accountName')),
      verificationStatus: json['verificationStatus'] == null ? null : CouponVerificationStatusEnumOperationFilterInput.fromJson(tkwfDecodeMap(json['verificationStatus'], 'CouponReconLogFilterInput.verificationStatus')),
      billingPaymentNumber: json['billingPaymentNumber'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['billingPaymentNumber'], 'CouponReconLogFilterInput.billingPaymentNumber')),
      billingPaymentStatus: json['billingPaymentStatus'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['billingPaymentStatus'], 'CouponReconLogFilterInput.billingPaymentStatus')),
      businessType: json['businessType'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['businessType'], 'CouponReconLogFilterInput.businessType')),
      couponNumber: json['couponNumber'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['couponNumber'], 'CouponReconLogFilterInput.couponNumber')),
      orderTime: json['orderTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['orderTime'], 'CouponReconLogFilterInput.orderTime')),
      verificationTime: json['verificationTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['verificationTime'], 'CouponReconLogFilterInput.verificationTime')),
      postingTime: json['postingTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['postingTime'], 'CouponReconLogFilterInput.postingTime')),
      groupIdOrVoucherId: json['groupIdOrVoucherId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['groupIdOrVoucherId'], 'CouponReconLogFilterInput.groupIdOrVoucherId')),
      packageName: json['packageName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['packageName'], 'CouponReconLogFilterInput.packageName')),
      consumptionStoreId: json['consumptionStoreId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['consumptionStoreId'], 'CouponReconLogFilterInput.consumptionStoreId')),
      consumptionStoreName: json['consumptionStoreName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['consumptionStoreName'], 'CouponReconLogFilterInput.consumptionStoreName')),
      orderType: json['orderType'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['orderType'], 'CouponReconLogFilterInput.orderType')),
      totalIncome: json['totalIncome'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['totalIncome'], 'CouponReconLogFilterInput.totalIncome')),
      technicalServiceFeeRate: json['technicalServiceFeeRate'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['technicalServiceFeeRate'], 'CouponReconLogFilterInput.technicalServiceFeeRate')),
      technicalServiceFee: json['technicalServiceFee'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['technicalServiceFee'], 'CouponReconLogFilterInput.technicalServiceFee')),
      merchantMarketingFee: json['merchantMarketingFee'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['merchantMarketingFee'], 'CouponReconLogFilterInput.merchantMarketingFee')),
      otherAdjustments: json['otherAdjustments'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['otherAdjustments'], 'CouponReconLogFilterInput.otherAdjustments')),
      packingFee: json['packingFee'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['packingFee'], 'CouponReconLogFilterInput.packingFee')),
      deliveryFee: json['deliveryFee'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['deliveryFee'], 'CouponReconLogFilterInput.deliveryFee')),
      settlementPrice: json['settlementPrice'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['settlementPrice'], 'CouponReconLogFilterInput.settlementPrice')),
      remarks: json['remarks'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['remarks'], 'CouponReconLogFilterInput.remarks')),
      billingCycle: json['billingCycle'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['billingCycle'], 'CouponReconLogFilterInput.billingCycle')),
      billingPeriodIdentifier: json['billingPeriodIdentifier'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['billingPeriodIdentifier'], 'CouponReconLogFilterInput.billingPeriodIdentifier')),
      batchId: json['batchId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['batchId'], 'CouponReconLogFilterInput.batchId')),
      createTime: json['createTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['createTime'], 'CouponReconLogFilterInput.createTime')),
      updateTime: json['updateTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['updateTime'], 'CouponReconLogFilterInput.updateTime')),
      isDeleted: json['isDeleted'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isDeleted'], 'CouponReconLogFilterInput.isDeleted')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'CouponReconLogFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (uId != null) 'uId': uId!.toJson(),
      if (accountName != null) 'accountName': accountName!.toJson(),
      if (verificationStatus != null) 'verificationStatus': verificationStatus!.toJson(),
      if (billingPaymentNumber != null) 'billingPaymentNumber': billingPaymentNumber!.toJson(),
      if (billingPaymentStatus != null) 'billingPaymentStatus': billingPaymentStatus!.toJson(),
      if (businessType != null) 'businessType': businessType!.toJson(),
      if (couponNumber != null) 'couponNumber': couponNumber!.toJson(),
      if (orderTime != null) 'orderTime': orderTime!.toJson(),
      if (verificationTime != null) 'verificationTime': verificationTime!.toJson(),
      if (postingTime != null) 'postingTime': postingTime!.toJson(),
      if (groupIdOrVoucherId != null) 'groupIdOrVoucherId': groupIdOrVoucherId!.toJson(),
      if (packageName != null) 'packageName': packageName!.toJson(),
      if (consumptionStoreId != null) 'consumptionStoreId': consumptionStoreId!.toJson(),
      if (consumptionStoreName != null) 'consumptionStoreName': consumptionStoreName!.toJson(),
      if (orderType != null) 'orderType': orderType!.toJson(),
      if (totalIncome != null) 'totalIncome': totalIncome!.toJson(),
      if (technicalServiceFeeRate != null) 'technicalServiceFeeRate': technicalServiceFeeRate!.toJson(),
      if (technicalServiceFee != null) 'technicalServiceFee': technicalServiceFee!.toJson(),
      if (merchantMarketingFee != null) 'merchantMarketingFee': merchantMarketingFee!.toJson(),
      if (otherAdjustments != null) 'otherAdjustments': otherAdjustments!.toJson(),
      if (packingFee != null) 'packingFee': packingFee!.toJson(),
      if (deliveryFee != null) 'deliveryFee': deliveryFee!.toJson(),
      if (settlementPrice != null) 'settlementPrice': settlementPrice!.toJson(),
      if (remarks != null) 'remarks': remarks!.toJson(),
      if (billingCycle != null) 'billingCycle': billingCycle!.toJson(),
      if (billingPeriodIdentifier != null) 'billingPeriodIdentifier': billingPeriodIdentifier!.toJson(),
      if (batchId != null) 'batchId': batchId!.toJson(),
      if (createTime != null) 'createTime': createTime!.toJson(),
      if (updateTime != null) 'updateTime': updateTime!.toJson(),
      if (isDeleted != null) 'isDeleted': isDeleted!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class CouponReconLogInput {
  const CouponReconLogInput({
    required this.id,
    required this.uId,
    required this.accountName,
    required this.verificationStatus,
    required this.billingPaymentNumber,
    required this.billingPaymentStatus,
    required this.businessType,
    required this.couponNumber,
    required this.orderTime,
    this.verificationTime,
    required this.postingTime,
    required this.groupIdOrVoucherId,
    required this.packageName,
    required this.consumptionStoreId,
    required this.consumptionStoreName,
    required this.orderType,
    required this.totalIncome,
    required this.technicalServiceFeeRate,
    required this.technicalServiceFee,
    required this.merchantMarketingFee,
    required this.otherAdjustments,
    required this.packingFee,
    required this.deliveryFee,
    required this.settlementPrice,
    required this.remarks,
    required this.billingCycle,
    required this.billingPeriodIdentifier,
    required this.batchId,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
    this.couponReconRecord,
    required this.isFromPersistentSource,
  });

  final int id;
  final String uId;
  final String accountName;
  final CouponVerificationStatusEnum verificationStatus;
  final String billingPaymentNumber;
  final String billingPaymentStatus;
  final String businessType;
  final String couponNumber;
  final DateTime orderTime;
  final DateTime? verificationTime;
  final DateTime postingTime;
  final String groupIdOrVoucherId;
  final String packageName;
  final String consumptionStoreId;
  final String consumptionStoreName;
  final String orderType;
  final String totalIncome;
  final String technicalServiceFeeRate;
  final String technicalServiceFee;
  final String merchantMarketingFee;
  final String otherAdjustments;
  final String packingFee;
  final String deliveryFee;
  final String settlementPrice;
  final String remarks;
  final String billingCycle;
  final String billingPeriodIdentifier;
  final String batchId;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;
  final CouponReconRecordInput? couponReconRecord;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'accountName': 'accountName',
    'verificationStatus': 'verificationStatus',
    'billingPaymentNumber': 'billingPaymentNumber',
    'billingPaymentStatus': 'billingPaymentStatus',
    'businessType': 'businessType',
    'couponNumber': 'couponNumber',
    'orderTime': 'orderTime',
    'verificationTime': 'verificationTime',
    'postingTime': 'postingTime',
    'groupIdOrVoucherId': 'groupIdOrVoucherId',
    'packageName': 'packageName',
    'consumptionStoreId': 'consumptionStoreId',
    'consumptionStoreName': 'consumptionStoreName',
    'orderType': 'orderType',
    'totalIncome': 'totalIncome',
    'technicalServiceFeeRate': 'technicalServiceFeeRate',
    'technicalServiceFee': 'technicalServiceFee',
    'merchantMarketingFee': 'merchantMarketingFee',
    'otherAdjustments': 'otherAdjustments',
    'packingFee': 'packingFee',
    'deliveryFee': 'deliveryFee',
    'settlementPrice': 'settlementPrice',
    'remarks': 'remarks',
    'billingCycle': 'billingCycle',
    'billingPeriodIdentifier': 'billingPeriodIdentifier',
    'batchId': 'batchId',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'couponReconRecord': 'couponReconRecord',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory CouponReconLogInput.fromJson(Map<String, dynamic> json) {
    return CouponReconLogInput(
      id: tkwfDecodeInt(json['id'], 'CouponReconLogInput.id'),
      uId: tkwfDecodeString(json['uId'], 'CouponReconLogInput.uId'),
      accountName: tkwfDecodeString(json['accountName'], 'CouponReconLogInput.accountName'),
      verificationStatus: CouponVerificationStatusEnum.fromWire(tkwfDecodeString(json['verificationStatus'], 'CouponReconLogInput.verificationStatus')),
      billingPaymentNumber: tkwfDecodeString(json['billingPaymentNumber'], 'CouponReconLogInput.billingPaymentNumber'),
      billingPaymentStatus: tkwfDecodeString(json['billingPaymentStatus'], 'CouponReconLogInput.billingPaymentStatus'),
      businessType: tkwfDecodeString(json['businessType'], 'CouponReconLogInput.businessType'),
      couponNumber: tkwfDecodeString(json['couponNumber'], 'CouponReconLogInput.couponNumber'),
      orderTime: tkwfDecodeDateTime(json['orderTime'], 'CouponReconLogInput.orderTime'),
      verificationTime: json['verificationTime'] == null ? null : tkwfDecodeDateTime(json['verificationTime'], 'CouponReconLogInput.verificationTime'),
      postingTime: tkwfDecodeDateTime(json['postingTime'], 'CouponReconLogInput.postingTime'),
      groupIdOrVoucherId: tkwfDecodeString(json['groupIdOrVoucherId'], 'CouponReconLogInput.groupIdOrVoucherId'),
      packageName: tkwfDecodeString(json['packageName'], 'CouponReconLogInput.packageName'),
      consumptionStoreId: tkwfDecodeString(json['consumptionStoreId'], 'CouponReconLogInput.consumptionStoreId'),
      consumptionStoreName: tkwfDecodeString(json['consumptionStoreName'], 'CouponReconLogInput.consumptionStoreName'),
      orderType: tkwfDecodeString(json['orderType'], 'CouponReconLogInput.orderType'),
      totalIncome: tkwfDecodeDecimal(json['totalIncome'], 'CouponReconLogInput.totalIncome'),
      technicalServiceFeeRate: tkwfDecodeDecimal(json['technicalServiceFeeRate'], 'CouponReconLogInput.technicalServiceFeeRate'),
      technicalServiceFee: tkwfDecodeDecimal(json['technicalServiceFee'], 'CouponReconLogInput.technicalServiceFee'),
      merchantMarketingFee: tkwfDecodeDecimal(json['merchantMarketingFee'], 'CouponReconLogInput.merchantMarketingFee'),
      otherAdjustments: tkwfDecodeDecimal(json['otherAdjustments'], 'CouponReconLogInput.otherAdjustments'),
      packingFee: tkwfDecodeDecimal(json['packingFee'], 'CouponReconLogInput.packingFee'),
      deliveryFee: tkwfDecodeDecimal(json['deliveryFee'], 'CouponReconLogInput.deliveryFee'),
      settlementPrice: tkwfDecodeDecimal(json['settlementPrice'], 'CouponReconLogInput.settlementPrice'),
      remarks: tkwfDecodeString(json['remarks'], 'CouponReconLogInput.remarks'),
      billingCycle: tkwfDecodeString(json['billingCycle'], 'CouponReconLogInput.billingCycle'),
      billingPeriodIdentifier: tkwfDecodeString(json['billingPeriodIdentifier'], 'CouponReconLogInput.billingPeriodIdentifier'),
      batchId: tkwfDecodeString(json['batchId'], 'CouponReconLogInput.batchId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'CouponReconLogInput.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'CouponReconLogInput.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'CouponReconLogInput.isDeleted'),
      couponReconRecord: json['couponReconRecord'] == null ? null : CouponReconRecordInput.fromJson(tkwfDecodeMap(json['couponReconRecord'], 'CouponReconLogInput.couponReconRecord')),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'CouponReconLogInput.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'uId': uId,
      'accountName': accountName,
      'verificationStatus': verificationStatus.toJson(),
      'billingPaymentNumber': billingPaymentNumber,
      'billingPaymentStatus': billingPaymentStatus,
      'businessType': businessType,
      'couponNumber': couponNumber,
      'orderTime': tkwfEncodeDateTime(orderTime),
      if (verificationTime != null) 'verificationTime': tkwfEncodeDateTime(verificationTime!),
      'postingTime': tkwfEncodeDateTime(postingTime),
      'groupIdOrVoucherId': groupIdOrVoucherId,
      'packageName': packageName,
      'consumptionStoreId': consumptionStoreId,
      'consumptionStoreName': consumptionStoreName,
      'orderType': orderType,
      'totalIncome': totalIncome,
      'technicalServiceFeeRate': technicalServiceFeeRate,
      'technicalServiceFee': technicalServiceFee,
      'merchantMarketingFee': merchantMarketingFee,
      'otherAdjustments': otherAdjustments,
      'packingFee': packingFee,
      'deliveryFee': deliveryFee,
      'settlementPrice': settlementPrice,
      'remarks': remarks,
      'billingCycle': billingCycle,
      'billingPeriodIdentifier': billingPeriodIdentifier,
      'batchId': batchId,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
      if (couponReconRecord != null) 'couponReconRecord': couponReconRecord!.toJson(),
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class CouponReconLogMaxFields {
  const CouponReconLogMaxFields({
    this.id,
    this.totalIncome,
    this.technicalServiceFeeRate,
    this.technicalServiceFee,
    this.merchantMarketingFee,
    this.otherAdjustments,
    this.packingFee,
    this.deliveryFee,
    this.settlementPrice,
  });

  final String? id;
  final String? totalIncome;
  final String? technicalServiceFeeRate;
  final String? technicalServiceFee;
  final String? merchantMarketingFee;
  final String? otherAdjustments;
  final String? packingFee;
  final String? deliveryFee;
  final String? settlementPrice;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalIncome': 'totalIncome',
    'technicalServiceFeeRate': 'technicalServiceFeeRate',
    'technicalServiceFee': 'technicalServiceFee',
    'merchantMarketingFee': 'merchantMarketingFee',
    'otherAdjustments': 'otherAdjustments',
    'packingFee': 'packingFee',
    'deliveryFee': 'deliveryFee',
    'settlementPrice': 'settlementPrice',
  };

  factory CouponReconLogMaxFields.fromJson(Map<String, dynamic> json) {
    return CouponReconLogMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'CouponReconLogMaxFields.id'),
      totalIncome: json['totalIncome'] == null ? null : tkwfDecodeDecimal(json['totalIncome'], 'CouponReconLogMaxFields.totalIncome'),
      technicalServiceFeeRate: json['technicalServiceFeeRate'] == null ? null : tkwfDecodeDecimal(json['technicalServiceFeeRate'], 'CouponReconLogMaxFields.technicalServiceFeeRate'),
      technicalServiceFee: json['technicalServiceFee'] == null ? null : tkwfDecodeDecimal(json['technicalServiceFee'], 'CouponReconLogMaxFields.technicalServiceFee'),
      merchantMarketingFee: json['merchantMarketingFee'] == null ? null : tkwfDecodeDecimal(json['merchantMarketingFee'], 'CouponReconLogMaxFields.merchantMarketingFee'),
      otherAdjustments: json['otherAdjustments'] == null ? null : tkwfDecodeDecimal(json['otherAdjustments'], 'CouponReconLogMaxFields.otherAdjustments'),
      packingFee: json['packingFee'] == null ? null : tkwfDecodeDecimal(json['packingFee'], 'CouponReconLogMaxFields.packingFee'),
      deliveryFee: json['deliveryFee'] == null ? null : tkwfDecodeDecimal(json['deliveryFee'], 'CouponReconLogMaxFields.deliveryFee'),
      settlementPrice: json['settlementPrice'] == null ? null : tkwfDecodeDecimal(json['settlementPrice'], 'CouponReconLogMaxFields.settlementPrice'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalIncome != null) 'totalIncome': totalIncome,
      if (technicalServiceFeeRate != null) 'technicalServiceFeeRate': technicalServiceFeeRate,
      if (technicalServiceFee != null) 'technicalServiceFee': technicalServiceFee,
      if (merchantMarketingFee != null) 'merchantMarketingFee': merchantMarketingFee,
      if (otherAdjustments != null) 'otherAdjustments': otherAdjustments,
      if (packingFee != null) 'packingFee': packingFee,
      if (deliveryFee != null) 'deliveryFee': deliveryFee,
      if (settlementPrice != null) 'settlementPrice': settlementPrice,
    };
  }
}

class CouponReconLogMinFields {
  const CouponReconLogMinFields({
    this.id,
    this.totalIncome,
    this.technicalServiceFeeRate,
    this.technicalServiceFee,
    this.merchantMarketingFee,
    this.otherAdjustments,
    this.packingFee,
    this.deliveryFee,
    this.settlementPrice,
  });

  final String? id;
  final String? totalIncome;
  final String? technicalServiceFeeRate;
  final String? technicalServiceFee;
  final String? merchantMarketingFee;
  final String? otherAdjustments;
  final String? packingFee;
  final String? deliveryFee;
  final String? settlementPrice;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalIncome': 'totalIncome',
    'technicalServiceFeeRate': 'technicalServiceFeeRate',
    'technicalServiceFee': 'technicalServiceFee',
    'merchantMarketingFee': 'merchantMarketingFee',
    'otherAdjustments': 'otherAdjustments',
    'packingFee': 'packingFee',
    'deliveryFee': 'deliveryFee',
    'settlementPrice': 'settlementPrice',
  };

  factory CouponReconLogMinFields.fromJson(Map<String, dynamic> json) {
    return CouponReconLogMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'CouponReconLogMinFields.id'),
      totalIncome: json['totalIncome'] == null ? null : tkwfDecodeDecimal(json['totalIncome'], 'CouponReconLogMinFields.totalIncome'),
      technicalServiceFeeRate: json['technicalServiceFeeRate'] == null ? null : tkwfDecodeDecimal(json['technicalServiceFeeRate'], 'CouponReconLogMinFields.technicalServiceFeeRate'),
      technicalServiceFee: json['technicalServiceFee'] == null ? null : tkwfDecodeDecimal(json['technicalServiceFee'], 'CouponReconLogMinFields.technicalServiceFee'),
      merchantMarketingFee: json['merchantMarketingFee'] == null ? null : tkwfDecodeDecimal(json['merchantMarketingFee'], 'CouponReconLogMinFields.merchantMarketingFee'),
      otherAdjustments: json['otherAdjustments'] == null ? null : tkwfDecodeDecimal(json['otherAdjustments'], 'CouponReconLogMinFields.otherAdjustments'),
      packingFee: json['packingFee'] == null ? null : tkwfDecodeDecimal(json['packingFee'], 'CouponReconLogMinFields.packingFee'),
      deliveryFee: json['deliveryFee'] == null ? null : tkwfDecodeDecimal(json['deliveryFee'], 'CouponReconLogMinFields.deliveryFee'),
      settlementPrice: json['settlementPrice'] == null ? null : tkwfDecodeDecimal(json['settlementPrice'], 'CouponReconLogMinFields.settlementPrice'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalIncome != null) 'totalIncome': totalIncome,
      if (technicalServiceFeeRate != null) 'technicalServiceFeeRate': technicalServiceFeeRate,
      if (technicalServiceFee != null) 'technicalServiceFee': technicalServiceFee,
      if (merchantMarketingFee != null) 'merchantMarketingFee': merchantMarketingFee,
      if (otherAdjustments != null) 'otherAdjustments': otherAdjustments,
      if (packingFee != null) 'packingFee': packingFee,
      if (deliveryFee != null) 'deliveryFee': deliveryFee,
      if (settlementPrice != null) 'settlementPrice': settlementPrice,
    };
  }
}

class CouponReconLogSortInput {
  const CouponReconLogSortInput({
    this.id,
    this.uId,
    this.accountName,
    this.verificationStatus,
    this.billingPaymentNumber,
    this.billingPaymentStatus,
    this.businessType,
    this.couponNumber,
    this.orderTime,
    this.verificationTime,
    this.postingTime,
    this.groupIdOrVoucherId,
    this.packageName,
    this.consumptionStoreId,
    this.consumptionStoreName,
    this.orderType,
    this.totalIncome,
    this.technicalServiceFeeRate,
    this.technicalServiceFee,
    this.merchantMarketingFee,
    this.otherAdjustments,
    this.packingFee,
    this.deliveryFee,
    this.settlementPrice,
    this.remarks,
    this.billingCycle,
    this.billingPeriodIdentifier,
    this.batchId,
    this.createTime,
    this.updateTime,
    this.isDeleted,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? uId;
  final SortEnumType? accountName;
  final SortEnumType? verificationStatus;
  final SortEnumType? billingPaymentNumber;
  final SortEnumType? billingPaymentStatus;
  final SortEnumType? businessType;
  final SortEnumType? couponNumber;
  final SortEnumType? orderTime;
  final SortEnumType? verificationTime;
  final SortEnumType? postingTime;
  final SortEnumType? groupIdOrVoucherId;
  final SortEnumType? packageName;
  final SortEnumType? consumptionStoreId;
  final SortEnumType? consumptionStoreName;
  final SortEnumType? orderType;
  final SortEnumType? totalIncome;
  final SortEnumType? technicalServiceFeeRate;
  final SortEnumType? technicalServiceFee;
  final SortEnumType? merchantMarketingFee;
  final SortEnumType? otherAdjustments;
  final SortEnumType? packingFee;
  final SortEnumType? deliveryFee;
  final SortEnumType? settlementPrice;
  final SortEnumType? remarks;
  final SortEnumType? billingCycle;
  final SortEnumType? billingPeriodIdentifier;
  final SortEnumType? batchId;
  final SortEnumType? createTime;
  final SortEnumType? updateTime;
  final SortEnumType? isDeleted;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'accountName': 'accountName',
    'verificationStatus': 'verificationStatus',
    'billingPaymentNumber': 'billingPaymentNumber',
    'billingPaymentStatus': 'billingPaymentStatus',
    'businessType': 'businessType',
    'couponNumber': 'couponNumber',
    'orderTime': 'orderTime',
    'verificationTime': 'verificationTime',
    'postingTime': 'postingTime',
    'groupIdOrVoucherId': 'groupIdOrVoucherId',
    'packageName': 'packageName',
    'consumptionStoreId': 'consumptionStoreId',
    'consumptionStoreName': 'consumptionStoreName',
    'orderType': 'orderType',
    'totalIncome': 'totalIncome',
    'technicalServiceFeeRate': 'technicalServiceFeeRate',
    'technicalServiceFee': 'technicalServiceFee',
    'merchantMarketingFee': 'merchantMarketingFee',
    'otherAdjustments': 'otherAdjustments',
    'packingFee': 'packingFee',
    'deliveryFee': 'deliveryFee',
    'settlementPrice': 'settlementPrice',
    'remarks': 'remarks',
    'billingCycle': 'billingCycle',
    'billingPeriodIdentifier': 'billingPeriodIdentifier',
    'batchId': 'batchId',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory CouponReconLogSortInput.fromJson(Map<String, dynamic> json) {
    return CouponReconLogSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'CouponReconLogSortInput.id')),
      uId: json['uId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['uId'], 'CouponReconLogSortInput.uId')),
      accountName: json['accountName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['accountName'], 'CouponReconLogSortInput.accountName')),
      verificationStatus: json['verificationStatus'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['verificationStatus'], 'CouponReconLogSortInput.verificationStatus')),
      billingPaymentNumber: json['billingPaymentNumber'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['billingPaymentNumber'], 'CouponReconLogSortInput.billingPaymentNumber')),
      billingPaymentStatus: json['billingPaymentStatus'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['billingPaymentStatus'], 'CouponReconLogSortInput.billingPaymentStatus')),
      businessType: json['businessType'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['businessType'], 'CouponReconLogSortInput.businessType')),
      couponNumber: json['couponNumber'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['couponNumber'], 'CouponReconLogSortInput.couponNumber')),
      orderTime: json['orderTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['orderTime'], 'CouponReconLogSortInput.orderTime')),
      verificationTime: json['verificationTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['verificationTime'], 'CouponReconLogSortInput.verificationTime')),
      postingTime: json['postingTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['postingTime'], 'CouponReconLogSortInput.postingTime')),
      groupIdOrVoucherId: json['groupIdOrVoucherId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['groupIdOrVoucherId'], 'CouponReconLogSortInput.groupIdOrVoucherId')),
      packageName: json['packageName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['packageName'], 'CouponReconLogSortInput.packageName')),
      consumptionStoreId: json['consumptionStoreId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['consumptionStoreId'], 'CouponReconLogSortInput.consumptionStoreId')),
      consumptionStoreName: json['consumptionStoreName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['consumptionStoreName'], 'CouponReconLogSortInput.consumptionStoreName')),
      orderType: json['orderType'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['orderType'], 'CouponReconLogSortInput.orderType')),
      totalIncome: json['totalIncome'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['totalIncome'], 'CouponReconLogSortInput.totalIncome')),
      technicalServiceFeeRate: json['technicalServiceFeeRate'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['technicalServiceFeeRate'], 'CouponReconLogSortInput.technicalServiceFeeRate')),
      technicalServiceFee: json['technicalServiceFee'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['technicalServiceFee'], 'CouponReconLogSortInput.technicalServiceFee')),
      merchantMarketingFee: json['merchantMarketingFee'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['merchantMarketingFee'], 'CouponReconLogSortInput.merchantMarketingFee')),
      otherAdjustments: json['otherAdjustments'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['otherAdjustments'], 'CouponReconLogSortInput.otherAdjustments')),
      packingFee: json['packingFee'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['packingFee'], 'CouponReconLogSortInput.packingFee')),
      deliveryFee: json['deliveryFee'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['deliveryFee'], 'CouponReconLogSortInput.deliveryFee')),
      settlementPrice: json['settlementPrice'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['settlementPrice'], 'CouponReconLogSortInput.settlementPrice')),
      remarks: json['remarks'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['remarks'], 'CouponReconLogSortInput.remarks')),
      billingCycle: json['billingCycle'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['billingCycle'], 'CouponReconLogSortInput.billingCycle')),
      billingPeriodIdentifier: json['billingPeriodIdentifier'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['billingPeriodIdentifier'], 'CouponReconLogSortInput.billingPeriodIdentifier')),
      batchId: json['batchId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['batchId'], 'CouponReconLogSortInput.batchId')),
      createTime: json['createTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['createTime'], 'CouponReconLogSortInput.createTime')),
      updateTime: json['updateTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['updateTime'], 'CouponReconLogSortInput.updateTime')),
      isDeleted: json['isDeleted'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isDeleted'], 'CouponReconLogSortInput.isDeleted')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'CouponReconLogSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (uId != null) 'uId': uId!.toJson(),
      if (accountName != null) 'accountName': accountName!.toJson(),
      if (verificationStatus != null) 'verificationStatus': verificationStatus!.toJson(),
      if (billingPaymentNumber != null) 'billingPaymentNumber': billingPaymentNumber!.toJson(),
      if (billingPaymentStatus != null) 'billingPaymentStatus': billingPaymentStatus!.toJson(),
      if (businessType != null) 'businessType': businessType!.toJson(),
      if (couponNumber != null) 'couponNumber': couponNumber!.toJson(),
      if (orderTime != null) 'orderTime': orderTime!.toJson(),
      if (verificationTime != null) 'verificationTime': verificationTime!.toJson(),
      if (postingTime != null) 'postingTime': postingTime!.toJson(),
      if (groupIdOrVoucherId != null) 'groupIdOrVoucherId': groupIdOrVoucherId!.toJson(),
      if (packageName != null) 'packageName': packageName!.toJson(),
      if (consumptionStoreId != null) 'consumptionStoreId': consumptionStoreId!.toJson(),
      if (consumptionStoreName != null) 'consumptionStoreName': consumptionStoreName!.toJson(),
      if (orderType != null) 'orderType': orderType!.toJson(),
      if (totalIncome != null) 'totalIncome': totalIncome!.toJson(),
      if (technicalServiceFeeRate != null) 'technicalServiceFeeRate': technicalServiceFeeRate!.toJson(),
      if (technicalServiceFee != null) 'technicalServiceFee': technicalServiceFee!.toJson(),
      if (merchantMarketingFee != null) 'merchantMarketingFee': merchantMarketingFee!.toJson(),
      if (otherAdjustments != null) 'otherAdjustments': otherAdjustments!.toJson(),
      if (packingFee != null) 'packingFee': packingFee!.toJson(),
      if (deliveryFee != null) 'deliveryFee': deliveryFee!.toJson(),
      if (settlementPrice != null) 'settlementPrice': settlementPrice!.toJson(),
      if (remarks != null) 'remarks': remarks!.toJson(),
      if (billingCycle != null) 'billingCycle': billingCycle!.toJson(),
      if (billingPeriodIdentifier != null) 'billingPeriodIdentifier': billingPeriodIdentifier!.toJson(),
      if (batchId != null) 'batchId': batchId!.toJson(),
      if (createTime != null) 'createTime': createTime!.toJson(),
      if (updateTime != null) 'updateTime': updateTime!.toJson(),
      if (isDeleted != null) 'isDeleted': isDeleted!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class CouponReconLogSumFields {
  const CouponReconLogSumFields({
    this.id,
    this.totalIncome,
    this.technicalServiceFeeRate,
    this.technicalServiceFee,
    this.merchantMarketingFee,
    this.otherAdjustments,
    this.packingFee,
    this.deliveryFee,
    this.settlementPrice,
  });

  final String? id;
  final String? totalIncome;
  final String? technicalServiceFeeRate;
  final String? technicalServiceFee;
  final String? merchantMarketingFee;
  final String? otherAdjustments;
  final String? packingFee;
  final String? deliveryFee;
  final String? settlementPrice;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalIncome': 'totalIncome',
    'technicalServiceFeeRate': 'technicalServiceFeeRate',
    'technicalServiceFee': 'technicalServiceFee',
    'merchantMarketingFee': 'merchantMarketingFee',
    'otherAdjustments': 'otherAdjustments',
    'packingFee': 'packingFee',
    'deliveryFee': 'deliveryFee',
    'settlementPrice': 'settlementPrice',
  };

  factory CouponReconLogSumFields.fromJson(Map<String, dynamic> json) {
    return CouponReconLogSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'CouponReconLogSumFields.id'),
      totalIncome: json['totalIncome'] == null ? null : tkwfDecodeDecimal(json['totalIncome'], 'CouponReconLogSumFields.totalIncome'),
      technicalServiceFeeRate: json['technicalServiceFeeRate'] == null ? null : tkwfDecodeDecimal(json['technicalServiceFeeRate'], 'CouponReconLogSumFields.technicalServiceFeeRate'),
      technicalServiceFee: json['technicalServiceFee'] == null ? null : tkwfDecodeDecimal(json['technicalServiceFee'], 'CouponReconLogSumFields.technicalServiceFee'),
      merchantMarketingFee: json['merchantMarketingFee'] == null ? null : tkwfDecodeDecimal(json['merchantMarketingFee'], 'CouponReconLogSumFields.merchantMarketingFee'),
      otherAdjustments: json['otherAdjustments'] == null ? null : tkwfDecodeDecimal(json['otherAdjustments'], 'CouponReconLogSumFields.otherAdjustments'),
      packingFee: json['packingFee'] == null ? null : tkwfDecodeDecimal(json['packingFee'], 'CouponReconLogSumFields.packingFee'),
      deliveryFee: json['deliveryFee'] == null ? null : tkwfDecodeDecimal(json['deliveryFee'], 'CouponReconLogSumFields.deliveryFee'),
      settlementPrice: json['settlementPrice'] == null ? null : tkwfDecodeDecimal(json['settlementPrice'], 'CouponReconLogSumFields.settlementPrice'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalIncome != null) 'totalIncome': totalIncome,
      if (technicalServiceFeeRate != null) 'technicalServiceFeeRate': technicalServiceFeeRate,
      if (technicalServiceFee != null) 'technicalServiceFee': technicalServiceFee,
      if (merchantMarketingFee != null) 'merchantMarketingFee': merchantMarketingFee,
      if (otherAdjustments != null) 'otherAdjustments': otherAdjustments,
      if (packingFee != null) 'packingFee': packingFee,
      if (deliveryFee != null) 'deliveryFee': deliveryFee,
      if (settlementPrice != null) 'settlementPrice': settlementPrice,
    };
  }
}

class CouponReconRecord {
  const CouponReconRecord({
    required this.id,
    required this.uId,
    required this.reconBatchNos,
    required this.matchedPaymentLogId,
    required this.matchType,
    required this.matchStatus,
    required this.reconStatus,
    required this.reconRiskLevel,
    required this.matchedPaymentBillNumber,
    required this.reconRemark,
    this.reconTime,
    required this.reviewer,
    this.reviewTime,
    required this.lastOperatorUid,
    required this.lastOperatorName,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
    this.couponReconLog,
    this.amountDifference,
    required this.matchedDisplay,
    required this.isFromPersistentSource,
  });

  final int id;
  final String uId;
  final String reconBatchNos;
  final int matchedPaymentLogId;
  final CouponMatchTypeEnum matchType;
  final CouponMatchStatusEnum matchStatus;
  final CouponReconStatusEnum reconStatus;
  final CouponReconRiskLevelEnum reconRiskLevel;
  final String matchedPaymentBillNumber;
  final String reconRemark;
  final DateTime? reconTime;
  final String reviewer;
  final DateTime? reviewTime;
  final String lastOperatorUid;
  final String lastOperatorName;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;
  final CouponReconLog? couponReconLog;
  final String? amountDifference;
  final String matchedDisplay;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'reconBatchNos': 'reconBatchNos',
    'matchedPaymentLogId': 'matchedPaymentLogId',
    'matchType': 'matchType',
    'matchStatus': 'matchStatus',
    'reconStatus': 'reconStatus',
    'reconRiskLevel': 'reconRiskLevel',
    'matchedPaymentBillNumber': 'matchedPaymentBillNumber',
    'reconRemark': 'reconRemark',
    'reconTime': 'reconTime',
    'reviewer': 'reviewer',
    'reviewTime': 'reviewTime',
    'lastOperatorUid': 'lastOperatorUid',
    'lastOperatorName': 'lastOperatorName',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'couponReconLog': 'couponReconLog',
    'amountDifference': 'amountDifference',
    'matchedDisplay': 'matchedDisplay',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory CouponReconRecord.fromJson(Map<String, dynamic> json) {
    return CouponReconRecord(
      id: tkwfDecodeInt(json['id'], 'CouponReconRecord.id'),
      uId: tkwfDecodeString(json['uId'], 'CouponReconRecord.uId'),
      reconBatchNos: tkwfDecodeString(json['reconBatchNos'], 'CouponReconRecord.reconBatchNos'),
      matchedPaymentLogId: tkwfDecodeInt(json['matchedPaymentLogId'], 'CouponReconRecord.matchedPaymentLogId'),
      matchType: CouponMatchTypeEnum.fromWire(tkwfDecodeString(json['matchType'], 'CouponReconRecord.matchType')),
      matchStatus: CouponMatchStatusEnum.fromWire(tkwfDecodeString(json['matchStatus'], 'CouponReconRecord.matchStatus')),
      reconStatus: CouponReconStatusEnum.fromWire(tkwfDecodeString(json['reconStatus'], 'CouponReconRecord.reconStatus')),
      reconRiskLevel: CouponReconRiskLevelEnum.fromWire(tkwfDecodeString(json['reconRiskLevel'], 'CouponReconRecord.reconRiskLevel')),
      matchedPaymentBillNumber: tkwfDecodeString(json['matchedPaymentBillNumber'], 'CouponReconRecord.matchedPaymentBillNumber'),
      reconRemark: tkwfDecodeString(json['reconRemark'], 'CouponReconRecord.reconRemark'),
      reconTime: json['reconTime'] == null ? null : tkwfDecodeDateTime(json['reconTime'], 'CouponReconRecord.reconTime'),
      reviewer: tkwfDecodeString(json['reviewer'], 'CouponReconRecord.reviewer'),
      reviewTime: json['reviewTime'] == null ? null : tkwfDecodeDateTime(json['reviewTime'], 'CouponReconRecord.reviewTime'),
      lastOperatorUid: tkwfDecodeString(json['lastOperatorUid'], 'CouponReconRecord.lastOperatorUid'),
      lastOperatorName: tkwfDecodeString(json['lastOperatorName'], 'CouponReconRecord.lastOperatorName'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'CouponReconRecord.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'CouponReconRecord.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'CouponReconRecord.isDeleted'),
      couponReconLog: json['couponReconLog'] == null ? null : CouponReconLog.fromJson(tkwfDecodeMap(json['couponReconLog'], 'CouponReconRecord.couponReconLog')),
      amountDifference: json['amountDifference'] == null ? null : tkwfDecodeDecimal(json['amountDifference'], 'CouponReconRecord.amountDifference'),
      matchedDisplay: tkwfDecodeString(json['matchedDisplay'], 'CouponReconRecord.matchedDisplay'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'CouponReconRecord.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'uId': uId,
      'reconBatchNos': reconBatchNos,
      'matchedPaymentLogId': matchedPaymentLogId,
      'matchType': matchType.toJson(),
      'matchStatus': matchStatus.toJson(),
      'reconStatus': reconStatus.toJson(),
      'reconRiskLevel': reconRiskLevel.toJson(),
      'matchedPaymentBillNumber': matchedPaymentBillNumber,
      'reconRemark': reconRemark,
      if (reconTime != null) 'reconTime': tkwfEncodeDateTime(reconTime!),
      'reviewer': reviewer,
      if (reviewTime != null) 'reviewTime': tkwfEncodeDateTime(reviewTime!),
      'lastOperatorUid': lastOperatorUid,
      'lastOperatorName': lastOperatorName,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
      if (couponReconLog != null) 'couponReconLog': couponReconLog!.toJson(),
      if (amountDifference != null) 'amountDifference': amountDifference,
      'matchedDisplay': matchedDisplay,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class CouponReconRecordAggregate {
  const CouponReconRecordAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final CouponReconRecordSumFields? sum;
  final CouponReconRecordAvgFields? avg;
  final CouponReconRecordMinFields? min;
  final CouponReconRecordMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory CouponReconRecordAggregate.fromJson(Map<String, dynamic> json) {
    return CouponReconRecordAggregate(
      count: tkwfDecodeInt(json['count'], 'CouponReconRecordAggregate.count'),
      sum: json['sum'] == null ? null : CouponReconRecordSumFields.fromJson(tkwfDecodeMap(json['sum'], 'CouponReconRecordAggregate.sum')),
      avg: json['avg'] == null ? null : CouponReconRecordAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'CouponReconRecordAggregate.avg')),
      min: json['min'] == null ? null : CouponReconRecordMinFields.fromJson(tkwfDecodeMap(json['min'], 'CouponReconRecordAggregate.min')),
      max: json['max'] == null ? null : CouponReconRecordMaxFields.fromJson(tkwfDecodeMap(json['max'], 'CouponReconRecordAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class CouponReconRecordAvgFields {
  const CouponReconRecordAvgFields({
    this.id,
    this.matchedPaymentLogId,
    this.amountDifference,
  });

  final String? id;
  final String? matchedPaymentLogId;
  final String? amountDifference;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'matchedPaymentLogId': 'matchedPaymentLogId',
    'amountDifference': 'amountDifference',
  };

  factory CouponReconRecordAvgFields.fromJson(Map<String, dynamic> json) {
    return CouponReconRecordAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'CouponReconRecordAvgFields.id'),
      matchedPaymentLogId: json['matchedPaymentLogId'] == null ? null : tkwfDecodeDecimal(json['matchedPaymentLogId'], 'CouponReconRecordAvgFields.matchedPaymentLogId'),
      amountDifference: json['amountDifference'] == null ? null : tkwfDecodeDecimal(json['amountDifference'], 'CouponReconRecordAvgFields.amountDifference'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (matchedPaymentLogId != null) 'matchedPaymentLogId': matchedPaymentLogId,
      if (amountDifference != null) 'amountDifference': amountDifference,
    };
  }
}

class CouponReconRecordConnection {
  const CouponReconRecordConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<CouponReconRecordEdge>? edges;
  final List<CouponReconRecord?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory CouponReconRecordConnection.fromJson(Map<String, dynamic> json) {
    return CouponReconRecordConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'CouponReconRecordConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<CouponReconRecordEdge>(json['edges'], 'CouponReconRecordConnection.edges', (item, itemPath) => CouponReconRecordEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<CouponReconRecord?>(json['nodes'], 'CouponReconRecordConnection.nodes', (item, itemPath) => item == null ? null : CouponReconRecord.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'CouponReconRecordConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class CouponReconRecordDto {
  const CouponReconRecordDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.uId,
    required this.reconBatchNos,
    required this.matchedPaymentLogId,
    required this.matchType,
    required this.matchStatus,
    required this.reconStatus,
    required this.reconRiskLevel,
    required this.matchedPaymentBillNumber,
    required this.reconRemark,
    this.reconTime,
    required this.reviewer,
    this.reviewTime,
    required this.lastOperatorUid,
    required this.lastOperatorName,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String uId;
  final String reconBatchNos;
  final int matchedPaymentLogId;
  final CouponMatchTypeEnum matchType;
  final CouponMatchStatusEnum matchStatus;
  final CouponReconStatusEnum reconStatus;
  final CouponReconRiskLevelEnum reconRiskLevel;
  final String matchedPaymentBillNumber;
  final String reconRemark;
  final DateTime? reconTime;
  final String reviewer;
  final DateTime? reviewTime;
  final String lastOperatorUid;
  final String lastOperatorName;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'uId': 'uId',
    'reconBatchNos': 'reconBatchNos',
    'matchedPaymentLogId': 'matchedPaymentLogId',
    'matchType': 'matchType',
    'matchStatus': 'matchStatus',
    'reconStatus': 'reconStatus',
    'reconRiskLevel': 'reconRiskLevel',
    'matchedPaymentBillNumber': 'matchedPaymentBillNumber',
    'reconRemark': 'reconRemark',
    'reconTime': 'reconTime',
    'reviewer': 'reviewer',
    'reviewTime': 'reviewTime',
    'lastOperatorUid': 'lastOperatorUid',
    'lastOperatorName': 'lastOperatorName',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory CouponReconRecordDto.fromJson(Map<String, dynamic> json) {
    return CouponReconRecordDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'CouponReconRecordDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'CouponReconRecordDto.id'),
      uId: tkwfDecodeString(json['uId'], 'CouponReconRecordDto.uId'),
      reconBatchNos: tkwfDecodeString(json['reconBatchNos'], 'CouponReconRecordDto.reconBatchNos'),
      matchedPaymentLogId: tkwfDecodeInt(json['matchedPaymentLogId'], 'CouponReconRecordDto.matchedPaymentLogId'),
      matchType: CouponMatchTypeEnum.fromWire(tkwfDecodeString(json['matchType'], 'CouponReconRecordDto.matchType')),
      matchStatus: CouponMatchStatusEnum.fromWire(tkwfDecodeString(json['matchStatus'], 'CouponReconRecordDto.matchStatus')),
      reconStatus: CouponReconStatusEnum.fromWire(tkwfDecodeString(json['reconStatus'], 'CouponReconRecordDto.reconStatus')),
      reconRiskLevel: CouponReconRiskLevelEnum.fromWire(tkwfDecodeString(json['reconRiskLevel'], 'CouponReconRecordDto.reconRiskLevel')),
      matchedPaymentBillNumber: tkwfDecodeString(json['matchedPaymentBillNumber'], 'CouponReconRecordDto.matchedPaymentBillNumber'),
      reconRemark: tkwfDecodeString(json['reconRemark'], 'CouponReconRecordDto.reconRemark'),
      reconTime: json['reconTime'] == null ? null : tkwfDecodeDateTime(json['reconTime'], 'CouponReconRecordDto.reconTime'),
      reviewer: tkwfDecodeString(json['reviewer'], 'CouponReconRecordDto.reviewer'),
      reviewTime: json['reviewTime'] == null ? null : tkwfDecodeDateTime(json['reviewTime'], 'CouponReconRecordDto.reviewTime'),
      lastOperatorUid: tkwfDecodeString(json['lastOperatorUid'], 'CouponReconRecordDto.lastOperatorUid'),
      lastOperatorName: tkwfDecodeString(json['lastOperatorName'], 'CouponReconRecordDto.lastOperatorName'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'CouponReconRecordDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'CouponReconRecordDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'CouponReconRecordDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'uId': uId,
      'reconBatchNos': reconBatchNos,
      'matchedPaymentLogId': matchedPaymentLogId,
      'matchType': matchType.toJson(),
      'matchStatus': matchStatus.toJson(),
      'reconStatus': reconStatus.toJson(),
      'reconRiskLevel': reconRiskLevel.toJson(),
      'matchedPaymentBillNumber': matchedPaymentBillNumber,
      'reconRemark': reconRemark,
      if (reconTime != null) 'reconTime': tkwfEncodeDateTime(reconTime!),
      'reviewer': reviewer,
      if (reviewTime != null) 'reviewTime': tkwfEncodeDateTime(reviewTime!),
      'lastOperatorUid': lastOperatorUid,
      'lastOperatorName': lastOperatorName,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class CouponReconRecordEdge {
  const CouponReconRecordEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final CouponReconRecord? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory CouponReconRecordEdge.fromJson(Map<String, dynamic> json) {
    return CouponReconRecordEdge(
      cursor: tkwfDecodeString(json['cursor'], 'CouponReconRecordEdge.cursor'),
      node: json['node'] == null ? null : CouponReconRecord.fromJson(tkwfDecodeMap(json['node'], 'CouponReconRecordEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class CouponReconRecordFilterInput {
  const CouponReconRecordFilterInput({
    this.and,
    this.or,
    this.id,
    this.uId,
    this.reconBatchNos,
    this.matchedPaymentLogId,
    this.matchType,
    this.matchStatus,
    this.reconStatus,
    this.reconRiskLevel,
    this.matchedPaymentBillNumber,
    this.reconRemark,
    this.reconTime,
    this.reviewer,
    this.reviewTime,
    this.lastOperatorUid,
    this.lastOperatorName,
    this.createTime,
    this.updateTime,
    this.isDeleted,
    this.amountDifference,
    this.matchedDisplay,
    this.isFromPersistentSource,
  });

  final List<CouponReconRecordFilterInput>? and;
  final List<CouponReconRecordFilterInput>? or;
  final LongOperationFilterInput? id;
  final StringOperationFilterInput? uId;
  final StringOperationFilterInput? reconBatchNos;
  final LongOperationFilterInput? matchedPaymentLogId;
  final CouponMatchTypeEnumOperationFilterInput? matchType;
  final CouponMatchStatusEnumOperationFilterInput? matchStatus;
  final CouponReconStatusEnumOperationFilterInput? reconStatus;
  final CouponReconRiskLevelEnumOperationFilterInput? reconRiskLevel;
  final StringOperationFilterInput? matchedPaymentBillNumber;
  final StringOperationFilterInput? reconRemark;
  final DateTimeOperationFilterInput? reconTime;
  final StringOperationFilterInput? reviewer;
  final DateTimeOperationFilterInput? reviewTime;
  final StringOperationFilterInput? lastOperatorUid;
  final StringOperationFilterInput? lastOperatorName;
  final DateTimeOperationFilterInput? createTime;
  final DateTimeOperationFilterInput? updateTime;
  final BooleanOperationFilterInput? isDeleted;
  final DecimalOperationFilterInput? amountDifference;
  final StringOperationFilterInput? matchedDisplay;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'uId': 'uId',
    'reconBatchNos': 'reconBatchNos',
    'matchedPaymentLogId': 'matchedPaymentLogId',
    'matchType': 'matchType',
    'matchStatus': 'matchStatus',
    'reconStatus': 'reconStatus',
    'reconRiskLevel': 'reconRiskLevel',
    'matchedPaymentBillNumber': 'matchedPaymentBillNumber',
    'reconRemark': 'reconRemark',
    'reconTime': 'reconTime',
    'reviewer': 'reviewer',
    'reviewTime': 'reviewTime',
    'lastOperatorUid': 'lastOperatorUid',
    'lastOperatorName': 'lastOperatorName',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'amountDifference': 'amountDifference',
    'matchedDisplay': 'matchedDisplay',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory CouponReconRecordFilterInput.fromJson(Map<String, dynamic> json) {
    return CouponReconRecordFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<CouponReconRecordFilterInput>(json['and'], 'CouponReconRecordFilterInput.and', (item, itemPath) => CouponReconRecordFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<CouponReconRecordFilterInput>(json['or'], 'CouponReconRecordFilterInput.or', (item, itemPath) => CouponReconRecordFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'CouponReconRecordFilterInput.id')),
      uId: json['uId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['uId'], 'CouponReconRecordFilterInput.uId')),
      reconBatchNos: json['reconBatchNos'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['reconBatchNos'], 'CouponReconRecordFilterInput.reconBatchNos')),
      matchedPaymentLogId: json['matchedPaymentLogId'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['matchedPaymentLogId'], 'CouponReconRecordFilterInput.matchedPaymentLogId')),
      matchType: json['matchType'] == null ? null : CouponMatchTypeEnumOperationFilterInput.fromJson(tkwfDecodeMap(json['matchType'], 'CouponReconRecordFilterInput.matchType')),
      matchStatus: json['matchStatus'] == null ? null : CouponMatchStatusEnumOperationFilterInput.fromJson(tkwfDecodeMap(json['matchStatus'], 'CouponReconRecordFilterInput.matchStatus')),
      reconStatus: json['reconStatus'] == null ? null : CouponReconStatusEnumOperationFilterInput.fromJson(tkwfDecodeMap(json['reconStatus'], 'CouponReconRecordFilterInput.reconStatus')),
      reconRiskLevel: json['reconRiskLevel'] == null ? null : CouponReconRiskLevelEnumOperationFilterInput.fromJson(tkwfDecodeMap(json['reconRiskLevel'], 'CouponReconRecordFilterInput.reconRiskLevel')),
      matchedPaymentBillNumber: json['matchedPaymentBillNumber'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['matchedPaymentBillNumber'], 'CouponReconRecordFilterInput.matchedPaymentBillNumber')),
      reconRemark: json['reconRemark'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['reconRemark'], 'CouponReconRecordFilterInput.reconRemark')),
      reconTime: json['reconTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['reconTime'], 'CouponReconRecordFilterInput.reconTime')),
      reviewer: json['reviewer'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['reviewer'], 'CouponReconRecordFilterInput.reviewer')),
      reviewTime: json['reviewTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['reviewTime'], 'CouponReconRecordFilterInput.reviewTime')),
      lastOperatorUid: json['lastOperatorUid'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['lastOperatorUid'], 'CouponReconRecordFilterInput.lastOperatorUid')),
      lastOperatorName: json['lastOperatorName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['lastOperatorName'], 'CouponReconRecordFilterInput.lastOperatorName')),
      createTime: json['createTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['createTime'], 'CouponReconRecordFilterInput.createTime')),
      updateTime: json['updateTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['updateTime'], 'CouponReconRecordFilterInput.updateTime')),
      isDeleted: json['isDeleted'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isDeleted'], 'CouponReconRecordFilterInput.isDeleted')),
      amountDifference: json['amountDifference'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['amountDifference'], 'CouponReconRecordFilterInput.amountDifference')),
      matchedDisplay: json['matchedDisplay'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['matchedDisplay'], 'CouponReconRecordFilterInput.matchedDisplay')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'CouponReconRecordFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (uId != null) 'uId': uId!.toJson(),
      if (reconBatchNos != null) 'reconBatchNos': reconBatchNos!.toJson(),
      if (matchedPaymentLogId != null) 'matchedPaymentLogId': matchedPaymentLogId!.toJson(),
      if (matchType != null) 'matchType': matchType!.toJson(),
      if (matchStatus != null) 'matchStatus': matchStatus!.toJson(),
      if (reconStatus != null) 'reconStatus': reconStatus!.toJson(),
      if (reconRiskLevel != null) 'reconRiskLevel': reconRiskLevel!.toJson(),
      if (matchedPaymentBillNumber != null) 'matchedPaymentBillNumber': matchedPaymentBillNumber!.toJson(),
      if (reconRemark != null) 'reconRemark': reconRemark!.toJson(),
      if (reconTime != null) 'reconTime': reconTime!.toJson(),
      if (reviewer != null) 'reviewer': reviewer!.toJson(),
      if (reviewTime != null) 'reviewTime': reviewTime!.toJson(),
      if (lastOperatorUid != null) 'lastOperatorUid': lastOperatorUid!.toJson(),
      if (lastOperatorName != null) 'lastOperatorName': lastOperatorName!.toJson(),
      if (createTime != null) 'createTime': createTime!.toJson(),
      if (updateTime != null) 'updateTime': updateTime!.toJson(),
      if (isDeleted != null) 'isDeleted': isDeleted!.toJson(),
      if (amountDifference != null) 'amountDifference': amountDifference!.toJson(),
      if (matchedDisplay != null) 'matchedDisplay': matchedDisplay!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class CouponReconRecordInput {
  const CouponReconRecordInput({
    required this.id,
    required this.uId,
    required this.reconBatchNos,
    required this.matchedPaymentLogId,
    required this.matchType,
    required this.matchStatus,
    required this.reconStatus,
    required this.reconRiskLevel,
    required this.matchedPaymentBillNumber,
    required this.reconRemark,
    this.reconTime,
    required this.reviewer,
    this.reviewTime,
    required this.lastOperatorUid,
    required this.lastOperatorName,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
    this.couponReconLog,
    required this.isFromPersistentSource,
  });

  final int id;
  final String uId;
  final String reconBatchNos;
  final int matchedPaymentLogId;
  final CouponMatchTypeEnum matchType;
  final CouponMatchStatusEnum matchStatus;
  final CouponReconStatusEnum reconStatus;
  final CouponReconRiskLevelEnum reconRiskLevel;
  final String matchedPaymentBillNumber;
  final String reconRemark;
  final DateTime? reconTime;
  final String reviewer;
  final DateTime? reviewTime;
  final String lastOperatorUid;
  final String lastOperatorName;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;
  final CouponReconLogInput? couponReconLog;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'reconBatchNos': 'reconBatchNos',
    'matchedPaymentLogId': 'matchedPaymentLogId',
    'matchType': 'matchType',
    'matchStatus': 'matchStatus',
    'reconStatus': 'reconStatus',
    'reconRiskLevel': 'reconRiskLevel',
    'matchedPaymentBillNumber': 'matchedPaymentBillNumber',
    'reconRemark': 'reconRemark',
    'reconTime': 'reconTime',
    'reviewer': 'reviewer',
    'reviewTime': 'reviewTime',
    'lastOperatorUid': 'lastOperatorUid',
    'lastOperatorName': 'lastOperatorName',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'couponReconLog': 'couponReconLog',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory CouponReconRecordInput.fromJson(Map<String, dynamic> json) {
    return CouponReconRecordInput(
      id: tkwfDecodeInt(json['id'], 'CouponReconRecordInput.id'),
      uId: tkwfDecodeString(json['uId'], 'CouponReconRecordInput.uId'),
      reconBatchNos: tkwfDecodeString(json['reconBatchNos'], 'CouponReconRecordInput.reconBatchNos'),
      matchedPaymentLogId: tkwfDecodeInt(json['matchedPaymentLogId'], 'CouponReconRecordInput.matchedPaymentLogId'),
      matchType: CouponMatchTypeEnum.fromWire(tkwfDecodeString(json['matchType'], 'CouponReconRecordInput.matchType')),
      matchStatus: CouponMatchStatusEnum.fromWire(tkwfDecodeString(json['matchStatus'], 'CouponReconRecordInput.matchStatus')),
      reconStatus: CouponReconStatusEnum.fromWire(tkwfDecodeString(json['reconStatus'], 'CouponReconRecordInput.reconStatus')),
      reconRiskLevel: CouponReconRiskLevelEnum.fromWire(tkwfDecodeString(json['reconRiskLevel'], 'CouponReconRecordInput.reconRiskLevel')),
      matchedPaymentBillNumber: tkwfDecodeString(json['matchedPaymentBillNumber'], 'CouponReconRecordInput.matchedPaymentBillNumber'),
      reconRemark: tkwfDecodeString(json['reconRemark'], 'CouponReconRecordInput.reconRemark'),
      reconTime: json['reconTime'] == null ? null : tkwfDecodeDateTime(json['reconTime'], 'CouponReconRecordInput.reconTime'),
      reviewer: tkwfDecodeString(json['reviewer'], 'CouponReconRecordInput.reviewer'),
      reviewTime: json['reviewTime'] == null ? null : tkwfDecodeDateTime(json['reviewTime'], 'CouponReconRecordInput.reviewTime'),
      lastOperatorUid: tkwfDecodeString(json['lastOperatorUid'], 'CouponReconRecordInput.lastOperatorUid'),
      lastOperatorName: tkwfDecodeString(json['lastOperatorName'], 'CouponReconRecordInput.lastOperatorName'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'CouponReconRecordInput.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'CouponReconRecordInput.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'CouponReconRecordInput.isDeleted'),
      couponReconLog: json['couponReconLog'] == null ? null : CouponReconLogInput.fromJson(tkwfDecodeMap(json['couponReconLog'], 'CouponReconRecordInput.couponReconLog')),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'CouponReconRecordInput.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'uId': uId,
      'reconBatchNos': reconBatchNos,
      'matchedPaymentLogId': matchedPaymentLogId,
      'matchType': matchType.toJson(),
      'matchStatus': matchStatus.toJson(),
      'reconStatus': reconStatus.toJson(),
      'reconRiskLevel': reconRiskLevel.toJson(),
      'matchedPaymentBillNumber': matchedPaymentBillNumber,
      'reconRemark': reconRemark,
      if (reconTime != null) 'reconTime': tkwfEncodeDateTime(reconTime!),
      'reviewer': reviewer,
      if (reviewTime != null) 'reviewTime': tkwfEncodeDateTime(reviewTime!),
      'lastOperatorUid': lastOperatorUid,
      'lastOperatorName': lastOperatorName,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
      if (couponReconLog != null) 'couponReconLog': couponReconLog!.toJson(),
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class CouponReconRecordMaxFields {
  const CouponReconRecordMaxFields({
    this.id,
    this.matchedPaymentLogId,
    this.amountDifference,
  });

  final String? id;
  final String? matchedPaymentLogId;
  final String? amountDifference;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'matchedPaymentLogId': 'matchedPaymentLogId',
    'amountDifference': 'amountDifference',
  };

  factory CouponReconRecordMaxFields.fromJson(Map<String, dynamic> json) {
    return CouponReconRecordMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'CouponReconRecordMaxFields.id'),
      matchedPaymentLogId: json['matchedPaymentLogId'] == null ? null : tkwfDecodeDecimal(json['matchedPaymentLogId'], 'CouponReconRecordMaxFields.matchedPaymentLogId'),
      amountDifference: json['amountDifference'] == null ? null : tkwfDecodeDecimal(json['amountDifference'], 'CouponReconRecordMaxFields.amountDifference'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (matchedPaymentLogId != null) 'matchedPaymentLogId': matchedPaymentLogId,
      if (amountDifference != null) 'amountDifference': amountDifference,
    };
  }
}

class CouponReconRecordMinFields {
  const CouponReconRecordMinFields({
    this.id,
    this.matchedPaymentLogId,
    this.amountDifference,
  });

  final String? id;
  final String? matchedPaymentLogId;
  final String? amountDifference;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'matchedPaymentLogId': 'matchedPaymentLogId',
    'amountDifference': 'amountDifference',
  };

  factory CouponReconRecordMinFields.fromJson(Map<String, dynamic> json) {
    return CouponReconRecordMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'CouponReconRecordMinFields.id'),
      matchedPaymentLogId: json['matchedPaymentLogId'] == null ? null : tkwfDecodeDecimal(json['matchedPaymentLogId'], 'CouponReconRecordMinFields.matchedPaymentLogId'),
      amountDifference: json['amountDifference'] == null ? null : tkwfDecodeDecimal(json['amountDifference'], 'CouponReconRecordMinFields.amountDifference'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (matchedPaymentLogId != null) 'matchedPaymentLogId': matchedPaymentLogId,
      if (amountDifference != null) 'amountDifference': amountDifference,
    };
  }
}

class CouponReconRecordSortInput {
  const CouponReconRecordSortInput({
    this.id,
    this.uId,
    this.reconBatchNos,
    this.matchedPaymentLogId,
    this.matchType,
    this.matchStatus,
    this.reconStatus,
    this.reconRiskLevel,
    this.matchedPaymentBillNumber,
    this.reconRemark,
    this.reconTime,
    this.reviewer,
    this.reviewTime,
    this.lastOperatorUid,
    this.lastOperatorName,
    this.createTime,
    this.updateTime,
    this.isDeleted,
    this.amountDifference,
    this.matchedDisplay,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? uId;
  final SortEnumType? reconBatchNos;
  final SortEnumType? matchedPaymentLogId;
  final SortEnumType? matchType;
  final SortEnumType? matchStatus;
  final SortEnumType? reconStatus;
  final SortEnumType? reconRiskLevel;
  final SortEnumType? matchedPaymentBillNumber;
  final SortEnumType? reconRemark;
  final SortEnumType? reconTime;
  final SortEnumType? reviewer;
  final SortEnumType? reviewTime;
  final SortEnumType? lastOperatorUid;
  final SortEnumType? lastOperatorName;
  final SortEnumType? createTime;
  final SortEnumType? updateTime;
  final SortEnumType? isDeleted;
  final SortEnumType? amountDifference;
  final SortEnumType? matchedDisplay;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'reconBatchNos': 'reconBatchNos',
    'matchedPaymentLogId': 'matchedPaymentLogId',
    'matchType': 'matchType',
    'matchStatus': 'matchStatus',
    'reconStatus': 'reconStatus',
    'reconRiskLevel': 'reconRiskLevel',
    'matchedPaymentBillNumber': 'matchedPaymentBillNumber',
    'reconRemark': 'reconRemark',
    'reconTime': 'reconTime',
    'reviewer': 'reviewer',
    'reviewTime': 'reviewTime',
    'lastOperatorUid': 'lastOperatorUid',
    'lastOperatorName': 'lastOperatorName',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'amountDifference': 'amountDifference',
    'matchedDisplay': 'matchedDisplay',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory CouponReconRecordSortInput.fromJson(Map<String, dynamic> json) {
    return CouponReconRecordSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'CouponReconRecordSortInput.id')),
      uId: json['uId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['uId'], 'CouponReconRecordSortInput.uId')),
      reconBatchNos: json['reconBatchNos'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['reconBatchNos'], 'CouponReconRecordSortInput.reconBatchNos')),
      matchedPaymentLogId: json['matchedPaymentLogId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['matchedPaymentLogId'], 'CouponReconRecordSortInput.matchedPaymentLogId')),
      matchType: json['matchType'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['matchType'], 'CouponReconRecordSortInput.matchType')),
      matchStatus: json['matchStatus'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['matchStatus'], 'CouponReconRecordSortInput.matchStatus')),
      reconStatus: json['reconStatus'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['reconStatus'], 'CouponReconRecordSortInput.reconStatus')),
      reconRiskLevel: json['reconRiskLevel'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['reconRiskLevel'], 'CouponReconRecordSortInput.reconRiskLevel')),
      matchedPaymentBillNumber: json['matchedPaymentBillNumber'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['matchedPaymentBillNumber'], 'CouponReconRecordSortInput.matchedPaymentBillNumber')),
      reconRemark: json['reconRemark'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['reconRemark'], 'CouponReconRecordSortInput.reconRemark')),
      reconTime: json['reconTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['reconTime'], 'CouponReconRecordSortInput.reconTime')),
      reviewer: json['reviewer'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['reviewer'], 'CouponReconRecordSortInput.reviewer')),
      reviewTime: json['reviewTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['reviewTime'], 'CouponReconRecordSortInput.reviewTime')),
      lastOperatorUid: json['lastOperatorUid'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['lastOperatorUid'], 'CouponReconRecordSortInput.lastOperatorUid')),
      lastOperatorName: json['lastOperatorName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['lastOperatorName'], 'CouponReconRecordSortInput.lastOperatorName')),
      createTime: json['createTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['createTime'], 'CouponReconRecordSortInput.createTime')),
      updateTime: json['updateTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['updateTime'], 'CouponReconRecordSortInput.updateTime')),
      isDeleted: json['isDeleted'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isDeleted'], 'CouponReconRecordSortInput.isDeleted')),
      amountDifference: json['amountDifference'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['amountDifference'], 'CouponReconRecordSortInput.amountDifference')),
      matchedDisplay: json['matchedDisplay'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['matchedDisplay'], 'CouponReconRecordSortInput.matchedDisplay')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'CouponReconRecordSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (uId != null) 'uId': uId!.toJson(),
      if (reconBatchNos != null) 'reconBatchNos': reconBatchNos!.toJson(),
      if (matchedPaymentLogId != null) 'matchedPaymentLogId': matchedPaymentLogId!.toJson(),
      if (matchType != null) 'matchType': matchType!.toJson(),
      if (matchStatus != null) 'matchStatus': matchStatus!.toJson(),
      if (reconStatus != null) 'reconStatus': reconStatus!.toJson(),
      if (reconRiskLevel != null) 'reconRiskLevel': reconRiskLevel!.toJson(),
      if (matchedPaymentBillNumber != null) 'matchedPaymentBillNumber': matchedPaymentBillNumber!.toJson(),
      if (reconRemark != null) 'reconRemark': reconRemark!.toJson(),
      if (reconTime != null) 'reconTime': reconTime!.toJson(),
      if (reviewer != null) 'reviewer': reviewer!.toJson(),
      if (reviewTime != null) 'reviewTime': reviewTime!.toJson(),
      if (lastOperatorUid != null) 'lastOperatorUid': lastOperatorUid!.toJson(),
      if (lastOperatorName != null) 'lastOperatorName': lastOperatorName!.toJson(),
      if (createTime != null) 'createTime': createTime!.toJson(),
      if (updateTime != null) 'updateTime': updateTime!.toJson(),
      if (isDeleted != null) 'isDeleted': isDeleted!.toJson(),
      if (amountDifference != null) 'amountDifference': amountDifference!.toJson(),
      if (matchedDisplay != null) 'matchedDisplay': matchedDisplay!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class CouponReconRecordSumFields {
  const CouponReconRecordSumFields({
    this.id,
    this.matchedPaymentLogId,
    this.amountDifference,
  });

  final String? id;
  final String? matchedPaymentLogId;
  final String? amountDifference;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'matchedPaymentLogId': 'matchedPaymentLogId',
    'amountDifference': 'amountDifference',
  };

  factory CouponReconRecordSumFields.fromJson(Map<String, dynamic> json) {
    return CouponReconRecordSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'CouponReconRecordSumFields.id'),
      matchedPaymentLogId: json['matchedPaymentLogId'] == null ? null : tkwfDecodeDecimal(json['matchedPaymentLogId'], 'CouponReconRecordSumFields.matchedPaymentLogId'),
      amountDifference: json['amountDifference'] == null ? null : tkwfDecodeDecimal(json['amountDifference'], 'CouponReconRecordSumFields.amountDifference'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (matchedPaymentLogId != null) 'matchedPaymentLogId': matchedPaymentLogId,
      if (amountDifference != null) 'amountDifference': amountDifference,
    };
  }
}

class CouponReconRiskLevelEnumOperationFilterInput {
  const CouponReconRiskLevelEnumOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
  });

  final CouponReconRiskLevelEnum? eq;
  final CouponReconRiskLevelEnum? neq;
  final List<CouponReconRiskLevelEnum>? in_;
  final List<CouponReconRiskLevelEnum>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
  };

  factory CouponReconRiskLevelEnumOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return CouponReconRiskLevelEnumOperationFilterInput(
      eq: json['eq'] == null ? null : CouponReconRiskLevelEnum.fromWire(tkwfDecodeString(json['eq'], 'CouponReconRiskLevelEnumOperationFilterInput.eq')),
      neq: json['neq'] == null ? null : CouponReconRiskLevelEnum.fromWire(tkwfDecodeString(json['neq'], 'CouponReconRiskLevelEnumOperationFilterInput.neq')),
      in_: json['in'] == null ? null : tkwfDecodeListOf<CouponReconRiskLevelEnum>(json['in'], 'CouponReconRiskLevelEnumOperationFilterInput.in', (item, itemPath) => CouponReconRiskLevelEnum.fromWire(tkwfDecodeString(item, itemPath))),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<CouponReconRiskLevelEnum>(json['nin'], 'CouponReconRiskLevelEnumOperationFilterInput.nin', (item, itemPath) => CouponReconRiskLevelEnum.fromWire(tkwfDecodeString(item, itemPath))),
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

class CouponReconStatusEnumOperationFilterInput {
  const CouponReconStatusEnumOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
  });

  final CouponReconStatusEnum? eq;
  final CouponReconStatusEnum? neq;
  final List<CouponReconStatusEnum>? in_;
  final List<CouponReconStatusEnum>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
  };

  factory CouponReconStatusEnumOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return CouponReconStatusEnumOperationFilterInput(
      eq: json['eq'] == null ? null : CouponReconStatusEnum.fromWire(tkwfDecodeString(json['eq'], 'CouponReconStatusEnumOperationFilterInput.eq')),
      neq: json['neq'] == null ? null : CouponReconStatusEnum.fromWire(tkwfDecodeString(json['neq'], 'CouponReconStatusEnumOperationFilterInput.neq')),
      in_: json['in'] == null ? null : tkwfDecodeListOf<CouponReconStatusEnum>(json['in'], 'CouponReconStatusEnumOperationFilterInput.in', (item, itemPath) => CouponReconStatusEnum.fromWire(tkwfDecodeString(item, itemPath))),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<CouponReconStatusEnum>(json['nin'], 'CouponReconStatusEnumOperationFilterInput.nin', (item, itemPath) => CouponReconStatusEnum.fromWire(tkwfDecodeString(item, itemPath))),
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

class CouponReconTemplateModel {
  const CouponReconTemplateModel({
    required this.allCouponRecords,
    required this.matchedCouponRecords,
    required this.unMatchedCouponRecords,
    required this.outScopeCouponRecords,
    required this.otherCouponPaymentLogs,
    required this.isSuccess,
    required this.errorMessage,
    required this.templateModelData,
  });

  final List<CouponReconRecord> allCouponRecords;
  final List<CouponReconRecord> matchedCouponRecords;
  final List<CouponReconRecord> unMatchedCouponRecords;
  final List<CouponReconRecord> outScopeCouponRecords;
  final List<PaymentLog> otherCouponPaymentLogs;
  final bool isSuccess;
  final String errorMessage;
  final CouponReconTemplateModelData templateModelData;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'allCouponRecords': 'allCouponRecords',
    'matchedCouponRecords': 'matchedCouponRecords',
    'unMatchedCouponRecords': 'unMatchedCouponRecords',
    'outScopeCouponRecords': 'outScopeCouponRecords',
    'otherCouponPaymentLogs': 'otherCouponPaymentLogs',
    'isSuccess': 'isSuccess',
    'errorMessage': 'errorMessage',
    'templateModelData': 'templateModelData',
  };

  factory CouponReconTemplateModel.fromJson(Map<String, dynamic> json) {
    return CouponReconTemplateModel(
      allCouponRecords: tkwfDecodeListOf<CouponReconRecord>(json['allCouponRecords'], 'CouponReconTemplateModel.allCouponRecords', (item, itemPath) => CouponReconRecord.fromJson(tkwfDecodeMap(item, itemPath))),
      matchedCouponRecords: tkwfDecodeListOf<CouponReconRecord>(json['matchedCouponRecords'], 'CouponReconTemplateModel.matchedCouponRecords', (item, itemPath) => CouponReconRecord.fromJson(tkwfDecodeMap(item, itemPath))),
      unMatchedCouponRecords: tkwfDecodeListOf<CouponReconRecord>(json['unMatchedCouponRecords'], 'CouponReconTemplateModel.unMatchedCouponRecords', (item, itemPath) => CouponReconRecord.fromJson(tkwfDecodeMap(item, itemPath))),
      outScopeCouponRecords: tkwfDecodeListOf<CouponReconRecord>(json['outScopeCouponRecords'], 'CouponReconTemplateModel.outScopeCouponRecords', (item, itemPath) => CouponReconRecord.fromJson(tkwfDecodeMap(item, itemPath))),
      otherCouponPaymentLogs: tkwfDecodeListOf<PaymentLog>(json['otherCouponPaymentLogs'], 'CouponReconTemplateModel.otherCouponPaymentLogs', (item, itemPath) => PaymentLog.fromJson(tkwfDecodeMap(item, itemPath))),
      isSuccess: tkwfDecodeBool(json['isSuccess'], 'CouponReconTemplateModel.isSuccess'),
      errorMessage: tkwfDecodeString(json['errorMessage'], 'CouponReconTemplateModel.errorMessage'),
      templateModelData: CouponReconTemplateModelData.fromJson(tkwfDecodeMap(json['templateModelData'], 'CouponReconTemplateModel.templateModelData')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'allCouponRecords': allCouponRecords.map((e) => e.toJson()).toList(),
      'matchedCouponRecords': matchedCouponRecords.map((e) => e.toJson()).toList(),
      'unMatchedCouponRecords': unMatchedCouponRecords.map((e) => e.toJson()).toList(),
      'outScopeCouponRecords': outScopeCouponRecords.map((e) => e.toJson()).toList(),
      'otherCouponPaymentLogs': otherCouponPaymentLogs.map((e) => e.toJson()).toList(),
      'isSuccess': isSuccess,
      'errorMessage': errorMessage,
      'templateModelData': templateModelData.toJson(),
    };
  }
}

class CouponReconTemplateModelData {
  const CouponReconTemplateModelData({
    required this.batchNo,
    required this.couponTypeName,
    required this.startDate,
    required this.endDate,
    required this.merchantName,
    required this.totalCouponCount,
    required this.matchedCouponCount,
    required this.unMatchedCouponCount,
    required this.outScopeCouponCount,
    required this.otherCouponCount,
    required this.totalCouponAmount,
    required this.matchedCouponAmount,
    required this.reconciliationTime,
  });

  final String batchNo;
  final String couponTypeName;
  final String startDate;
  final String endDate;
  final String merchantName;
  final int totalCouponCount;
  final int matchedCouponCount;
  final int unMatchedCouponCount;
  final int outScopeCouponCount;
  final int otherCouponCount;
  final String totalCouponAmount;
  final String matchedCouponAmount;
  final DateTime reconciliationTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'batchNo': 'batchNo',
    'couponTypeName': 'couponTypeName',
    'startDate': 'startDate',
    'endDate': 'endDate',
    'merchantName': 'merchantName',
    'totalCouponCount': 'totalCouponCount',
    'matchedCouponCount': 'matchedCouponCount',
    'unMatchedCouponCount': 'unMatchedCouponCount',
    'outScopeCouponCount': 'outScopeCouponCount',
    'otherCouponCount': 'otherCouponCount',
    'totalCouponAmount': 'totalCouponAmount',
    'matchedCouponAmount': 'matchedCouponAmount',
    'reconciliationTime': 'reconciliationTime',
  };

  factory CouponReconTemplateModelData.fromJson(Map<String, dynamic> json) {
    return CouponReconTemplateModelData(
      batchNo: tkwfDecodeString(json['batchNo'], 'CouponReconTemplateModelData.batchNo'),
      couponTypeName: tkwfDecodeString(json['couponTypeName'], 'CouponReconTemplateModelData.couponTypeName'),
      startDate: tkwfDecodeString(json['startDate'], 'CouponReconTemplateModelData.startDate'),
      endDate: tkwfDecodeString(json['endDate'], 'CouponReconTemplateModelData.endDate'),
      merchantName: tkwfDecodeString(json['merchantName'], 'CouponReconTemplateModelData.merchantName'),
      totalCouponCount: tkwfDecodeInt(json['totalCouponCount'], 'CouponReconTemplateModelData.totalCouponCount'),
      matchedCouponCount: tkwfDecodeInt(json['matchedCouponCount'], 'CouponReconTemplateModelData.matchedCouponCount'),
      unMatchedCouponCount: tkwfDecodeInt(json['unMatchedCouponCount'], 'CouponReconTemplateModelData.unMatchedCouponCount'),
      outScopeCouponCount: tkwfDecodeInt(json['outScopeCouponCount'], 'CouponReconTemplateModelData.outScopeCouponCount'),
      otherCouponCount: tkwfDecodeInt(json['otherCouponCount'], 'CouponReconTemplateModelData.otherCouponCount'),
      totalCouponAmount: tkwfDecodeDecimal(json['totalCouponAmount'], 'CouponReconTemplateModelData.totalCouponAmount'),
      matchedCouponAmount: tkwfDecodeDecimal(json['matchedCouponAmount'], 'CouponReconTemplateModelData.matchedCouponAmount'),
      reconciliationTime: tkwfDecodeDateTime(json['reconciliationTime'], 'CouponReconTemplateModelData.reconciliationTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'batchNo': batchNo,
      'couponTypeName': couponTypeName,
      'startDate': startDate,
      'endDate': endDate,
      'merchantName': merchantName,
      'totalCouponCount': totalCouponCount,
      'matchedCouponCount': matchedCouponCount,
      'unMatchedCouponCount': unMatchedCouponCount,
      'outScopeCouponCount': outScopeCouponCount,
      'otherCouponCount': otherCouponCount,
      'totalCouponAmount': totalCouponAmount,
      'matchedCouponAmount': matchedCouponAmount,
      'reconciliationTime': tkwfEncodeDateTime(reconciliationTime),
    };
  }
}

class CouponStatsResponseDto {
  const CouponStatsResponseDto({
    required this.claimedCount,
    required this.usedCount,
    required this.unusedCount,
    required this.expiredCount,
  });

  final int claimedCount;
  final int usedCount;
  final int unusedCount;
  final int expiredCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'claimedCount': 'claimedCount',
    'usedCount': 'usedCount',
    'unusedCount': 'unusedCount',
    'expiredCount': 'expiredCount',
  };

  factory CouponStatsResponseDto.fromJson(Map<String, dynamic> json) {
    return CouponStatsResponseDto(
      claimedCount: tkwfDecodeInt(json['claimedCount'], 'CouponStatsResponseDto.claimedCount'),
      usedCount: tkwfDecodeInt(json['usedCount'], 'CouponStatsResponseDto.usedCount'),
      unusedCount: tkwfDecodeInt(json['unusedCount'], 'CouponStatsResponseDto.unusedCount'),
      expiredCount: tkwfDecodeInt(json['expiredCount'], 'CouponStatsResponseDto.expiredCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'claimedCount': claimedCount,
      'usedCount': usedCount,
      'unusedCount': unusedCount,
      'expiredCount': expiredCount,
    };
  }
}

class CouponVerificationStatusEnumOperationFilterInput {
  const CouponVerificationStatusEnumOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
  });

  final CouponVerificationStatusEnum? eq;
  final CouponVerificationStatusEnum? neq;
  final List<CouponVerificationStatusEnum>? in_;
  final List<CouponVerificationStatusEnum>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
  };

  factory CouponVerificationStatusEnumOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return CouponVerificationStatusEnumOperationFilterInput(
      eq: json['eq'] == null ? null : CouponVerificationStatusEnum.fromWire(tkwfDecodeString(json['eq'], 'CouponVerificationStatusEnumOperationFilterInput.eq')),
      neq: json['neq'] == null ? null : CouponVerificationStatusEnum.fromWire(tkwfDecodeString(json['neq'], 'CouponVerificationStatusEnumOperationFilterInput.neq')),
      in_: json['in'] == null ? null : tkwfDecodeListOf<CouponVerificationStatusEnum>(json['in'], 'CouponVerificationStatusEnumOperationFilterInput.in', (item, itemPath) => CouponVerificationStatusEnum.fromWire(tkwfDecodeString(item, itemPath))),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<CouponVerificationStatusEnum>(json['nin'], 'CouponVerificationStatusEnumOperationFilterInput.nin', (item, itemPath) => CouponVerificationStatusEnum.fromWire(tkwfDecodeString(item, itemPath))),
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

class DailyMasterModel {
  const DailyMasterModel({
    required this.date,
    required this.dateText,
    required this.summary,
    required this.items,
  });

  final String date;
  final String dateText;
  final PaymentDetailModel summary;
  final List<ItemPaymentModel> items;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'date': 'date',
    'dateText': 'dateText',
    'summary': 'summary',
    'items': 'items',
  };

  factory DailyMasterModel.fromJson(Map<String, dynamic> json) {
    return DailyMasterModel(
      date: tkwfDecodeString(json['date'], 'DailyMasterModel.date'),
      dateText: tkwfDecodeString(json['dateText'], 'DailyMasterModel.dateText'),
      summary: PaymentDetailModel.fromJson(tkwfDecodeMap(json['summary'], 'DailyMasterModel.summary')),
      items: tkwfDecodeListOf<ItemPaymentModel>(json['items'], 'DailyMasterModel.items', (item, itemPath) => ItemPaymentModel.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'date': date,
      'dateText': dateText,
      'summary': summary.toJson(),
      'items': items.map((e) => e.toJson()).toList(),
    };
  }
}

class DailySalesTrendDataDto {
  const DailySalesTrendDataDto({
    required this.values,
  });

  final List<DailySalesTrendValueDto> values;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'values': 'values',
  };

  factory DailySalesTrendDataDto.fromJson(Map<String, dynamic> json) {
    return DailySalesTrendDataDto(
      values: tkwfDecodeListOf<DailySalesTrendValueDto>(json['values'], 'DailySalesTrendDataDto.values', (item, itemPath) => DailySalesTrendValueDto.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'values': values.map((e) => e.toJson()).toList(),
    };
  }
}

class DailySalesTrendPayloadDto {
  const DailySalesTrendPayloadDto({
    required this.semanticTypes,
    required this.chartSpec,
    required this.data,
  });

  final Object? semanticTypes;
  final Object? chartSpec;
  final DailySalesTrendDataDto data;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'semanticTypes': 'semanticTypes',
    'chartSpec': 'chartSpec',
    'data': 'data',
  };

  factory DailySalesTrendPayloadDto.fromJson(Map<String, dynamic> json) {
    return DailySalesTrendPayloadDto(
      semanticTypes: json['semanticTypes'],
      chartSpec: json['chartSpec'],
      data: DailySalesTrendDataDto.fromJson(tkwfDecodeMap(json['data'], 'DailySalesTrendPayloadDto.data')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'semanticTypes': semanticTypes,
      'chartSpec': chartSpec,
      'data': data.toJson(),
    };
  }
}

class DailySalesTrendValueDto {
  const DailySalesTrendValueDto({
    required this.bizDate,
    required this.totalAmount,
    required this.paidCount,
  });

  final String bizDate;
  final String totalAmount;
  final int paidCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'bizDate': 'bizDate',
    'totalAmount': 'totalAmount',
    'paidCount': 'paidCount',
  };

  factory DailySalesTrendValueDto.fromJson(Map<String, dynamic> json) {
    return DailySalesTrendValueDto(
      bizDate: tkwfDecodeString(json['bizDate'], 'DailySalesTrendValueDto.bizDate'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'DailySalesTrendValueDto.totalAmount'),
      paidCount: tkwfDecodeInt(json['paidCount'], 'DailySalesTrendValueDto.paidCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'bizDate': bizDate,
      'totalAmount': totalAmount,
      'paidCount': paidCount,
    };
  }
}

class DateTimeOperationFilterInput {
  const DateTimeOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
    this.gt,
    this.ngt,
    this.gte,
    this.ngte,
    this.lt,
    this.nlt,
    this.lte,
    this.nlte,
  });

  final DateTime? eq;
  final DateTime? neq;
  final List<DateTime?>? in_;
  final List<DateTime?>? nin;
  final DateTime? gt;
  final DateTime? ngt;
  final DateTime? gte;
  final DateTime? ngte;
  final DateTime? lt;
  final DateTime? nlt;
  final DateTime? lte;
  final DateTime? nlte;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
    'gt': 'gt',
    'ngt': 'ngt',
    'gte': 'gte',
    'ngte': 'ngte',
    'lt': 'lt',
    'nlt': 'nlt',
    'lte': 'lte',
    'nlte': 'nlte',
  };

  factory DateTimeOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return DateTimeOperationFilterInput(
      eq: json['eq'] == null ? null : tkwfDecodeDateTime(json['eq'], 'DateTimeOperationFilterInput.eq'),
      neq: json['neq'] == null ? null : tkwfDecodeDateTime(json['neq'], 'DateTimeOperationFilterInput.neq'),
      in_: json['in'] == null ? null : tkwfDecodeListOf<DateTime?>(json['in'], 'DateTimeOperationFilterInput.in', (item, itemPath) => item == null ? null : tkwfDecodeDateTime(item, itemPath)),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<DateTime?>(json['nin'], 'DateTimeOperationFilterInput.nin', (item, itemPath) => item == null ? null : tkwfDecodeDateTime(item, itemPath)),
      gt: json['gt'] == null ? null : tkwfDecodeDateTime(json['gt'], 'DateTimeOperationFilterInput.gt'),
      ngt: json['ngt'] == null ? null : tkwfDecodeDateTime(json['ngt'], 'DateTimeOperationFilterInput.ngt'),
      gte: json['gte'] == null ? null : tkwfDecodeDateTime(json['gte'], 'DateTimeOperationFilterInput.gte'),
      ngte: json['ngte'] == null ? null : tkwfDecodeDateTime(json['ngte'], 'DateTimeOperationFilterInput.ngte'),
      lt: json['lt'] == null ? null : tkwfDecodeDateTime(json['lt'], 'DateTimeOperationFilterInput.lt'),
      nlt: json['nlt'] == null ? null : tkwfDecodeDateTime(json['nlt'], 'DateTimeOperationFilterInput.nlt'),
      lte: json['lte'] == null ? null : tkwfDecodeDateTime(json['lte'], 'DateTimeOperationFilterInput.lte'),
      nlte: json['nlte'] == null ? null : tkwfDecodeDateTime(json['nlte'], 'DateTimeOperationFilterInput.nlte'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (eq != null) 'eq': tkwfEncodeDateTime(eq!),
      if (neq != null) 'neq': tkwfEncodeDateTime(neq!),
      if (in_ != null) 'in': in_!.map((e) => e == null ? null : tkwfEncodeDateTime(e)).toList(),
      if (nin != null) 'nin': nin!.map((e) => e == null ? null : tkwfEncodeDateTime(e)).toList(),
      if (gt != null) 'gt': tkwfEncodeDateTime(gt!),
      if (ngt != null) 'ngt': tkwfEncodeDateTime(ngt!),
      if (gte != null) 'gte': tkwfEncodeDateTime(gte!),
      if (ngte != null) 'ngte': tkwfEncodeDateTime(ngte!),
      if (lt != null) 'lt': tkwfEncodeDateTime(lt!),
      if (nlt != null) 'nlt': tkwfEncodeDateTime(nlt!),
      if (lte != null) 'lte': tkwfEncodeDateTime(lte!),
      if (nlte != null) 'nlte': tkwfEncodeDateTime(nlte!),
    };
  }
}

class DecimalOperationFilterInput {
  const DecimalOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
    this.gt,
    this.ngt,
    this.gte,
    this.ngte,
    this.lt,
    this.nlt,
    this.lte,
    this.nlte,
  });

  final String? eq;
  final String? neq;
  final List<String?>? in_;
  final List<String?>? nin;
  final String? gt;
  final String? ngt;
  final String? gte;
  final String? ngte;
  final String? lt;
  final String? nlt;
  final String? lte;
  final String? nlte;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
    'gt': 'gt',
    'ngt': 'ngt',
    'gte': 'gte',
    'ngte': 'ngte',
    'lt': 'lt',
    'nlt': 'nlt',
    'lte': 'lte',
    'nlte': 'nlte',
  };

  factory DecimalOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return DecimalOperationFilterInput(
      eq: json['eq'] == null ? null : tkwfDecodeDecimal(json['eq'], 'DecimalOperationFilterInput.eq'),
      neq: json['neq'] == null ? null : tkwfDecodeDecimal(json['neq'], 'DecimalOperationFilterInput.neq'),
      in_: json['in'] == null ? null : tkwfDecodeListOf<String?>(json['in'], 'DecimalOperationFilterInput.in', (item, itemPath) => item == null ? null : tkwfDecodeDecimal(item, itemPath)),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<String?>(json['nin'], 'DecimalOperationFilterInput.nin', (item, itemPath) => item == null ? null : tkwfDecodeDecimal(item, itemPath)),
      gt: json['gt'] == null ? null : tkwfDecodeDecimal(json['gt'], 'DecimalOperationFilterInput.gt'),
      ngt: json['ngt'] == null ? null : tkwfDecodeDecimal(json['ngt'], 'DecimalOperationFilterInput.ngt'),
      gte: json['gte'] == null ? null : tkwfDecodeDecimal(json['gte'], 'DecimalOperationFilterInput.gte'),
      ngte: json['ngte'] == null ? null : tkwfDecodeDecimal(json['ngte'], 'DecimalOperationFilterInput.ngte'),
      lt: json['lt'] == null ? null : tkwfDecodeDecimal(json['lt'], 'DecimalOperationFilterInput.lt'),
      nlt: json['nlt'] == null ? null : tkwfDecodeDecimal(json['nlt'], 'DecimalOperationFilterInput.nlt'),
      lte: json['lte'] == null ? null : tkwfDecodeDecimal(json['lte'], 'DecimalOperationFilterInput.lte'),
      nlte: json['nlte'] == null ? null : tkwfDecodeDecimal(json['nlte'], 'DecimalOperationFilterInput.nlte'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (eq != null) 'eq': eq,
      if (neq != null) 'neq': neq,
      if (in_ != null) 'in': in_,
      if (nin != null) 'nin': nin,
      if (gt != null) 'gt': gt,
      if (ngt != null) 'ngt': ngt,
      if (gte != null) 'gte': gte,
      if (ngte != null) 'ngte': ngte,
      if (lt != null) 'lt': lt,
      if (nlt != null) 'nlt': nlt,
      if (lte != null) 'lte': lte,
      if (nlte != null) 'nlte': nlte,
    };
  }
}

class DegradeOpsConfigEntityDto {
  const DegradeOpsConfigEntityDto({
    required this.isFromPersistentSource,
    required this.id,
    this.unknownChannelReplyEnabled,
    required this.version,
    required this.updatedAt,
    this.updatedBy,
  });

  final bool isFromPersistentSource;
  final int id;
  final bool? unknownChannelReplyEnabled;
  final int version;
  final DateTime updatedAt;
  final String? updatedBy;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'unknownChannelReplyEnabled': 'unknownChannelReplyEnabled',
    'version': 'version',
    'updatedAt': 'updatedAt',
    'updatedBy': 'updatedBy',
  };

  factory DegradeOpsConfigEntityDto.fromJson(Map<String, dynamic> json) {
    return DegradeOpsConfigEntityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'DegradeOpsConfigEntityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'DegradeOpsConfigEntityDto.id'),
      unknownChannelReplyEnabled: json['unknownChannelReplyEnabled'] == null ? null : tkwfDecodeBool(json['unknownChannelReplyEnabled'], 'DegradeOpsConfigEntityDto.unknownChannelReplyEnabled'),
      version: tkwfDecodeInt(json['version'], 'DegradeOpsConfigEntityDto.version'),
      updatedAt: tkwfDecodeDateTime(json['updatedAt'], 'DegradeOpsConfigEntityDto.updatedAt'),
      updatedBy: json['updatedBy'] == null ? null : tkwfDecodeString(json['updatedBy'], 'DegradeOpsConfigEntityDto.updatedBy'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      if (unknownChannelReplyEnabled != null) 'unknownChannelReplyEnabled': unknownChannelReplyEnabled,
      'version': version,
      'updatedAt': tkwfEncodeDateTime(updatedAt),
      if (updatedBy != null) 'updatedBy': updatedBy,
    };
  }
}

class DownstreamEndpointDto {
  const DownstreamEndpointDto({
    required this.id,
    required this.channelId,
    required this.name,
    required this.baseUrl,
    this.path,
    required this.httpMethod,
    required this.timeoutSeconds,
    required this.isEnabled,
    required this.authType,
    required this.hasCredentials,
    this.retryCount,
    this.remark,
    required this.createTime,
    required this.updateTime,
    required this.timeoutMs,
  });

  final int id;
  final String channelId;
  final String name;
  final String baseUrl;
  final String? path;
  final String httpMethod;
  final int timeoutSeconds;
  final bool isEnabled;
  final int authType;
  final bool hasCredentials;
  final int? retryCount;
  final String? remark;
  final DateTime createTime;
  final DateTime updateTime;
  final int timeoutMs;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'channelId': 'channelId',
    'name': 'name',
    'baseUrl': 'baseUrl',
    'path': 'path',
    'httpMethod': 'httpMethod',
    'timeoutSeconds': 'timeoutSeconds',
    'isEnabled': 'isEnabled',
    'authType': 'authType',
    'hasCredentials': 'hasCredentials',
    'retryCount': 'retryCount',
    'remark': 'remark',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'timeoutMs': 'timeoutMs',
  };

  factory DownstreamEndpointDto.fromJson(Map<String, dynamic> json) {
    return DownstreamEndpointDto(
      id: tkwfDecodeInt(json['id'], 'DownstreamEndpointDto.id'),
      channelId: tkwfDecodeString(json['channelId'], 'DownstreamEndpointDto.channelId'),
      name: tkwfDecodeString(json['name'], 'DownstreamEndpointDto.name'),
      baseUrl: tkwfDecodeString(json['baseUrl'], 'DownstreamEndpointDto.baseUrl'),
      path: json['path'] == null ? null : tkwfDecodeString(json['path'], 'DownstreamEndpointDto.path'),
      httpMethod: tkwfDecodeString(json['httpMethod'], 'DownstreamEndpointDto.httpMethod'),
      timeoutSeconds: tkwfDecodeInt(json['timeoutSeconds'], 'DownstreamEndpointDto.timeoutSeconds'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'DownstreamEndpointDto.isEnabled'),
      authType: tkwfDecodeInt(json['authType'], 'DownstreamEndpointDto.authType'),
      hasCredentials: tkwfDecodeBool(json['hasCredentials'], 'DownstreamEndpointDto.hasCredentials'),
      retryCount: json['retryCount'] == null ? null : tkwfDecodeInt(json['retryCount'], 'DownstreamEndpointDto.retryCount'),
      remark: json['remark'] == null ? null : tkwfDecodeString(json['remark'], 'DownstreamEndpointDto.remark'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'DownstreamEndpointDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'DownstreamEndpointDto.updateTime'),
      timeoutMs: tkwfDecodeInt(json['timeoutMs'], 'DownstreamEndpointDto.timeoutMs'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'channelId': channelId,
      'name': name,
      'baseUrl': baseUrl,
      if (path != null) 'path': path,
      'httpMethod': httpMethod,
      'timeoutSeconds': timeoutSeconds,
      'isEnabled': isEnabled,
      'authType': authType,
      'hasCredentials': hasCredentials,
      if (retryCount != null) 'retryCount': retryCount,
      if (remark != null) 'remark': remark,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'timeoutMs': timeoutMs,
    };
  }
}

class DrawLotteryRequestDtoInput {
  const DrawLotteryRequestDtoInput({
    required this.requestId,
    required this.memberUId,
    required this.lotteryActivityId,
  });

  final String requestId;
  final String memberUId;
  final int lotteryActivityId;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'requestId': 'requestId',
    'memberUId': 'memberUId',
    'lotteryActivityId': 'lotteryActivityId',
  };

  factory DrawLotteryRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return DrawLotteryRequestDtoInput(
      requestId: tkwfDecodeString(json['requestId'], 'DrawLotteryRequestDtoInput.requestId'),
      memberUId: tkwfDecodeString(json['memberUId'], 'DrawLotteryRequestDtoInput.memberUId'),
      lotteryActivityId: tkwfDecodeInt(json['lotteryActivityId'], 'DrawLotteryRequestDtoInput.lotteryActivityId'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'requestId': requestId,
      'memberUId': memberUId,
      'lotteryActivityId': lotteryActivityId,
    };
  }
}

class DrawLotteryResponseDto {
  const DrawLotteryResponseDto({
    required this.success,
    this.errorMessage,
    required this.isWin,
    this.prizeId,
    this.prizeName,
    this.prizeIcon,
    required this.costPoints,
    required this.pointsBalanceAfter,
  });

  final bool success;
  final String? errorMessage;
  final bool isWin;
  final int? prizeId;
  final String? prizeName;
  final String? prizeIcon;
  final String costPoints;
  final String pointsBalanceAfter;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'success': 'success',
    'errorMessage': 'errorMessage',
    'isWin': 'isWin',
    'prizeId': 'prizeId',
    'prizeName': 'prizeName',
    'prizeIcon': 'prizeIcon',
    'costPoints': 'costPoints',
    'pointsBalanceAfter': 'pointsBalanceAfter',
  };

  factory DrawLotteryResponseDto.fromJson(Map<String, dynamic> json) {
    return DrawLotteryResponseDto(
      success: tkwfDecodeBool(json['success'], 'DrawLotteryResponseDto.success'),
      errorMessage: json['errorMessage'] == null ? null : tkwfDecodeString(json['errorMessage'], 'DrawLotteryResponseDto.errorMessage'),
      isWin: tkwfDecodeBool(json['isWin'], 'DrawLotteryResponseDto.isWin'),
      prizeId: json['prizeId'] == null ? null : tkwfDecodeInt(json['prizeId'], 'DrawLotteryResponseDto.prizeId'),
      prizeName: json['prizeName'] == null ? null : tkwfDecodeString(json['prizeName'], 'DrawLotteryResponseDto.prizeName'),
      prizeIcon: json['prizeIcon'] == null ? null : tkwfDecodeString(json['prizeIcon'], 'DrawLotteryResponseDto.prizeIcon'),
      costPoints: tkwfDecodeDecimal(json['costPoints'], 'DrawLotteryResponseDto.costPoints'),
      pointsBalanceAfter: tkwfDecodeDecimal(json['pointsBalanceAfter'], 'DrawLotteryResponseDto.pointsBalanceAfter'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'success': success,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'isWin': isWin,
      if (prizeId != null) 'prizeId': prizeId,
      if (prizeName != null) 'prizeName': prizeName,
      if (prizeIcon != null) 'prizeIcon': prizeIcon,
      'costPoints': costPoints,
      'pointsBalanceAfter': pointsBalanceAfter,
    };
  }
}

class ExceptionModel {
  const ExceptionModel({
    required this.baseException,
    required this.message,
    required this.data,
    this.innerException,
    this.helpLink,
    this.source,
    required this.hResult,
    this.stackTrace,
  });

  final ExceptionModel baseException;
  final String message;
  final Object? data;
  final ExceptionModel? innerException;
  final String? helpLink;
  final String? source;
  final int hResult;
  final String? stackTrace;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'baseException': 'baseException',
    'message': 'message',
    'data': 'data',
    'innerException': 'innerException',
    'helpLink': 'helpLink',
    'source': 'source',
    'hResult': 'hResult',
    'stackTrace': 'stackTrace',
  };

  factory ExceptionModel.fromJson(Map<String, dynamic> json) {
    return ExceptionModel(
      baseException: ExceptionModel.fromJson(tkwfDecodeMap(json['baseException'], 'ExceptionModel.baseException')),
      message: tkwfDecodeString(json['message'], 'ExceptionModel.message'),
      data: json['data'],
      innerException: json['innerException'] == null ? null : ExceptionModel.fromJson(tkwfDecodeMap(json['innerException'], 'ExceptionModel.innerException')),
      helpLink: json['helpLink'] == null ? null : tkwfDecodeString(json['helpLink'], 'ExceptionModel.helpLink'),
      source: json['source'] == null ? null : tkwfDecodeString(json['source'], 'ExceptionModel.source'),
      hResult: tkwfDecodeInt(json['hResult'], 'ExceptionModel.hResult'),
      stackTrace: json['stackTrace'] == null ? null : tkwfDecodeString(json['stackTrace'], 'ExceptionModel.stackTrace'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'baseException': baseException.toJson(),
      'message': message,
      'data': data,
      if (innerException != null) 'innerException': innerException!.toJson(),
      if (helpLink != null) 'helpLink': helpLink,
      if (source != null) 'source': source,
      'hResult': hResult,
      if (stackTrace != null) 'stackTrace': stackTrace,
    };
  }
}

class ExchangeCouponRequestDtoInput {
  const ExchangeCouponRequestDtoInput({
    required this.requestId,
    required this.memberUId,
    required this.couponDefinitionId,
    required this.pointsType,
  });

  final String requestId;
  final String memberUId;
  final int couponDefinitionId;
  final String pointsType;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'requestId': 'requestId',
    'memberUId': 'memberUId',
    'couponDefinitionId': 'couponDefinitionId',
    'pointsType': 'pointsType',
  };

  factory ExchangeCouponRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return ExchangeCouponRequestDtoInput(
      requestId: tkwfDecodeString(json['requestId'], 'ExchangeCouponRequestDtoInput.requestId'),
      memberUId: tkwfDecodeString(json['memberUId'], 'ExchangeCouponRequestDtoInput.memberUId'),
      couponDefinitionId: tkwfDecodeInt(json['couponDefinitionId'], 'ExchangeCouponRequestDtoInput.couponDefinitionId'),
      pointsType: tkwfDecodeString(json['pointsType'], 'ExchangeCouponRequestDtoInput.pointsType'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'requestId': requestId,
      'memberUId': memberUId,
      'couponDefinitionId': couponDefinitionId,
      'pointsType': pointsType,
    };
  }
}

class ExchangeCouponResponseDto {
  const ExchangeCouponResponseDto({
    required this.success,
    this.errorMessage,
    this.couponAssignmentId,
  });

  final bool success;
  final String? errorMessage;
  final int? couponAssignmentId;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'success': 'success',
    'errorMessage': 'errorMessage',
    'couponAssignmentId': 'couponAssignmentId',
  };

  factory ExchangeCouponResponseDto.fromJson(Map<String, dynamic> json) {
    return ExchangeCouponResponseDto(
      success: tkwfDecodeBool(json['success'], 'ExchangeCouponResponseDto.success'),
      errorMessage: json['errorMessage'] == null ? null : tkwfDecodeString(json['errorMessage'], 'ExchangeCouponResponseDto.errorMessage'),
      couponAssignmentId: json['couponAssignmentId'] == null ? null : tkwfDecodeInt(json['couponAssignmentId'], 'ExchangeCouponResponseDto.couponAssignmentId'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'success': success,
      if (errorMessage != null) 'errorMessage': errorMessage,
      if (couponAssignmentId != null) 'couponAssignmentId': couponAssignmentId,
    };
  }
}

class ExchangePointsRequestDtoInput {
  const ExchangePointsRequestDtoInput({
    required this.requestId,
    required this.memberUId,
    required this.exchangeRuleId,
    required this.pointsType,
  });

  final String requestId;
  final String memberUId;
  final int exchangeRuleId;
  final String pointsType;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'requestId': 'requestId',
    'memberUId': 'memberUId',
    'exchangeRuleId': 'exchangeRuleId',
    'pointsType': 'pointsType',
  };

  factory ExchangePointsRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return ExchangePointsRequestDtoInput(
      requestId: tkwfDecodeString(json['requestId'], 'ExchangePointsRequestDtoInput.requestId'),
      memberUId: tkwfDecodeString(json['memberUId'], 'ExchangePointsRequestDtoInput.memberUId'),
      exchangeRuleId: tkwfDecodeInt(json['exchangeRuleId'], 'ExchangePointsRequestDtoInput.exchangeRuleId'),
      pointsType: tkwfDecodeString(json['pointsType'], 'ExchangePointsRequestDtoInput.pointsType'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'requestId': requestId,
      'memberUId': memberUId,
      'exchangeRuleId': exchangeRuleId,
      'pointsType': pointsType,
    };
  }
}

class ExchangePointsResponseDto {
  const ExchangePointsResponseDto({
    required this.success,
    this.errorMessage,
    this.couponAssignmentId,
    required this.pointsBalanceAfter,
  });

  final bool success;
  final String? errorMessage;
  final int? couponAssignmentId;
  final String pointsBalanceAfter;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'success': 'success',
    'errorMessage': 'errorMessage',
    'couponAssignmentId': 'couponAssignmentId',
    'pointsBalanceAfter': 'pointsBalanceAfter',
  };

  factory ExchangePointsResponseDto.fromJson(Map<String, dynamic> json) {
    return ExchangePointsResponseDto(
      success: tkwfDecodeBool(json['success'], 'ExchangePointsResponseDto.success'),
      errorMessage: json['errorMessage'] == null ? null : tkwfDecodeString(json['errorMessage'], 'ExchangePointsResponseDto.errorMessage'),
      couponAssignmentId: json['couponAssignmentId'] == null ? null : tkwfDecodeInt(json['couponAssignmentId'], 'ExchangePointsResponseDto.couponAssignmentId'),
      pointsBalanceAfter: tkwfDecodeDecimal(json['pointsBalanceAfter'], 'ExchangePointsResponseDto.pointsBalanceAfter'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'success': success,
      if (errorMessage != null) 'errorMessage': errorMessage,
      if (couponAssignmentId != null) 'couponAssignmentId': couponAssignmentId,
      'pointsBalanceAfter': pointsBalanceAfter,
    };
  }
}

class ExtensionEntry {
  const ExtensionEntry({
    required this.key,
    this.value,
  });

  final String key;
  final String? value;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'key': 'key',
    'value': 'value',
  };

  factory ExtensionEntry.fromJson(Map<String, dynamic> json) {
    return ExtensionEntry(
      key: tkwfDecodeString(json['key'], 'ExtensionEntry.key'),
      value: json['value'] == null ? null : tkwfDecodeString(json['value'], 'ExtensionEntry.value'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'key': key,
      if (value != null) 'value': value,
    };
  }
}

class ExtensionEntryInput {
  const ExtensionEntryInput({
    required this.key,
    this.value,
  });

  final String key;
  final String? value;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'key': 'key',
    'value': 'value',
  };

  factory ExtensionEntryInput.fromJson(Map<String, dynamic> json) {
    return ExtensionEntryInput(
      key: tkwfDecodeString(json['key'], 'ExtensionEntryInput.key'),
      value: json['value'] == null ? null : tkwfDecodeString(json['value'], 'ExtensionEntryInput.value'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'key': key,
      if (value != null) 'value': value,
    };
  }
}

class ExternalTicketRedeemRequestInput {
  const ExternalTicketRedeemRequestInput({
    required this.ticket,
  });

  final String ticket;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'ticket': 'ticket',
  };

  factory ExternalTicketRedeemRequestInput.fromJson(Map<String, dynamic> json) {
    return ExternalTicketRedeemRequestInput(
      ticket: tkwfDecodeString(json['ticket'], 'ExternalTicketRedeemRequestInput.ticket'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'ticket': ticket,
    };
  }
}

class FeatureDefinition {
  const FeatureDefinition({
    required this.name,
    this.displayName,
    this.description,
    this.group,
    required this.valueType,
    this.defaultValue,
    this.allowedProviders,
  });

  final String name;
  final String? displayName;
  final String? description;
  final String? group;
  final FeatureValueType valueType;
  final String? defaultValue;
  final List<String>? allowedProviders;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'name': 'name',
    'displayName': 'displayName',
    'description': 'description',
    'group': 'group',
    'valueType': 'valueType',
    'defaultValue': 'defaultValue',
    'allowedProviders': 'allowedProviders',
  };

  factory FeatureDefinition.fromJson(Map<String, dynamic> json) {
    return FeatureDefinition(
      name: tkwfDecodeString(json['name'], 'FeatureDefinition.name'),
      displayName: json['displayName'] == null ? null : tkwfDecodeString(json['displayName'], 'FeatureDefinition.displayName'),
      description: json['description'] == null ? null : tkwfDecodeString(json['description'], 'FeatureDefinition.description'),
      group: json['group'] == null ? null : tkwfDecodeString(json['group'], 'FeatureDefinition.group'),
      valueType: FeatureValueType.fromWire(tkwfDecodeString(json['valueType'], 'FeatureDefinition.valueType')),
      defaultValue: json['defaultValue'] == null ? null : tkwfDecodeString(json['defaultValue'], 'FeatureDefinition.defaultValue'),
      allowedProviders: json['allowedProviders'] == null ? null : tkwfDecodeListOf<String>(json['allowedProviders'], 'FeatureDefinition.allowedProviders', (item, itemPath) => tkwfDecodeString(item, itemPath)),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'name': name,
      if (displayName != null) 'displayName': displayName,
      if (description != null) 'description': description,
      if (group != null) 'group': group,
      'valueType': valueType.toJson(),
      if (defaultValue != null) 'defaultValue': defaultValue,
      if (allowedProviders != null) 'allowedProviders': allowedProviders,
    };
  }
}

class FeatureValueEntity {
  const FeatureValueEntity({
    required this.id,
    required this.name,
    this.value,
    required this.providerName,
    this.providerKey,
    this.description,
    required this.isVisibleToClients,
    required this.createTime,
    required this.updateTime,
    required this.isFromPersistentSource,
  });

  final int id;
  final String name;
  final String? value;
  final String providerName;
  final String? providerKey;
  final String? description;
  final bool isVisibleToClients;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'name': 'name',
    'value': 'value',
    'providerName': 'providerName',
    'providerKey': 'providerKey',
    'description': 'description',
    'isVisibleToClients': 'isVisibleToClients',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory FeatureValueEntity.fromJson(Map<String, dynamic> json) {
    return FeatureValueEntity(
      id: tkwfDecodeInt(json['id'], 'FeatureValueEntity.id'),
      name: tkwfDecodeString(json['name'], 'FeatureValueEntity.name'),
      value: json['value'] == null ? null : tkwfDecodeString(json['value'], 'FeatureValueEntity.value'),
      providerName: tkwfDecodeString(json['providerName'], 'FeatureValueEntity.providerName'),
      providerKey: json['providerKey'] == null ? null : tkwfDecodeString(json['providerKey'], 'FeatureValueEntity.providerKey'),
      description: json['description'] == null ? null : tkwfDecodeString(json['description'], 'FeatureValueEntity.description'),
      isVisibleToClients: tkwfDecodeBool(json['isVisibleToClients'], 'FeatureValueEntity.isVisibleToClients'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'FeatureValueEntity.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'FeatureValueEntity.updateTime'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'FeatureValueEntity.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      if (value != null) 'value': value,
      'providerName': providerName,
      if (providerKey != null) 'providerKey': providerKey,
      if (description != null) 'description': description,
      'isVisibleToClients': isVisibleToClients,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class FeatureValueEntityDto {
  const FeatureValueEntityDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.name,
    this.value,
    required this.providerName,
    this.providerKey,
    this.description,
    required this.isVisibleToClients,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String name;
  final String? value;
  final String providerName;
  final String? providerKey;
  final String? description;
  final bool isVisibleToClients;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'name': 'name',
    'value': 'value',
    'providerName': 'providerName',
    'providerKey': 'providerKey',
    'description': 'description',
    'isVisibleToClients': 'isVisibleToClients',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory FeatureValueEntityDto.fromJson(Map<String, dynamic> json) {
    return FeatureValueEntityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'FeatureValueEntityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'FeatureValueEntityDto.id'),
      name: tkwfDecodeString(json['name'], 'FeatureValueEntityDto.name'),
      value: json['value'] == null ? null : tkwfDecodeString(json['value'], 'FeatureValueEntityDto.value'),
      providerName: tkwfDecodeString(json['providerName'], 'FeatureValueEntityDto.providerName'),
      providerKey: json['providerKey'] == null ? null : tkwfDecodeString(json['providerKey'], 'FeatureValueEntityDto.providerKey'),
      description: json['description'] == null ? null : tkwfDecodeString(json['description'], 'FeatureValueEntityDto.description'),
      isVisibleToClients: tkwfDecodeBool(json['isVisibleToClients'], 'FeatureValueEntityDto.isVisibleToClients'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'FeatureValueEntityDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'FeatureValueEntityDto.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'name': name,
      if (value != null) 'value': value,
      'providerName': providerName,
      if (providerKey != null) 'providerKey': providerKey,
      if (description != null) 'description': description,
      'isVisibleToClients': isVisibleToClients,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class FederatedTicketPayload {
  const FederatedTicketPayload({
    required this.provider,
    required this.channelType,
    required this.channelId,
    this.channelAlias,
    required this.externalUserId,
    this.unionId,
    this.platformUid,
    required this.assurance,
    required this.iat,
    required this.exp,
    required this.jti,
    required this.extensions,
  });

  final String provider;
  final String channelType;
  final String channelId;
  final String? channelAlias;
  final String externalUserId;
  final String? unionId;
  final String? platformUid;
  final String assurance;
  final int iat;
  final int exp;
  final String jti;
  final List<KeyValuePairOfStringAndNullableString> extensions;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'provider': 'provider',
    'channelType': 'channelType',
    'channelId': 'channelId',
    'channelAlias': 'channelAlias',
    'externalUserId': 'externalUserId',
    'unionId': 'unionId',
    'platformUid': 'platformUid',
    'assurance': 'assurance',
    'iat': 'iat',
    'exp': 'exp',
    'jti': 'jti',
    'extensions': 'extensions',
  };

  factory FederatedTicketPayload.fromJson(Map<String, dynamic> json) {
    return FederatedTicketPayload(
      provider: tkwfDecodeString(json['provider'], 'FederatedTicketPayload.provider'),
      channelType: tkwfDecodeString(json['channelType'], 'FederatedTicketPayload.channelType'),
      channelId: tkwfDecodeString(json['channelId'], 'FederatedTicketPayload.channelId'),
      channelAlias: json['channelAlias'] == null ? null : tkwfDecodeString(json['channelAlias'], 'FederatedTicketPayload.channelAlias'),
      externalUserId: tkwfDecodeString(json['externalUserId'], 'FederatedTicketPayload.externalUserId'),
      unionId: json['unionId'] == null ? null : tkwfDecodeString(json['unionId'], 'FederatedTicketPayload.unionId'),
      platformUid: json['platformUid'] == null ? null : tkwfDecodeString(json['platformUid'], 'FederatedTicketPayload.platformUid'),
      assurance: tkwfDecodeString(json['assurance'], 'FederatedTicketPayload.assurance'),
      iat: tkwfDecodeInt(json['iat'], 'FederatedTicketPayload.iat'),
      exp: tkwfDecodeInt(json['exp'], 'FederatedTicketPayload.exp'),
      jti: tkwfDecodeString(json['jti'], 'FederatedTicketPayload.jti'),
      extensions: tkwfDecodeListOf<KeyValuePairOfStringAndNullableString>(json['extensions'], 'FederatedTicketPayload.extensions', (item, itemPath) => KeyValuePairOfStringAndNullableString.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'provider': provider,
      'channelType': channelType,
      'channelId': channelId,
      if (channelAlias != null) 'channelAlias': channelAlias,
      'externalUserId': externalUserId,
      if (unionId != null) 'unionId': unionId,
      if (platformUid != null) 'platformUid': platformUid,
      'assurance': assurance,
      'iat': iat,
      'exp': exp,
      'jti': jti,
      'extensions': extensions.map((e) => e.toJson()).toList(),
    };
  }
}

class GenderEnumOperationFilterInput {
  const GenderEnumOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
  });

  final GenderEnum? eq;
  final GenderEnum? neq;
  final List<GenderEnum>? in_;
  final List<GenderEnum>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
  };

  factory GenderEnumOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return GenderEnumOperationFilterInput(
      eq: json['eq'] == null ? null : GenderEnum.fromWire(tkwfDecodeString(json['eq'], 'GenderEnumOperationFilterInput.eq')),
      neq: json['neq'] == null ? null : GenderEnum.fromWire(tkwfDecodeString(json['neq'], 'GenderEnumOperationFilterInput.neq')),
      in_: json['in'] == null ? null : tkwfDecodeListOf<GenderEnum>(json['in'], 'GenderEnumOperationFilterInput.in', (item, itemPath) => GenderEnum.fromWire(tkwfDecodeString(item, itemPath))),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<GenderEnum>(json['nin'], 'GenderEnumOperationFilterInput.nin', (item, itemPath) => GenderEnum.fromWire(tkwfDecodeString(item, itemPath))),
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

class GetActivityDetailRequestDtoInput {
  const GetActivityDetailRequestDtoInput({
    required this.memberUId,
    required this.activityId,
  });

  final String memberUId;
  final int activityId;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'memberUId': 'memberUId',
    'activityId': 'activityId',
  };

  factory GetActivityDetailRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return GetActivityDetailRequestDtoInput(
      memberUId: tkwfDecodeString(json['memberUId'], 'GetActivityDetailRequestDtoInput.memberUId'),
      activityId: tkwfDecodeInt(json['activityId'], 'GetActivityDetailRequestDtoInput.activityId'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'memberUId': memberUId,
      'activityId': activityId,
    };
  }
}

class GetActivityDetailResponseDto {
  const GetActivityDetailResponseDto({
    required this.success,
    this.errorMessage,
    this.activity,
    this.prizes,
    this.participationStatus,
    required this.canParticipate,
  });

  final bool success;
  final String? errorMessage;
  final ActivityDefinitionDto? activity;
  final List<ActivityPrizeDto>? prizes;
  final String? participationStatus;
  final bool canParticipate;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'success': 'success',
    'errorMessage': 'errorMessage',
    'activity': 'activity',
    'prizes': 'prizes',
    'participationStatus': 'participationStatus',
    'canParticipate': 'canParticipate',
  };

  factory GetActivityDetailResponseDto.fromJson(Map<String, dynamic> json) {
    return GetActivityDetailResponseDto(
      success: tkwfDecodeBool(json['success'], 'GetActivityDetailResponseDto.success'),
      errorMessage: json['errorMessage'] == null ? null : tkwfDecodeString(json['errorMessage'], 'GetActivityDetailResponseDto.errorMessage'),
      activity: json['activity'] == null ? null : ActivityDefinitionDto.fromJson(tkwfDecodeMap(json['activity'], 'GetActivityDetailResponseDto.activity')),
      prizes: json['prizes'] == null ? null : tkwfDecodeListOf<ActivityPrizeDto>(json['prizes'], 'GetActivityDetailResponseDto.prizes', (item, itemPath) => ActivityPrizeDto.fromJson(tkwfDecodeMap(item, itemPath))),
      participationStatus: json['participationStatus'] == null ? null : tkwfDecodeString(json['participationStatus'], 'GetActivityDetailResponseDto.participationStatus'),
      canParticipate: tkwfDecodeBool(json['canParticipate'], 'GetActivityDetailResponseDto.canParticipate'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'success': success,
      if (errorMessage != null) 'errorMessage': errorMessage,
      if (activity != null) 'activity': activity!.toJson(),
      if (prizes != null) 'prizes': prizes!.map((e) => e.toJson()).toList(),
      if (participationStatus != null) 'participationStatus': participationStatus,
      'canParticipate': canParticipate,
    };
  }
}

class GetActivityListRequestDtoInput {
  const GetActivityListRequestDtoInput({
    required this.memberUId,
    this.category,
  });

  final String memberUId;
  final ActivityCategoryEnum? category;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'memberUId': 'memberUId',
    'category': 'category',
  };

  factory GetActivityListRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return GetActivityListRequestDtoInput(
      memberUId: tkwfDecodeString(json['memberUId'], 'GetActivityListRequestDtoInput.memberUId'),
      category: json['category'] == null ? null : ActivityCategoryEnum.fromWire(tkwfDecodeString(json['category'], 'GetActivityListRequestDtoInput.category')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'memberUId': memberUId,
      if (category != null) 'category': category!.toJson(),
    };
  }
}

class GetActivityListResponseDto {
  const GetActivityListResponseDto({
    required this.gridActivities,
    required this.listActivities,
    required this.dailyTasks,
  });

  final List<ActivityDefinitionDto> gridActivities;
  final List<ActivityDefinitionDto> listActivities;
  final List<ActivityDefinitionDto> dailyTasks;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'gridActivities': 'gridActivities',
    'listActivities': 'listActivities',
    'dailyTasks': 'dailyTasks',
  };

  factory GetActivityListResponseDto.fromJson(Map<String, dynamic> json) {
    return GetActivityListResponseDto(
      gridActivities: tkwfDecodeListOf<ActivityDefinitionDto>(json['gridActivities'], 'GetActivityListResponseDto.gridActivities', (item, itemPath) => ActivityDefinitionDto.fromJson(tkwfDecodeMap(item, itemPath))),
      listActivities: tkwfDecodeListOf<ActivityDefinitionDto>(json['listActivities'], 'GetActivityListResponseDto.listActivities', (item, itemPath) => ActivityDefinitionDto.fromJson(tkwfDecodeMap(item, itemPath))),
      dailyTasks: tkwfDecodeListOf<ActivityDefinitionDto>(json['dailyTasks'], 'GetActivityListResponseDto.dailyTasks', (item, itemPath) => ActivityDefinitionDto.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'gridActivities': gridActivities.map((e) => e.toJson()).toList(),
      'listActivities': listActivities.map((e) => e.toJson()).toList(),
      'dailyTasks': dailyTasks.map((e) => e.toJson()).toList(),
    };
  }
}

class GetBalanceActivitiesRequestDtoInput {
  const GetBalanceActivitiesRequestDtoInput({
    required this.memberUId,
  });

  final String memberUId;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'memberUId': 'memberUId',
  };

  factory GetBalanceActivitiesRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return GetBalanceActivitiesRequestDtoInput(
      memberUId: tkwfDecodeString(json['memberUId'], 'GetBalanceActivitiesRequestDtoInput.memberUId'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'memberUId': memberUId,
    };
  }
}

class GetBalanceActivitiesResponseDto {
  const GetBalanceActivitiesResponseDto({
    required this.activityDescription,
    required this.activities,
  });

  final String activityDescription;
  final List<BalanceActivityDto> activities;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'activityDescription': 'activityDescription',
    'activities': 'activities',
  };

  factory GetBalanceActivitiesResponseDto.fromJson(Map<String, dynamic> json) {
    return GetBalanceActivitiesResponseDto(
      activityDescription: tkwfDecodeString(json['activityDescription'], 'GetBalanceActivitiesResponseDto.activityDescription'),
      activities: tkwfDecodeListOf<BalanceActivityDto>(json['activities'], 'GetBalanceActivitiesResponseDto.activities', (item, itemPath) => BalanceActivityDto.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'activityDescription': activityDescription,
      'activities': activities.map((e) => e.toJson()).toList(),
    };
  }
}

class GetBalanceLogsRequestDtoInput {
  const GetBalanceLogsRequestDtoInput({
    required this.memberUId,
    required this.pageNumber,
    required this.pageSize,
  });

  final String memberUId;
  final int pageNumber;
  final int pageSize;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'memberUId': 'memberUId',
    'pageNumber': 'pageNumber',
    'pageSize': 'pageSize',
  };

  factory GetBalanceLogsRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return GetBalanceLogsRequestDtoInput(
      memberUId: tkwfDecodeString(json['memberUId'], 'GetBalanceLogsRequestDtoInput.memberUId'),
      pageNumber: tkwfDecodeInt(json['pageNumber'], 'GetBalanceLogsRequestDtoInput.pageNumber'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'GetBalanceLogsRequestDtoInput.pageSize'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'memberUId': memberUId,
      'pageNumber': pageNumber,
      'pageSize': pageSize,
    };
  }
}

class GetBalanceLogsResponseDto {
  const GetBalanceLogsResponseDto({
    required this.balance,
    required this.totalRecharge,
    required this.totalConsumption,
    required this.items,
    required this.totalCount,
  });

  final String balance;
  final String totalRecharge;
  final String totalConsumption;
  final List<BalanceLogDto> items;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'balance': 'balance',
    'totalRecharge': 'totalRecharge',
    'totalConsumption': 'totalConsumption',
    'items': 'items',
    'totalCount': 'totalCount',
  };

  factory GetBalanceLogsResponseDto.fromJson(Map<String, dynamic> json) {
    return GetBalanceLogsResponseDto(
      balance: tkwfDecodeDecimal(json['balance'], 'GetBalanceLogsResponseDto.balance'),
      totalRecharge: tkwfDecodeDecimal(json['totalRecharge'], 'GetBalanceLogsResponseDto.totalRecharge'),
      totalConsumption: tkwfDecodeDecimal(json['totalConsumption'], 'GetBalanceLogsResponseDto.totalConsumption'),
      items: tkwfDecodeListOf<BalanceLogDto>(json['items'], 'GetBalanceLogsResponseDto.items', (item, itemPath) => BalanceLogDto.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'GetBalanceLogsResponseDto.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'balance': balance,
      'totalRecharge': totalRecharge,
      'totalConsumption': totalConsumption,
      'items': items.map((e) => e.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class GetClaimCenterRequestDtoInput {
  const GetClaimCenterRequestDtoInput({
    required this.memberUId,
    required this.pageNumber,
    required this.pageSize,
  });

  final String memberUId;
  final int pageNumber;
  final int pageSize;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'memberUId': 'memberUId',
    'pageNumber': 'pageNumber',
    'pageSize': 'pageSize',
  };

  factory GetClaimCenterRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return GetClaimCenterRequestDtoInput(
      memberUId: tkwfDecodeString(json['memberUId'], 'GetClaimCenterRequestDtoInput.memberUId'),
      pageNumber: tkwfDecodeInt(json['pageNumber'], 'GetClaimCenterRequestDtoInput.pageNumber'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'GetClaimCenterRequestDtoInput.pageSize'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'memberUId': memberUId,
      'pageNumber': pageNumber,
      'pageSize': pageSize,
    };
  }
}

class GetCouponDefinitionListResponseDto {
  const GetCouponDefinitionListResponseDto({
    required this.items,
    required this.totalCount,
  });

  final List<CouponDefinitionDto> items;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'totalCount': 'totalCount',
  };

  factory GetCouponDefinitionListResponseDto.fromJson(Map<String, dynamic> json) {
    return GetCouponDefinitionListResponseDto(
      items: tkwfDecodeListOf<CouponDefinitionDto>(json['items'], 'GetCouponDefinitionListResponseDto.items', (item, itemPath) => CouponDefinitionDto.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'GetCouponDefinitionListResponseDto.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class GetCouponDetailRequestDtoInput {
  const GetCouponDetailRequestDtoInput({
    required this.memberUId,
    required this.couponAssignmentId,
  });

  final String memberUId;
  final int couponAssignmentId;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'memberUId': 'memberUId',
    'couponAssignmentId': 'couponAssignmentId',
  };

  factory GetCouponDetailRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return GetCouponDetailRequestDtoInput(
      memberUId: tkwfDecodeString(json['memberUId'], 'GetCouponDetailRequestDtoInput.memberUId'),
      couponAssignmentId: tkwfDecodeInt(json['couponAssignmentId'], 'GetCouponDetailRequestDtoInput.couponAssignmentId'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'memberUId': memberUId,
      'couponAssignmentId': couponAssignmentId,
    };
  }
}

class GetCouponDetailResponseDto {
  const GetCouponDetailResponseDto({
    required this.couponDetail,
    this.redemption,
  });

  final CouponAssignmentDto couponDetail;
  final RedemptionDto? redemption;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'couponDetail': 'couponDetail',
    'redemption': 'redemption',
  };

  factory GetCouponDetailResponseDto.fromJson(Map<String, dynamic> json) {
    return GetCouponDetailResponseDto(
      couponDetail: CouponAssignmentDto.fromJson(tkwfDecodeMap(json['couponDetail'], 'GetCouponDetailResponseDto.couponDetail')),
      redemption: json['redemption'] == null ? null : RedemptionDto.fromJson(tkwfDecodeMap(json['redemption'], 'GetCouponDetailResponseDto.redemption')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'couponDetail': couponDetail.toJson(),
      if (redemption != null) 'redemption': redemption!.toJson(),
    };
  }
}

class GetCouponListResponseDto {
  const GetCouponListResponseDto({
    required this.items,
    required this.totalCount,
  });

  final List<CouponAssignmentDto> items;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'totalCount': 'totalCount',
  };

  factory GetCouponListResponseDto.fromJson(Map<String, dynamic> json) {
    return GetCouponListResponseDto(
      items: tkwfDecodeListOf<CouponAssignmentDto>(json['items'], 'GetCouponListResponseDto.items', (item, itemPath) => CouponAssignmentDto.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'GetCouponListResponseDto.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class GetExchangeRequestDtoInput {
  const GetExchangeRequestDtoInput({
    required this.memberUId,
    required this.pageNumber,
    required this.pageSize,
  });

  final String memberUId;
  final int pageNumber;
  final int pageSize;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'memberUId': 'memberUId',
    'pageNumber': 'pageNumber',
    'pageSize': 'pageSize',
  };

  factory GetExchangeRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return GetExchangeRequestDtoInput(
      memberUId: tkwfDecodeString(json['memberUId'], 'GetExchangeRequestDtoInput.memberUId'),
      pageNumber: tkwfDecodeInt(json['pageNumber'], 'GetExchangeRequestDtoInput.pageNumber'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'GetExchangeRequestDtoInput.pageSize'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'memberUId': memberUId,
      'pageNumber': pageNumber,
      'pageSize': pageSize,
    };
  }
}

class GetInviteRecordsRequestDtoInput {
  const GetInviteRecordsRequestDtoInput({
    required this.memberUId,
    required this.shareActivityId,
  });

  final String memberUId;
  final int shareActivityId;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'memberUId': 'memberUId',
    'shareActivityId': 'shareActivityId',
  };

  factory GetInviteRecordsRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return GetInviteRecordsRequestDtoInput(
      memberUId: tkwfDecodeString(json['memberUId'], 'GetInviteRecordsRequestDtoInput.memberUId'),
      shareActivityId: tkwfDecodeInt(json['shareActivityId'], 'GetInviteRecordsRequestDtoInput.shareActivityId'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'memberUId': memberUId,
      'shareActivityId': shareActivityId,
    };
  }
}

class GetInviteRecordsResponseDto {
  const GetInviteRecordsResponseDto({
    required this.inviteRecords,
    required this.inviteCount,
    this.ranking,
  });

  final List<ShareInviteRecordDto> inviteRecords;
  final int inviteCount;
  final int? ranking;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'inviteRecords': 'inviteRecords',
    'inviteCount': 'inviteCount',
    'ranking': 'ranking',
  };

  factory GetInviteRecordsResponseDto.fromJson(Map<String, dynamic> json) {
    return GetInviteRecordsResponseDto(
      inviteRecords: tkwfDecodeListOf<ShareInviteRecordDto>(json['inviteRecords'], 'GetInviteRecordsResponseDto.inviteRecords', (item, itemPath) => ShareInviteRecordDto.fromJson(tkwfDecodeMap(item, itemPath))),
      inviteCount: tkwfDecodeInt(json['inviteCount'], 'GetInviteRecordsResponseDto.inviteCount'),
      ranking: json['ranking'] == null ? null : tkwfDecodeInt(json['ranking'], 'GetInviteRecordsResponseDto.ranking'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'inviteRecords': inviteRecords.map((e) => e.toJson()).toList(),
      'inviteCount': inviteCount,
      if (ranking != null) 'ranking': ranking,
    };
  }
}

class GetLotteryRecordsRequestDtoInput {
  const GetLotteryRecordsRequestDtoInput({
    required this.memberUId,
    required this.lotteryActivityId,
    required this.pageNumber,
    required this.pageSize,
  });

  final String memberUId;
  final int lotteryActivityId;
  final int pageNumber;
  final int pageSize;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'memberUId': 'memberUId',
    'lotteryActivityId': 'lotteryActivityId',
    'pageNumber': 'pageNumber',
    'pageSize': 'pageSize',
  };

  factory GetLotteryRecordsRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return GetLotteryRecordsRequestDtoInput(
      memberUId: tkwfDecodeString(json['memberUId'], 'GetLotteryRecordsRequestDtoInput.memberUId'),
      lotteryActivityId: tkwfDecodeInt(json['lotteryActivityId'], 'GetLotteryRecordsRequestDtoInput.lotteryActivityId'),
      pageNumber: tkwfDecodeInt(json['pageNumber'], 'GetLotteryRecordsRequestDtoInput.pageNumber'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'GetLotteryRecordsRequestDtoInput.pageSize'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'memberUId': memberUId,
      'lotteryActivityId': lotteryActivityId,
      'pageNumber': pageNumber,
      'pageSize': pageSize,
    };
  }
}

class GetLotteryRecordsResponseDto {
  const GetLotteryRecordsResponseDto({
    required this.items,
    required this.totalCount,
  });

  final List<LotteryRecordItemDto> items;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'totalCount': 'totalCount',
  };

  factory GetLotteryRecordsResponseDto.fromJson(Map<String, dynamic> json) {
    return GetLotteryRecordsResponseDto(
      items: tkwfDecodeListOf<LotteryRecordItemDto>(json['items'], 'GetLotteryRecordsResponseDto.items', (item, itemPath) => LotteryRecordItemDto.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'GetLotteryRecordsResponseDto.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class GetMembersRequestDtoInput {
  const GetMembersRequestDtoInput({
    this.keyword,
    this.status,
    required this.pageNumber,
    required this.pageSize,
  });

  final String? keyword;
  final MemberStatusEnum? status;
  final int pageNumber;
  final int pageSize;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'keyword': 'keyword',
    'status': 'status',
    'pageNumber': 'pageNumber',
    'pageSize': 'pageSize',
  };

  factory GetMembersRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return GetMembersRequestDtoInput(
      keyword: json['keyword'] == null ? null : tkwfDecodeString(json['keyword'], 'GetMembersRequestDtoInput.keyword'),
      status: json['status'] == null ? null : MemberStatusEnum.fromWire(tkwfDecodeString(json['status'], 'GetMembersRequestDtoInput.status')),
      pageNumber: tkwfDecodeInt(json['pageNumber'], 'GetMembersRequestDtoInput.pageNumber'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'GetMembersRequestDtoInput.pageSize'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (keyword != null) 'keyword': keyword,
      if (status != null) 'status': status!.toJson(),
      'pageNumber': pageNumber,
      'pageSize': pageSize,
    };
  }
}

class GetMembersResponseDto {
  const GetMembersResponseDto({
    required this.items,
    required this.totalCount,
    required this.pageNumber,
    required this.pageSize,
  });

  final List<MemberInfoDto> items;
  final int totalCount;
  final int pageNumber;
  final int pageSize;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'totalCount': 'totalCount',
    'pageNumber': 'pageNumber',
    'pageSize': 'pageSize',
  };

  factory GetMembersResponseDto.fromJson(Map<String, dynamic> json) {
    return GetMembersResponseDto(
      items: tkwfDecodeListOf<MemberInfoDto>(json['items'], 'GetMembersResponseDto.items', (item, itemPath) => MemberInfoDto.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'GetMembersResponseDto.totalCount'),
      pageNumber: tkwfDecodeInt(json['pageNumber'], 'GetMembersResponseDto.pageNumber'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'GetMembersResponseDto.pageSize'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'totalCount': totalCount,
      'pageNumber': pageNumber,
      'pageSize': pageSize,
    };
  }
}

class GetMerchantBalanceLogsRequestDtoInput {
  const GetMerchantBalanceLogsRequestDtoInput({
    this.changeType,
    this.keyword,
    required this.pageNumber,
    required this.pageSize,
  });

  final BalanceChangeTypeEnum? changeType;
  final String? keyword;
  final int pageNumber;
  final int pageSize;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'changeType': 'changeType',
    'keyword': 'keyword',
    'pageNumber': 'pageNumber',
    'pageSize': 'pageSize',
  };

  factory GetMerchantBalanceLogsRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return GetMerchantBalanceLogsRequestDtoInput(
      changeType: json['changeType'] == null ? null : BalanceChangeTypeEnum.fromWire(tkwfDecodeString(json['changeType'], 'GetMerchantBalanceLogsRequestDtoInput.changeType')),
      keyword: json['keyword'] == null ? null : tkwfDecodeString(json['keyword'], 'GetMerchantBalanceLogsRequestDtoInput.keyword'),
      pageNumber: tkwfDecodeInt(json['pageNumber'], 'GetMerchantBalanceLogsRequestDtoInput.pageNumber'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'GetMerchantBalanceLogsRequestDtoInput.pageSize'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (changeType != null) 'changeType': changeType!.toJson(),
      if (keyword != null) 'keyword': keyword,
      'pageNumber': pageNumber,
      'pageSize': pageSize,
    };
  }
}

class GetMerchantBalanceLogsResponseDto {
  const GetMerchantBalanceLogsResponseDto({
    required this.items,
    required this.pageNumber,
    required this.pageSize,
    required this.totalCount,
  });

  final List<BalanceLogDto> items;
  final int pageNumber;
  final int pageSize;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'pageNumber': 'pageNumber',
    'pageSize': 'pageSize',
    'totalCount': 'totalCount',
  };

  factory GetMerchantBalanceLogsResponseDto.fromJson(Map<String, dynamic> json) {
    return GetMerchantBalanceLogsResponseDto(
      items: tkwfDecodeListOf<BalanceLogDto>(json['items'], 'GetMerchantBalanceLogsResponseDto.items', (item, itemPath) => BalanceLogDto.fromJson(tkwfDecodeMap(item, itemPath))),
      pageNumber: tkwfDecodeInt(json['pageNumber'], 'GetMerchantBalanceLogsResponseDto.pageNumber'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'GetMerchantBalanceLogsResponseDto.pageSize'),
      totalCount: tkwfDecodeInt(json['totalCount'], 'GetMerchantBalanceLogsResponseDto.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'totalCount': totalCount,
    };
  }
}

class GetMyCouponsRequestDtoInput {
  const GetMyCouponsRequestDtoInput({
    required this.memberUId,
    this.status,
    required this.pageNumber,
    required this.pageSize,
  });

  final String memberUId;
  final String? status;
  final int pageNumber;
  final int pageSize;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'memberUId': 'memberUId',
    'status': 'status',
    'pageNumber': 'pageNumber',
    'pageSize': 'pageSize',
  };

  factory GetMyCouponsRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return GetMyCouponsRequestDtoInput(
      memberUId: tkwfDecodeString(json['memberUId'], 'GetMyCouponsRequestDtoInput.memberUId'),
      status: json['status'] == null ? null : tkwfDecodeString(json['status'], 'GetMyCouponsRequestDtoInput.status'),
      pageNumber: tkwfDecodeInt(json['pageNumber'], 'GetMyCouponsRequestDtoInput.pageNumber'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'GetMyCouponsRequestDtoInput.pageSize'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'memberUId': memberUId,
      if (status != null) 'status': status,
      'pageNumber': pageNumber,
      'pageSize': pageSize,
    };
  }
}

class GetPointsLogsRequestDtoInput {
  const GetPointsLogsRequestDtoInput({
    required this.memberUId,
    required this.pointsType,
    required this.pageNumber,
    required this.pageSize,
  });

  final String memberUId;
  final String pointsType;
  final int pageNumber;
  final int pageSize;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'memberUId': 'memberUId',
    'pointsType': 'pointsType',
    'pageNumber': 'pageNumber',
    'pageSize': 'pageSize',
  };

  factory GetPointsLogsRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return GetPointsLogsRequestDtoInput(
      memberUId: tkwfDecodeString(json['memberUId'], 'GetPointsLogsRequestDtoInput.memberUId'),
      pointsType: tkwfDecodeString(json['pointsType'], 'GetPointsLogsRequestDtoInput.pointsType'),
      pageNumber: tkwfDecodeInt(json['pageNumber'], 'GetPointsLogsRequestDtoInput.pageNumber'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'GetPointsLogsRequestDtoInput.pageSize'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'memberUId': memberUId,
      'pointsType': pointsType,
      'pageNumber': pageNumber,
      'pageSize': pageSize,
    };
  }
}

class GetPointsLogsResponseDto {
  const GetPointsLogsResponseDto({
    required this.items,
    required this.totalCount,
    required this.activePointsBalance,
    required this.consumptionPointsBalance,
  });

  final List<MemberPointsLogDto> items;
  final int totalCount;
  final String activePointsBalance;
  final String consumptionPointsBalance;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'totalCount': 'totalCount',
    'activePointsBalance': 'activePointsBalance',
    'consumptionPointsBalance': 'consumptionPointsBalance',
  };

  factory GetPointsLogsResponseDto.fromJson(Map<String, dynamic> json) {
    return GetPointsLogsResponseDto(
      items: tkwfDecodeListOf<MemberPointsLogDto>(json['items'], 'GetPointsLogsResponseDto.items', (item, itemPath) => MemberPointsLogDto.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'GetPointsLogsResponseDto.totalCount'),
      activePointsBalance: tkwfDecodeDecimal(json['activePointsBalance'], 'GetPointsLogsResponseDto.activePointsBalance'),
      consumptionPointsBalance: tkwfDecodeDecimal(json['consumptionPointsBalance'], 'GetPointsLogsResponseDto.consumptionPointsBalance'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'totalCount': totalCount,
      'activePointsBalance': activePointsBalance,
      'consumptionPointsBalance': consumptionPointsBalance,
    };
  }
}

class GrantView {
  const GrantView({
    required this.appId,
    required this.scopes,
    this.validUntil,
    required this.source,
    required this.status,
  });

  final String appId;
  final List<String> scopes;
  final DateTime? validUntil;
  final String source;
  final int status;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'appId': 'appId',
    'scopes': 'scopes',
    'validUntil': 'validUntil',
    'source': 'source',
    'status': 'status',
  };

  factory GrantView.fromJson(Map<String, dynamic> json) {
    return GrantView(
      appId: tkwfDecodeString(json['appId'], 'GrantView.appId'),
      scopes: tkwfDecodeListOf<String>(json['scopes'], 'GrantView.scopes', (item, itemPath) => tkwfDecodeString(item, itemPath)),
      validUntil: json['validUntil'] == null ? null : tkwfDecodeDateTime(json['validUntil'], 'GrantView.validUntil'),
      source: tkwfDecodeString(json['source'], 'GrantView.source'),
      status: tkwfDecodeInt(json['status'], 'GrantView.status'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'appId': appId,
      'scopes': scopes,
      if (validUntil != null) 'validUntil': tkwfEncodeDateTime(validUntil!),
      'source': source,
      'status': status,
    };
  }
}

class GrantsResponse {
  const GrantsResponse({
    required this.grants,
  });

  final List<GrantView> grants;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'grants': 'grants',
  };

  factory GrantsResponse.fromJson(Map<String, dynamic> json) {
    return GrantsResponse(
      grants: tkwfDecodeListOf<GrantView>(json['grants'], 'GrantsResponse.grants', (item, itemPath) => GrantView.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'grants': grants.map((e) => e.toJson()).toList(),
    };
  }
}

class ImportBatch {
  const ImportBatch({
    required this.id,
    required this.uId,
    required this.storeUid,
    required this.storeName,
    required this.fileHash,
    required this.fileName,
    required this.totalCount,
    required this.successCount,
    required this.failCount,
    required this.errorMessageJson,
    required this.batchStatus,
    required this.operatorUid,
    required this.operatorName,
    required this.operateTime,
    required this.remark,
    required this.startDate,
    required this.endDate,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
    this.paymentLogs,
    required this.isFromPersistentSource,
  });

  final int id;
  final String uId;
  final String storeUid;
  final String storeName;
  final String fileHash;
  final String fileName;
  final int totalCount;
  final int successCount;
  final int failCount;
  final String errorMessageJson;
  final BatchStatusEnum batchStatus;
  final String operatorUid;
  final String operatorName;
  final DateTime operateTime;
  final String remark;
  final String startDate;
  final String endDate;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;
  final List<PaymentLog>? paymentLogs;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'fileHash': 'fileHash',
    'fileName': 'fileName',
    'totalCount': 'totalCount',
    'successCount': 'successCount',
    'failCount': 'failCount',
    'errorMessageJson': 'errorMessageJson',
    'batchStatus': 'batchStatus',
    'operatorUid': 'operatorUid',
    'operatorName': 'operatorName',
    'operateTime': 'operateTime',
    'remark': 'remark',
    'startDate': 'startDate',
    'endDate': 'endDate',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'paymentLogs': 'paymentLogs',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory ImportBatch.fromJson(Map<String, dynamic> json) {
    return ImportBatch(
      id: tkwfDecodeInt(json['id'], 'ImportBatch.id'),
      uId: tkwfDecodeString(json['uId'], 'ImportBatch.uId'),
      storeUid: tkwfDecodeString(json['storeUid'], 'ImportBatch.storeUid'),
      storeName: tkwfDecodeString(json['storeName'], 'ImportBatch.storeName'),
      fileHash: tkwfDecodeString(json['fileHash'], 'ImportBatch.fileHash'),
      fileName: tkwfDecodeString(json['fileName'], 'ImportBatch.fileName'),
      totalCount: tkwfDecodeInt(json['totalCount'], 'ImportBatch.totalCount'),
      successCount: tkwfDecodeInt(json['successCount'], 'ImportBatch.successCount'),
      failCount: tkwfDecodeInt(json['failCount'], 'ImportBatch.failCount'),
      errorMessageJson: tkwfDecodeString(json['errorMessageJson'], 'ImportBatch.errorMessageJson'),
      batchStatus: BatchStatusEnum.fromWire(tkwfDecodeString(json['batchStatus'], 'ImportBatch.batchStatus')),
      operatorUid: tkwfDecodeString(json['operatorUid'], 'ImportBatch.operatorUid'),
      operatorName: tkwfDecodeString(json['operatorName'], 'ImportBatch.operatorName'),
      operateTime: tkwfDecodeDateTime(json['operateTime'], 'ImportBatch.operateTime'),
      remark: tkwfDecodeString(json['remark'], 'ImportBatch.remark'),
      startDate: tkwfDecodeString(json['startDate'], 'ImportBatch.startDate'),
      endDate: tkwfDecodeString(json['endDate'], 'ImportBatch.endDate'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'ImportBatch.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'ImportBatch.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'ImportBatch.isDeleted'),
      paymentLogs: json['paymentLogs'] == null ? null : tkwfDecodeListOf<PaymentLog>(json['paymentLogs'], 'ImportBatch.paymentLogs', (item, itemPath) => PaymentLog.fromJson(tkwfDecodeMap(item, itemPath))),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ImportBatch.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'uId': uId,
      'storeUid': storeUid,
      'storeName': storeName,
      'fileHash': fileHash,
      'fileName': fileName,
      'totalCount': totalCount,
      'successCount': successCount,
      'failCount': failCount,
      'errorMessageJson': errorMessageJson,
      'batchStatus': batchStatus.toJson(),
      'operatorUid': operatorUid,
      'operatorName': operatorName,
      'operateTime': tkwfEncodeDateTime(operateTime),
      'remark': remark,
      'startDate': startDate,
      'endDate': endDate,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
      if (paymentLogs != null) 'paymentLogs': paymentLogs!.map((e) => e.toJson()).toList(),
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class ImportBatchAggregate {
  const ImportBatchAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final ImportBatchSumFields? sum;
  final ImportBatchAvgFields? avg;
  final ImportBatchMinFields? min;
  final ImportBatchMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory ImportBatchAggregate.fromJson(Map<String, dynamic> json) {
    return ImportBatchAggregate(
      count: tkwfDecodeInt(json['count'], 'ImportBatchAggregate.count'),
      sum: json['sum'] == null ? null : ImportBatchSumFields.fromJson(tkwfDecodeMap(json['sum'], 'ImportBatchAggregate.sum')),
      avg: json['avg'] == null ? null : ImportBatchAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'ImportBatchAggregate.avg')),
      min: json['min'] == null ? null : ImportBatchMinFields.fromJson(tkwfDecodeMap(json['min'], 'ImportBatchAggregate.min')),
      max: json['max'] == null ? null : ImportBatchMaxFields.fromJson(tkwfDecodeMap(json['max'], 'ImportBatchAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class ImportBatchAvgFields {
  const ImportBatchAvgFields({
    this.id,
    this.totalCount,
    this.successCount,
    this.failCount,
  });

  final String? id;
  final String? totalCount;
  final String? successCount;
  final String? failCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalCount': 'totalCount',
    'successCount': 'successCount',
    'failCount': 'failCount',
  };

  factory ImportBatchAvgFields.fromJson(Map<String, dynamic> json) {
    return ImportBatchAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'ImportBatchAvgFields.id'),
      totalCount: json['totalCount'] == null ? null : tkwfDecodeDecimal(json['totalCount'], 'ImportBatchAvgFields.totalCount'),
      successCount: json['successCount'] == null ? null : tkwfDecodeDecimal(json['successCount'], 'ImportBatchAvgFields.successCount'),
      failCount: json['failCount'] == null ? null : tkwfDecodeDecimal(json['failCount'], 'ImportBatchAvgFields.failCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalCount != null) 'totalCount': totalCount,
      if (successCount != null) 'successCount': successCount,
      if (failCount != null) 'failCount': failCount,
    };
  }
}

class ImportBatchConnection {
  const ImportBatchConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<ImportBatchEdge>? edges;
  final List<ImportBatch?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory ImportBatchConnection.fromJson(Map<String, dynamic> json) {
    return ImportBatchConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'ImportBatchConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<ImportBatchEdge>(json['edges'], 'ImportBatchConnection.edges', (item, itemPath) => ImportBatchEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<ImportBatch?>(json['nodes'], 'ImportBatchConnection.nodes', (item, itemPath) => item == null ? null : ImportBatch.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'ImportBatchConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class ImportBatchDto {
  const ImportBatchDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.uId,
    required this.storeUid,
    required this.storeName,
    required this.fileHash,
    required this.fileName,
    required this.totalCount,
    required this.successCount,
    required this.failCount,
    required this.errorMessageJson,
    required this.batchStatus,
    required this.operatorUid,
    required this.operatorName,
    required this.operateTime,
    required this.remark,
    required this.startDate,
    required this.endDate,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String uId;
  final String storeUid;
  final String storeName;
  final String fileHash;
  final String fileName;
  final int totalCount;
  final int successCount;
  final int failCount;
  final String errorMessageJson;
  final BatchStatusEnum batchStatus;
  final String operatorUid;
  final String operatorName;
  final DateTime operateTime;
  final String remark;
  final String startDate;
  final String endDate;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'uId': 'uId',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'fileHash': 'fileHash',
    'fileName': 'fileName',
    'totalCount': 'totalCount',
    'successCount': 'successCount',
    'failCount': 'failCount',
    'errorMessageJson': 'errorMessageJson',
    'batchStatus': 'batchStatus',
    'operatorUid': 'operatorUid',
    'operatorName': 'operatorName',
    'operateTime': 'operateTime',
    'remark': 'remark',
    'startDate': 'startDate',
    'endDate': 'endDate',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory ImportBatchDto.fromJson(Map<String, dynamic> json) {
    return ImportBatchDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ImportBatchDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'ImportBatchDto.id'),
      uId: tkwfDecodeString(json['uId'], 'ImportBatchDto.uId'),
      storeUid: tkwfDecodeString(json['storeUid'], 'ImportBatchDto.storeUid'),
      storeName: tkwfDecodeString(json['storeName'], 'ImportBatchDto.storeName'),
      fileHash: tkwfDecodeString(json['fileHash'], 'ImportBatchDto.fileHash'),
      fileName: tkwfDecodeString(json['fileName'], 'ImportBatchDto.fileName'),
      totalCount: tkwfDecodeInt(json['totalCount'], 'ImportBatchDto.totalCount'),
      successCount: tkwfDecodeInt(json['successCount'], 'ImportBatchDto.successCount'),
      failCount: tkwfDecodeInt(json['failCount'], 'ImportBatchDto.failCount'),
      errorMessageJson: tkwfDecodeString(json['errorMessageJson'], 'ImportBatchDto.errorMessageJson'),
      batchStatus: BatchStatusEnum.fromWire(tkwfDecodeString(json['batchStatus'], 'ImportBatchDto.batchStatus')),
      operatorUid: tkwfDecodeString(json['operatorUid'], 'ImportBatchDto.operatorUid'),
      operatorName: tkwfDecodeString(json['operatorName'], 'ImportBatchDto.operatorName'),
      operateTime: tkwfDecodeDateTime(json['operateTime'], 'ImportBatchDto.operateTime'),
      remark: tkwfDecodeString(json['remark'], 'ImportBatchDto.remark'),
      startDate: tkwfDecodeString(json['startDate'], 'ImportBatchDto.startDate'),
      endDate: tkwfDecodeString(json['endDate'], 'ImportBatchDto.endDate'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'ImportBatchDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'ImportBatchDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'ImportBatchDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'uId': uId,
      'storeUid': storeUid,
      'storeName': storeName,
      'fileHash': fileHash,
      'fileName': fileName,
      'totalCount': totalCount,
      'successCount': successCount,
      'failCount': failCount,
      'errorMessageJson': errorMessageJson,
      'batchStatus': batchStatus.toJson(),
      'operatorUid': operatorUid,
      'operatorName': operatorName,
      'operateTime': tkwfEncodeDateTime(operateTime),
      'remark': remark,
      'startDate': startDate,
      'endDate': endDate,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class ImportBatchEdge {
  const ImportBatchEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final ImportBatch? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory ImportBatchEdge.fromJson(Map<String, dynamic> json) {
    return ImportBatchEdge(
      cursor: tkwfDecodeString(json['cursor'], 'ImportBatchEdge.cursor'),
      node: json['node'] == null ? null : ImportBatch.fromJson(tkwfDecodeMap(json['node'], 'ImportBatchEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class ImportBatchFilterInput {
  const ImportBatchFilterInput({
    this.and,
    this.or,
    this.id,
    this.uId,
    this.storeUid,
    this.storeName,
    this.fileHash,
    this.fileName,
    this.totalCount,
    this.successCount,
    this.failCount,
    this.errorMessageJson,
    this.batchStatus,
    this.operatorUid,
    this.operatorName,
    this.operateTime,
    this.remark,
    this.startDate,
    this.endDate,
    this.createTime,
    this.updateTime,
    this.isDeleted,
    this.isFromPersistentSource,
  });

  final List<ImportBatchFilterInput>? and;
  final List<ImportBatchFilterInput>? or;
  final LongOperationFilterInput? id;
  final StringOperationFilterInput? uId;
  final StringOperationFilterInput? storeUid;
  final StringOperationFilterInput? storeName;
  final StringOperationFilterInput? fileHash;
  final StringOperationFilterInput? fileName;
  final IntOperationFilterInput? totalCount;
  final IntOperationFilterInput? successCount;
  final IntOperationFilterInput? failCount;
  final StringOperationFilterInput? errorMessageJson;
  final BatchStatusEnumOperationFilterInput? batchStatus;
  final StringOperationFilterInput? operatorUid;
  final StringOperationFilterInput? operatorName;
  final DateTimeOperationFilterInput? operateTime;
  final StringOperationFilterInput? remark;
  final LocalDateOperationFilterInput? startDate;
  final LocalDateOperationFilterInput? endDate;
  final DateTimeOperationFilterInput? createTime;
  final DateTimeOperationFilterInput? updateTime;
  final BooleanOperationFilterInput? isDeleted;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'uId': 'uId',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'fileHash': 'fileHash',
    'fileName': 'fileName',
    'totalCount': 'totalCount',
    'successCount': 'successCount',
    'failCount': 'failCount',
    'errorMessageJson': 'errorMessageJson',
    'batchStatus': 'batchStatus',
    'operatorUid': 'operatorUid',
    'operatorName': 'operatorName',
    'operateTime': 'operateTime',
    'remark': 'remark',
    'startDate': 'startDate',
    'endDate': 'endDate',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory ImportBatchFilterInput.fromJson(Map<String, dynamic> json) {
    return ImportBatchFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<ImportBatchFilterInput>(json['and'], 'ImportBatchFilterInput.and', (item, itemPath) => ImportBatchFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<ImportBatchFilterInput>(json['or'], 'ImportBatchFilterInput.or', (item, itemPath) => ImportBatchFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'ImportBatchFilterInput.id')),
      uId: json['uId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['uId'], 'ImportBatchFilterInput.uId')),
      storeUid: json['storeUid'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['storeUid'], 'ImportBatchFilterInput.storeUid')),
      storeName: json['storeName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['storeName'], 'ImportBatchFilterInput.storeName')),
      fileHash: json['fileHash'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['fileHash'], 'ImportBatchFilterInput.fileHash')),
      fileName: json['fileName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['fileName'], 'ImportBatchFilterInput.fileName')),
      totalCount: json['totalCount'] == null ? null : IntOperationFilterInput.fromJson(tkwfDecodeMap(json['totalCount'], 'ImportBatchFilterInput.totalCount')),
      successCount: json['successCount'] == null ? null : IntOperationFilterInput.fromJson(tkwfDecodeMap(json['successCount'], 'ImportBatchFilterInput.successCount')),
      failCount: json['failCount'] == null ? null : IntOperationFilterInput.fromJson(tkwfDecodeMap(json['failCount'], 'ImportBatchFilterInput.failCount')),
      errorMessageJson: json['errorMessageJson'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['errorMessageJson'], 'ImportBatchFilterInput.errorMessageJson')),
      batchStatus: json['batchStatus'] == null ? null : BatchStatusEnumOperationFilterInput.fromJson(tkwfDecodeMap(json['batchStatus'], 'ImportBatchFilterInput.batchStatus')),
      operatorUid: json['operatorUid'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['operatorUid'], 'ImportBatchFilterInput.operatorUid')),
      operatorName: json['operatorName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['operatorName'], 'ImportBatchFilterInput.operatorName')),
      operateTime: json['operateTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['operateTime'], 'ImportBatchFilterInput.operateTime')),
      remark: json['remark'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['remark'], 'ImportBatchFilterInput.remark')),
      startDate: json['startDate'] == null ? null : LocalDateOperationFilterInput.fromJson(tkwfDecodeMap(json['startDate'], 'ImportBatchFilterInput.startDate')),
      endDate: json['endDate'] == null ? null : LocalDateOperationFilterInput.fromJson(tkwfDecodeMap(json['endDate'], 'ImportBatchFilterInput.endDate')),
      createTime: json['createTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['createTime'], 'ImportBatchFilterInput.createTime')),
      updateTime: json['updateTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['updateTime'], 'ImportBatchFilterInput.updateTime')),
      isDeleted: json['isDeleted'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isDeleted'], 'ImportBatchFilterInput.isDeleted')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'ImportBatchFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (uId != null) 'uId': uId!.toJson(),
      if (storeUid != null) 'storeUid': storeUid!.toJson(),
      if (storeName != null) 'storeName': storeName!.toJson(),
      if (fileHash != null) 'fileHash': fileHash!.toJson(),
      if (fileName != null) 'fileName': fileName!.toJson(),
      if (totalCount != null) 'totalCount': totalCount!.toJson(),
      if (successCount != null) 'successCount': successCount!.toJson(),
      if (failCount != null) 'failCount': failCount!.toJson(),
      if (errorMessageJson != null) 'errorMessageJson': errorMessageJson!.toJson(),
      if (batchStatus != null) 'batchStatus': batchStatus!.toJson(),
      if (operatorUid != null) 'operatorUid': operatorUid!.toJson(),
      if (operatorName != null) 'operatorName': operatorName!.toJson(),
      if (operateTime != null) 'operateTime': operateTime!.toJson(),
      if (remark != null) 'remark': remark!.toJson(),
      if (startDate != null) 'startDate': startDate!.toJson(),
      if (endDate != null) 'endDate': endDate!.toJson(),
      if (createTime != null) 'createTime': createTime!.toJson(),
      if (updateTime != null) 'updateTime': updateTime!.toJson(),
      if (isDeleted != null) 'isDeleted': isDeleted!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class ImportBatchInput {
  const ImportBatchInput({
    required this.id,
    required this.uId,
    required this.storeUid,
    required this.storeName,
    required this.fileHash,
    required this.fileName,
    required this.totalCount,
    required this.successCount,
    required this.failCount,
    required this.errorMessageJson,
    required this.batchStatus,
    required this.operatorUid,
    required this.operatorName,
    required this.operateTime,
    required this.remark,
    required this.startDate,
    required this.endDate,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
    this.paymentLogs,
    required this.isFromPersistentSource,
  });

  final int id;
  final String uId;
  final String storeUid;
  final String storeName;
  final String fileHash;
  final String fileName;
  final int totalCount;
  final int successCount;
  final int failCount;
  final String errorMessageJson;
  final BatchStatusEnum batchStatus;
  final String operatorUid;
  final String operatorName;
  final DateTime operateTime;
  final String remark;
  final String startDate;
  final String endDate;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;
  final List<PaymentLogInput>? paymentLogs;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'fileHash': 'fileHash',
    'fileName': 'fileName',
    'totalCount': 'totalCount',
    'successCount': 'successCount',
    'failCount': 'failCount',
    'errorMessageJson': 'errorMessageJson',
    'batchStatus': 'batchStatus',
    'operatorUid': 'operatorUid',
    'operatorName': 'operatorName',
    'operateTime': 'operateTime',
    'remark': 'remark',
    'startDate': 'startDate',
    'endDate': 'endDate',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'paymentLogs': 'paymentLogs',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory ImportBatchInput.fromJson(Map<String, dynamic> json) {
    return ImportBatchInput(
      id: tkwfDecodeInt(json['id'], 'ImportBatchInput.id'),
      uId: tkwfDecodeString(json['uId'], 'ImportBatchInput.uId'),
      storeUid: tkwfDecodeString(json['storeUid'], 'ImportBatchInput.storeUid'),
      storeName: tkwfDecodeString(json['storeName'], 'ImportBatchInput.storeName'),
      fileHash: tkwfDecodeString(json['fileHash'], 'ImportBatchInput.fileHash'),
      fileName: tkwfDecodeString(json['fileName'], 'ImportBatchInput.fileName'),
      totalCount: tkwfDecodeInt(json['totalCount'], 'ImportBatchInput.totalCount'),
      successCount: tkwfDecodeInt(json['successCount'], 'ImportBatchInput.successCount'),
      failCount: tkwfDecodeInt(json['failCount'], 'ImportBatchInput.failCount'),
      errorMessageJson: tkwfDecodeString(json['errorMessageJson'], 'ImportBatchInput.errorMessageJson'),
      batchStatus: BatchStatusEnum.fromWire(tkwfDecodeString(json['batchStatus'], 'ImportBatchInput.batchStatus')),
      operatorUid: tkwfDecodeString(json['operatorUid'], 'ImportBatchInput.operatorUid'),
      operatorName: tkwfDecodeString(json['operatorName'], 'ImportBatchInput.operatorName'),
      operateTime: tkwfDecodeDateTime(json['operateTime'], 'ImportBatchInput.operateTime'),
      remark: tkwfDecodeString(json['remark'], 'ImportBatchInput.remark'),
      startDate: tkwfDecodeString(json['startDate'], 'ImportBatchInput.startDate'),
      endDate: tkwfDecodeString(json['endDate'], 'ImportBatchInput.endDate'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'ImportBatchInput.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'ImportBatchInput.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'ImportBatchInput.isDeleted'),
      paymentLogs: json['paymentLogs'] == null ? null : tkwfDecodeListOf<PaymentLogInput>(json['paymentLogs'], 'ImportBatchInput.paymentLogs', (item, itemPath) => PaymentLogInput.fromJson(tkwfDecodeMap(item, itemPath))),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ImportBatchInput.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'uId': uId,
      'storeUid': storeUid,
      'storeName': storeName,
      'fileHash': fileHash,
      'fileName': fileName,
      'totalCount': totalCount,
      'successCount': successCount,
      'failCount': failCount,
      'errorMessageJson': errorMessageJson,
      'batchStatus': batchStatus.toJson(),
      'operatorUid': operatorUid,
      'operatorName': operatorName,
      'operateTime': tkwfEncodeDateTime(operateTime),
      'remark': remark,
      'startDate': startDate,
      'endDate': endDate,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
      if (paymentLogs != null) 'paymentLogs': paymentLogs!.map((e) => e.toJson()).toList(),
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class ImportBatchListResponseDto {
  const ImportBatchListResponseDto({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.total,
  });

  final List<ImportBatchDto> items;
  final int page;
  final int pageSize;
  final int total;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'page': 'page',
    'pageSize': 'pageSize',
    'total': 'total',
  };

  factory ImportBatchListResponseDto.fromJson(Map<String, dynamic> json) {
    return ImportBatchListResponseDto(
      items: tkwfDecodeListOf<ImportBatchDto>(json['items'], 'ImportBatchListResponseDto.items', (item, itemPath) => ImportBatchDto.fromJson(tkwfDecodeMap(item, itemPath))),
      page: tkwfDecodeInt(json['page'], 'ImportBatchListResponseDto.page'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'ImportBatchListResponseDto.pageSize'),
      total: tkwfDecodeInt(json['total'], 'ImportBatchListResponseDto.total'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'page': page,
      'pageSize': pageSize,
      'total': total,
    };
  }
}

class ImportBatchMaxFields {
  const ImportBatchMaxFields({
    this.id,
    this.totalCount,
    this.successCount,
    this.failCount,
  });

  final String? id;
  final String? totalCount;
  final String? successCount;
  final String? failCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalCount': 'totalCount',
    'successCount': 'successCount',
    'failCount': 'failCount',
  };

  factory ImportBatchMaxFields.fromJson(Map<String, dynamic> json) {
    return ImportBatchMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'ImportBatchMaxFields.id'),
      totalCount: json['totalCount'] == null ? null : tkwfDecodeDecimal(json['totalCount'], 'ImportBatchMaxFields.totalCount'),
      successCount: json['successCount'] == null ? null : tkwfDecodeDecimal(json['successCount'], 'ImportBatchMaxFields.successCount'),
      failCount: json['failCount'] == null ? null : tkwfDecodeDecimal(json['failCount'], 'ImportBatchMaxFields.failCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalCount != null) 'totalCount': totalCount,
      if (successCount != null) 'successCount': successCount,
      if (failCount != null) 'failCount': failCount,
    };
  }
}

class ImportBatchMinFields {
  const ImportBatchMinFields({
    this.id,
    this.totalCount,
    this.successCount,
    this.failCount,
  });

  final String? id;
  final String? totalCount;
  final String? successCount;
  final String? failCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalCount': 'totalCount',
    'successCount': 'successCount',
    'failCount': 'failCount',
  };

  factory ImportBatchMinFields.fromJson(Map<String, dynamic> json) {
    return ImportBatchMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'ImportBatchMinFields.id'),
      totalCount: json['totalCount'] == null ? null : tkwfDecodeDecimal(json['totalCount'], 'ImportBatchMinFields.totalCount'),
      successCount: json['successCount'] == null ? null : tkwfDecodeDecimal(json['successCount'], 'ImportBatchMinFields.successCount'),
      failCount: json['failCount'] == null ? null : tkwfDecodeDecimal(json['failCount'], 'ImportBatchMinFields.failCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalCount != null) 'totalCount': totalCount,
      if (successCount != null) 'successCount': successCount,
      if (failCount != null) 'failCount': failCount,
    };
  }
}

class ImportBatchSortInput {
  const ImportBatchSortInput({
    this.id,
    this.uId,
    this.storeUid,
    this.storeName,
    this.fileHash,
    this.fileName,
    this.totalCount,
    this.successCount,
    this.failCount,
    this.errorMessageJson,
    this.batchStatus,
    this.operatorUid,
    this.operatorName,
    this.operateTime,
    this.remark,
    this.startDate,
    this.endDate,
    this.createTime,
    this.updateTime,
    this.isDeleted,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? uId;
  final SortEnumType? storeUid;
  final SortEnumType? storeName;
  final SortEnumType? fileHash;
  final SortEnumType? fileName;
  final SortEnumType? totalCount;
  final SortEnumType? successCount;
  final SortEnumType? failCount;
  final SortEnumType? errorMessageJson;
  final SortEnumType? batchStatus;
  final SortEnumType? operatorUid;
  final SortEnumType? operatorName;
  final SortEnumType? operateTime;
  final SortEnumType? remark;
  final SortEnumType? startDate;
  final SortEnumType? endDate;
  final SortEnumType? createTime;
  final SortEnumType? updateTime;
  final SortEnumType? isDeleted;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'fileHash': 'fileHash',
    'fileName': 'fileName',
    'totalCount': 'totalCount',
    'successCount': 'successCount',
    'failCount': 'failCount',
    'errorMessageJson': 'errorMessageJson',
    'batchStatus': 'batchStatus',
    'operatorUid': 'operatorUid',
    'operatorName': 'operatorName',
    'operateTime': 'operateTime',
    'remark': 'remark',
    'startDate': 'startDate',
    'endDate': 'endDate',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory ImportBatchSortInput.fromJson(Map<String, dynamic> json) {
    return ImportBatchSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'ImportBatchSortInput.id')),
      uId: json['uId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['uId'], 'ImportBatchSortInput.uId')),
      storeUid: json['storeUid'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['storeUid'], 'ImportBatchSortInput.storeUid')),
      storeName: json['storeName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['storeName'], 'ImportBatchSortInput.storeName')),
      fileHash: json['fileHash'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['fileHash'], 'ImportBatchSortInput.fileHash')),
      fileName: json['fileName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['fileName'], 'ImportBatchSortInput.fileName')),
      totalCount: json['totalCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['totalCount'], 'ImportBatchSortInput.totalCount')),
      successCount: json['successCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['successCount'], 'ImportBatchSortInput.successCount')),
      failCount: json['failCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['failCount'], 'ImportBatchSortInput.failCount')),
      errorMessageJson: json['errorMessageJson'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['errorMessageJson'], 'ImportBatchSortInput.errorMessageJson')),
      batchStatus: json['batchStatus'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['batchStatus'], 'ImportBatchSortInput.batchStatus')),
      operatorUid: json['operatorUid'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['operatorUid'], 'ImportBatchSortInput.operatorUid')),
      operatorName: json['operatorName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['operatorName'], 'ImportBatchSortInput.operatorName')),
      operateTime: json['operateTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['operateTime'], 'ImportBatchSortInput.operateTime')),
      remark: json['remark'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['remark'], 'ImportBatchSortInput.remark')),
      startDate: json['startDate'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['startDate'], 'ImportBatchSortInput.startDate')),
      endDate: json['endDate'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['endDate'], 'ImportBatchSortInput.endDate')),
      createTime: json['createTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['createTime'], 'ImportBatchSortInput.createTime')),
      updateTime: json['updateTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['updateTime'], 'ImportBatchSortInput.updateTime')),
      isDeleted: json['isDeleted'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isDeleted'], 'ImportBatchSortInput.isDeleted')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'ImportBatchSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (uId != null) 'uId': uId!.toJson(),
      if (storeUid != null) 'storeUid': storeUid!.toJson(),
      if (storeName != null) 'storeName': storeName!.toJson(),
      if (fileHash != null) 'fileHash': fileHash!.toJson(),
      if (fileName != null) 'fileName': fileName!.toJson(),
      if (totalCount != null) 'totalCount': totalCount!.toJson(),
      if (successCount != null) 'successCount': successCount!.toJson(),
      if (failCount != null) 'failCount': failCount!.toJson(),
      if (errorMessageJson != null) 'errorMessageJson': errorMessageJson!.toJson(),
      if (batchStatus != null) 'batchStatus': batchStatus!.toJson(),
      if (operatorUid != null) 'operatorUid': operatorUid!.toJson(),
      if (operatorName != null) 'operatorName': operatorName!.toJson(),
      if (operateTime != null) 'operateTime': operateTime!.toJson(),
      if (remark != null) 'remark': remark!.toJson(),
      if (startDate != null) 'startDate': startDate!.toJson(),
      if (endDate != null) 'endDate': endDate!.toJson(),
      if (createTime != null) 'createTime': createTime!.toJson(),
      if (updateTime != null) 'updateTime': updateTime!.toJson(),
      if (isDeleted != null) 'isDeleted': isDeleted!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class ImportBatchStatsDto {
  const ImportBatchStatsDto({
    required this.totalCount,
    required this.byStatus,
  });

  final int totalCount;
  final List<KeyValuePairOfStringAndInt32> byStatus;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'totalCount': 'totalCount',
    'byStatus': 'byStatus',
  };

  factory ImportBatchStatsDto.fromJson(Map<String, dynamic> json) {
    return ImportBatchStatsDto(
      totalCount: tkwfDecodeInt(json['totalCount'], 'ImportBatchStatsDto.totalCount'),
      byStatus: tkwfDecodeListOf<KeyValuePairOfStringAndInt32>(json['byStatus'], 'ImportBatchStatsDto.byStatus', (item, itemPath) => KeyValuePairOfStringAndInt32.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'totalCount': totalCount,
      'byStatus': byStatus.map((e) => e.toJson()).toList(),
    };
  }
}

class ImportBatchSumFields {
  const ImportBatchSumFields({
    this.id,
    this.totalCount,
    this.successCount,
    this.failCount,
  });

  final String? id;
  final String? totalCount;
  final String? successCount;
  final String? failCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalCount': 'totalCount',
    'successCount': 'successCount',
    'failCount': 'failCount',
  };

  factory ImportBatchSumFields.fromJson(Map<String, dynamic> json) {
    return ImportBatchSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'ImportBatchSumFields.id'),
      totalCount: json['totalCount'] == null ? null : tkwfDecodeDecimal(json['totalCount'], 'ImportBatchSumFields.totalCount'),
      successCount: json['successCount'] == null ? null : tkwfDecodeDecimal(json['successCount'], 'ImportBatchSumFields.successCount'),
      failCount: json['failCount'] == null ? null : tkwfDecodeDecimal(json['failCount'], 'ImportBatchSumFields.failCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalCount != null) 'totalCount': totalCount,
      if (successCount != null) 'successCount': successCount,
      if (failCount != null) 'failCount': failCount,
    };
  }
}

class ImportFailure {
  const ImportFailure({
    required this.rowIndex,
    this.errorMessage,
    this.exception,
    required this.rowValues,
  });

  final int rowIndex;
  final String? errorMessage;
  final ExceptionModel? exception;
  final List<KeyValuePairOfStringAndNullableObject> rowValues;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'rowIndex': 'rowIndex',
    'errorMessage': 'errorMessage',
    'exception': 'exception',
    'rowValues': 'rowValues',
  };

  factory ImportFailure.fromJson(Map<String, dynamic> json) {
    return ImportFailure(
      rowIndex: tkwfDecodeInt(json['rowIndex'], 'ImportFailure.rowIndex'),
      errorMessage: json['errorMessage'] == null ? null : tkwfDecodeString(json['errorMessage'], 'ImportFailure.errorMessage'),
      exception: json['exception'] == null ? null : ExceptionModel.fromJson(tkwfDecodeMap(json['exception'], 'ImportFailure.exception')),
      rowValues: tkwfDecodeListOf<KeyValuePairOfStringAndNullableObject>(json['rowValues'], 'ImportFailure.rowValues', (item, itemPath) => KeyValuePairOfStringAndNullableObject.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'rowIndex': rowIndex,
      if (errorMessage != null) 'errorMessage': errorMessage,
      if (exception != null) 'exception': exception!.toJson(),
      'rowValues': rowValues.map((e) => e.toJson()).toList(),
    };
  }
}

class ImportResultOfCouponReconLog {
  const ImportResultOfCouponReconLog({
    required this.items,
    required this.failures,
    required this.successCount,
    required this.failedCount,
  });

  final List<CouponReconLog> items;
  final List<ImportFailure> failures;
  final int successCount;
  final int failedCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'failures': 'failures',
    'successCount': 'successCount',
    'failedCount': 'failedCount',
  };

  factory ImportResultOfCouponReconLog.fromJson(Map<String, dynamic> json) {
    return ImportResultOfCouponReconLog(
      items: tkwfDecodeListOf<CouponReconLog>(json['items'], 'ImportResultOfCouponReconLog.items', (item, itemPath) => CouponReconLog.fromJson(tkwfDecodeMap(item, itemPath))),
      failures: tkwfDecodeListOf<ImportFailure>(json['failures'], 'ImportResultOfCouponReconLog.failures', (item, itemPath) => ImportFailure.fromJson(tkwfDecodeMap(item, itemPath))),
      successCount: tkwfDecodeInt(json['successCount'], 'ImportResultOfCouponReconLog.successCount'),
      failedCount: tkwfDecodeInt(json['failedCount'], 'ImportResultOfCouponReconLog.failedCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'failures': failures.map((e) => e.toJson()).toList(),
      'successCount': successCount,
      'failedCount': failedCount,
    };
  }
}

class ImportResultOfPaymentLog {
  const ImportResultOfPaymentLog({
    required this.items,
    required this.failures,
    required this.successCount,
    required this.failedCount,
  });

  final List<PaymentLog> items;
  final List<ImportFailure> failures;
  final int successCount;
  final int failedCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'failures': 'failures',
    'successCount': 'successCount',
    'failedCount': 'failedCount',
  };

  factory ImportResultOfPaymentLog.fromJson(Map<String, dynamic> json) {
    return ImportResultOfPaymentLog(
      items: tkwfDecodeListOf<PaymentLog>(json['items'], 'ImportResultOfPaymentLog.items', (item, itemPath) => PaymentLog.fromJson(tkwfDecodeMap(item, itemPath))),
      failures: tkwfDecodeListOf<ImportFailure>(json['failures'], 'ImportResultOfPaymentLog.failures', (item, itemPath) => ImportFailure.fromJson(tkwfDecodeMap(item, itemPath))),
      successCount: tkwfDecodeInt(json['successCount'], 'ImportResultOfPaymentLog.successCount'),
      failedCount: tkwfDecodeInt(json['failedCount'], 'ImportResultOfPaymentLog.failedCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'failures': failures.map((e) => e.toJson()).toList(),
      'successCount': successCount,
      'failedCount': failedCount,
    };
  }
}

class IntOperationFilterInput {
  const IntOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
    this.gt,
    this.ngt,
    this.gte,
    this.ngte,
    this.lt,
    this.nlt,
    this.lte,
    this.nlte,
  });

  final int? eq;
  final int? neq;
  final List<int?>? in_;
  final List<int?>? nin;
  final int? gt;
  final int? ngt;
  final int? gte;
  final int? ngte;
  final int? lt;
  final int? nlt;
  final int? lte;
  final int? nlte;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
    'gt': 'gt',
    'ngt': 'ngt',
    'gte': 'gte',
    'ngte': 'ngte',
    'lt': 'lt',
    'nlt': 'nlt',
    'lte': 'lte',
    'nlte': 'nlte',
  };

  factory IntOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return IntOperationFilterInput(
      eq: json['eq'] == null ? null : tkwfDecodeInt(json['eq'], 'IntOperationFilterInput.eq'),
      neq: json['neq'] == null ? null : tkwfDecodeInt(json['neq'], 'IntOperationFilterInput.neq'),
      in_: json['in'] == null ? null : tkwfDecodeListOf<int?>(json['in'], 'IntOperationFilterInput.in', (item, itemPath) => item == null ? null : tkwfDecodeInt(item, itemPath)),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<int?>(json['nin'], 'IntOperationFilterInput.nin', (item, itemPath) => item == null ? null : tkwfDecodeInt(item, itemPath)),
      gt: json['gt'] == null ? null : tkwfDecodeInt(json['gt'], 'IntOperationFilterInput.gt'),
      ngt: json['ngt'] == null ? null : tkwfDecodeInt(json['ngt'], 'IntOperationFilterInput.ngt'),
      gte: json['gte'] == null ? null : tkwfDecodeInt(json['gte'], 'IntOperationFilterInput.gte'),
      ngte: json['ngte'] == null ? null : tkwfDecodeInt(json['ngte'], 'IntOperationFilterInput.ngte'),
      lt: json['lt'] == null ? null : tkwfDecodeInt(json['lt'], 'IntOperationFilterInput.lt'),
      nlt: json['nlt'] == null ? null : tkwfDecodeInt(json['nlt'], 'IntOperationFilterInput.nlt'),
      lte: json['lte'] == null ? null : tkwfDecodeInt(json['lte'], 'IntOperationFilterInput.lte'),
      nlte: json['nlte'] == null ? null : tkwfDecodeInt(json['nlte'], 'IntOperationFilterInput.nlte'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (eq != null) 'eq': eq,
      if (neq != null) 'neq': neq,
      if (in_ != null) 'in': in_,
      if (nin != null) 'nin': nin,
      if (gt != null) 'gt': gt,
      if (ngt != null) 'ngt': ngt,
      if (gte != null) 'gte': gte,
      if (ngte != null) 'ngte': ngte,
      if (lt != null) 'lt': lt,
      if (nlt != null) 'nlt': nlt,
      if (lte != null) 'lte': lte,
      if (nlte != null) 'nlte': nlte,
    };
  }
}

class InteractionLogEntity {
  const InteractionLogEntity({
    required this.isFromPersistentSource,
    required this.id,
    required this.channelId,
    required this.openId,
    required this.msgTime,
    required this.msgType,
    this.content,
    required this.triggerType,
    this.replyContent,
    this.replyMaterialId,
    this.durationMs,
    this.matchTraceJson,
    required this.createTime,
    required this.updateTime,
    this.msgId,
    this.forwardLogId,
    this.forwardAction,
  });

  final bool isFromPersistentSource;
  final int id;
  final String channelId;
  final String openId;
  final DateTime msgTime;
  final String msgType;
  final String? content;
  final int triggerType;
  final String? replyContent;
  final int? replyMaterialId;
  final int? durationMs;
  final String? matchTraceJson;
  final DateTime createTime;
  final DateTime updateTime;
  final String? msgId;
  final int? forwardLogId;
  final int? forwardAction;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'channelId': 'channelId',
    'openId': 'openId',
    'msgTime': 'msgTime',
    'msgType': 'msgType',
    'content': 'content',
    'triggerType': 'triggerType',
    'replyContent': 'replyContent',
    'replyMaterialId': 'replyMaterialId',
    'durationMs': 'durationMs',
    'matchTraceJson': 'matchTraceJson',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'msgId': 'msgId',
    'forwardLogId': 'forwardLogId',
    'forwardAction': 'forwardAction',
  };

  factory InteractionLogEntity.fromJson(Map<String, dynamic> json) {
    return InteractionLogEntity(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'InteractionLogEntity.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'InteractionLogEntity.id'),
      channelId: tkwfDecodeString(json['channelId'], 'InteractionLogEntity.channelId'),
      openId: tkwfDecodeString(json['openId'], 'InteractionLogEntity.openId'),
      msgTime: tkwfDecodeDateTime(json['msgTime'], 'InteractionLogEntity.msgTime'),
      msgType: tkwfDecodeString(json['msgType'], 'InteractionLogEntity.msgType'),
      content: json['content'] == null ? null : tkwfDecodeString(json['content'], 'InteractionLogEntity.content'),
      triggerType: tkwfDecodeInt(json['triggerType'], 'InteractionLogEntity.triggerType'),
      replyContent: json['replyContent'] == null ? null : tkwfDecodeString(json['replyContent'], 'InteractionLogEntity.replyContent'),
      replyMaterialId: json['replyMaterialId'] == null ? null : tkwfDecodeInt(json['replyMaterialId'], 'InteractionLogEntity.replyMaterialId'),
      durationMs: json['durationMs'] == null ? null : tkwfDecodeInt(json['durationMs'], 'InteractionLogEntity.durationMs'),
      matchTraceJson: json['matchTraceJson'] == null ? null : tkwfDecodeString(json['matchTraceJson'], 'InteractionLogEntity.matchTraceJson'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'InteractionLogEntity.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'InteractionLogEntity.updateTime'),
      msgId: json['msgId'] == null ? null : tkwfDecodeString(json['msgId'], 'InteractionLogEntity.msgId'),
      forwardLogId: json['forwardLogId'] == null ? null : tkwfDecodeInt(json['forwardLogId'], 'InteractionLogEntity.forwardLogId'),
      forwardAction: json['forwardAction'] == null ? null : tkwfDecodeInt(json['forwardAction'], 'InteractionLogEntity.forwardAction'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'channelId': channelId,
      'openId': openId,
      'msgTime': tkwfEncodeDateTime(msgTime),
      'msgType': msgType,
      if (content != null) 'content': content,
      'triggerType': triggerType,
      if (replyContent != null) 'replyContent': replyContent,
      if (replyMaterialId != null) 'replyMaterialId': replyMaterialId,
      if (durationMs != null) 'durationMs': durationMs,
      if (matchTraceJson != null) 'matchTraceJson': matchTraceJson,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      if (msgId != null) 'msgId': msgId,
      if (forwardLogId != null) 'forwardLogId': forwardLogId,
      if (forwardAction != null) 'forwardAction': forwardAction,
    };
  }
}

class InteractionLogEntityDto {
  const InteractionLogEntityDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.channelId,
    required this.openId,
    required this.msgTime,
    required this.msgType,
    this.content,
    required this.triggerType,
    this.replyContent,
    this.replyMaterialId,
    this.durationMs,
    this.matchTraceJson,
    required this.createTime,
    required this.updateTime,
    this.msgId,
    this.forwardLogId,
    this.forwardAction,
  });

  final bool isFromPersistentSource;
  final int id;
  final String channelId;
  final String openId;
  final DateTime msgTime;
  final String msgType;
  final String? content;
  final int triggerType;
  final String? replyContent;
  final int? replyMaterialId;
  final int? durationMs;
  final String? matchTraceJson;
  final DateTime createTime;
  final DateTime updateTime;
  final String? msgId;
  final int? forwardLogId;
  final int? forwardAction;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'channelId': 'channelId',
    'openId': 'openId',
    'msgTime': 'msgTime',
    'msgType': 'msgType',
    'content': 'content',
    'triggerType': 'triggerType',
    'replyContent': 'replyContent',
    'replyMaterialId': 'replyMaterialId',
    'durationMs': 'durationMs',
    'matchTraceJson': 'matchTraceJson',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'msgId': 'msgId',
    'forwardLogId': 'forwardLogId',
    'forwardAction': 'forwardAction',
  };

  factory InteractionLogEntityDto.fromJson(Map<String, dynamic> json) {
    return InteractionLogEntityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'InteractionLogEntityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'InteractionLogEntityDto.id'),
      channelId: tkwfDecodeString(json['channelId'], 'InteractionLogEntityDto.channelId'),
      openId: tkwfDecodeString(json['openId'], 'InteractionLogEntityDto.openId'),
      msgTime: tkwfDecodeDateTime(json['msgTime'], 'InteractionLogEntityDto.msgTime'),
      msgType: tkwfDecodeString(json['msgType'], 'InteractionLogEntityDto.msgType'),
      content: json['content'] == null ? null : tkwfDecodeString(json['content'], 'InteractionLogEntityDto.content'),
      triggerType: tkwfDecodeInt(json['triggerType'], 'InteractionLogEntityDto.triggerType'),
      replyContent: json['replyContent'] == null ? null : tkwfDecodeString(json['replyContent'], 'InteractionLogEntityDto.replyContent'),
      replyMaterialId: json['replyMaterialId'] == null ? null : tkwfDecodeInt(json['replyMaterialId'], 'InteractionLogEntityDto.replyMaterialId'),
      durationMs: json['durationMs'] == null ? null : tkwfDecodeInt(json['durationMs'], 'InteractionLogEntityDto.durationMs'),
      matchTraceJson: json['matchTraceJson'] == null ? null : tkwfDecodeString(json['matchTraceJson'], 'InteractionLogEntityDto.matchTraceJson'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'InteractionLogEntityDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'InteractionLogEntityDto.updateTime'),
      msgId: json['msgId'] == null ? null : tkwfDecodeString(json['msgId'], 'InteractionLogEntityDto.msgId'),
      forwardLogId: json['forwardLogId'] == null ? null : tkwfDecodeInt(json['forwardLogId'], 'InteractionLogEntityDto.forwardLogId'),
      forwardAction: json['forwardAction'] == null ? null : tkwfDecodeInt(json['forwardAction'], 'InteractionLogEntityDto.forwardAction'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'channelId': channelId,
      'openId': openId,
      'msgTime': tkwfEncodeDateTime(msgTime),
      'msgType': msgType,
      if (content != null) 'content': content,
      'triggerType': triggerType,
      if (replyContent != null) 'replyContent': replyContent,
      if (replyMaterialId != null) 'replyMaterialId': replyMaterialId,
      if (durationMs != null) 'durationMs': durationMs,
      if (matchTraceJson != null) 'matchTraceJson': matchTraceJson,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      if (msgId != null) 'msgId': msgId,
      if (forwardLogId != null) 'forwardLogId': forwardLogId,
      if (forwardAction != null) 'forwardAction': forwardAction,
    };
  }
}

class ItemPaymentModel {
  const ItemPaymentModel({
    required this.id,
    required this.name,
    required this.groupId,
    required this.groupName,
    required this.date,
    required this.dateText,
    required this.totalAmount,
    required this.actualAmount,
    required this.orderCount,
    required this.discountAmount,
    required this.couponAmount,
    required this.meituanAmount,
    required this.douyinAmount,
    required this.posAmount,
    required this.cashAmount,
    required this.cardAmount,
    required this.alipayAmount,
    required this.otherAmount,
  });

  final int id;
  final String name;
  final int groupId;
  final String groupName;
  final String date;
  final String dateText;
  final String totalAmount;
  final String actualAmount;
  final int orderCount;
  final String discountAmount;
  final String couponAmount;
  final String meituanAmount;
  final String douyinAmount;
  final String posAmount;
  final String cashAmount;
  final String cardAmount;
  final String alipayAmount;
  final String otherAmount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'name': 'name',
    'groupId': 'groupId',
    'groupName': 'groupName',
    'date': 'date',
    'dateText': 'dateText',
    'totalAmount': 'totalAmount',
    'actualAmount': 'actualAmount',
    'orderCount': 'orderCount',
    'discountAmount': 'discountAmount',
    'couponAmount': 'couponAmount',
    'meituanAmount': 'meituanAmount',
    'douyinAmount': 'douyinAmount',
    'posAmount': 'posAmount',
    'cashAmount': 'cashAmount',
    'cardAmount': 'cardAmount',
    'alipayAmount': 'alipayAmount',
    'otherAmount': 'otherAmount',
  };

  factory ItemPaymentModel.fromJson(Map<String, dynamic> json) {
    return ItemPaymentModel(
      id: tkwfDecodeInt(json['id'], 'ItemPaymentModel.id'),
      name: tkwfDecodeString(json['name'], 'ItemPaymentModel.name'),
      groupId: tkwfDecodeInt(json['groupId'], 'ItemPaymentModel.groupId'),
      groupName: tkwfDecodeString(json['groupName'], 'ItemPaymentModel.groupName'),
      date: tkwfDecodeString(json['date'], 'ItemPaymentModel.date'),
      dateText: tkwfDecodeString(json['dateText'], 'ItemPaymentModel.dateText'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'ItemPaymentModel.totalAmount'),
      actualAmount: tkwfDecodeDecimal(json['actualAmount'], 'ItemPaymentModel.actualAmount'),
      orderCount: tkwfDecodeInt(json['orderCount'], 'ItemPaymentModel.orderCount'),
      discountAmount: tkwfDecodeDecimal(json['discountAmount'], 'ItemPaymentModel.discountAmount'),
      couponAmount: tkwfDecodeDecimal(json['couponAmount'], 'ItemPaymentModel.couponAmount'),
      meituanAmount: tkwfDecodeDecimal(json['meituanAmount'], 'ItemPaymentModel.meituanAmount'),
      douyinAmount: tkwfDecodeDecimal(json['douyinAmount'], 'ItemPaymentModel.douyinAmount'),
      posAmount: tkwfDecodeDecimal(json['posAmount'], 'ItemPaymentModel.posAmount'),
      cashAmount: tkwfDecodeDecimal(json['cashAmount'], 'ItemPaymentModel.cashAmount'),
      cardAmount: tkwfDecodeDecimal(json['cardAmount'], 'ItemPaymentModel.cardAmount'),
      alipayAmount: tkwfDecodeDecimal(json['alipayAmount'], 'ItemPaymentModel.alipayAmount'),
      otherAmount: tkwfDecodeDecimal(json['otherAmount'], 'ItemPaymentModel.otherAmount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'groupId': groupId,
      'groupName': groupName,
      'date': date,
      'dateText': dateText,
      'totalAmount': totalAmount,
      'actualAmount': actualAmount,
      'orderCount': orderCount,
      'discountAmount': discountAmount,
      'couponAmount': couponAmount,
      'meituanAmount': meituanAmount,
      'douyinAmount': douyinAmount,
      'posAmount': posAmount,
      'cashAmount': cashAmount,
      'cardAmount': cardAmount,
      'alipayAmount': alipayAmount,
      'otherAmount': otherAmount,
    };
  }
}

class KeyValuePairOfStringAndInt32 {
  const KeyValuePairOfStringAndInt32({
    required this.key,
    required this.value,
  });

  final String key;
  final int value;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'key': 'key',
    'value': 'value',
  };

  factory KeyValuePairOfStringAndInt32.fromJson(Map<String, dynamic> json) {
    return KeyValuePairOfStringAndInt32(
      key: tkwfDecodeString(json['key'], 'KeyValuePairOfStringAndInt32.key'),
      value: tkwfDecodeInt(json['value'], 'KeyValuePairOfStringAndInt32.value'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'key': key,
      'value': value,
    };
  }
}

class KeyValuePairOfStringAndNullableObject {
  const KeyValuePairOfStringAndNullableObject({
    required this.key,
    this.value,
  });

  final String key;
  final Object? value;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'key': 'key',
    'value': 'value',
  };

  factory KeyValuePairOfStringAndNullableObject.fromJson(Map<String, dynamic> json) {
    return KeyValuePairOfStringAndNullableObject(
      key: tkwfDecodeString(json['key'], 'KeyValuePairOfStringAndNullableObject.key'),
      value: json['value'],
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'key': key,
      if (value != null) 'value': value,
    };
  }
}

class KeyValuePairOfStringAndNullableString {
  const KeyValuePairOfStringAndNullableString({
    required this.key,
    this.value,
  });

  final String key;
  final String? value;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'key': 'key',
    'value': 'value',
  };

  factory KeyValuePairOfStringAndNullableString.fromJson(Map<String, dynamic> json) {
    return KeyValuePairOfStringAndNullableString(
      key: tkwfDecodeString(json['key'], 'KeyValuePairOfStringAndNullableString.key'),
      value: json['value'] == null ? null : tkwfDecodeString(json['value'], 'KeyValuePairOfStringAndNullableString.value'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'key': key,
      if (value != null) 'value': value,
    };
  }
}

class KeyValuePairOfStringAndString {
  const KeyValuePairOfStringAndString({
    required this.key,
    required this.value,
  });

  final String key;
  final String value;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'key': 'key',
    'value': 'value',
  };

  factory KeyValuePairOfStringAndString.fromJson(Map<String, dynamic> json) {
    return KeyValuePairOfStringAndString(
      key: tkwfDecodeString(json['key'], 'KeyValuePairOfStringAndString.key'),
      value: tkwfDecodeString(json['value'], 'KeyValuePairOfStringAndString.value'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'key': key,
      'value': value,
    };
  }
}

class LegacyPasswordMigrationAuditResult {
  const LegacyPasswordMigrationAuditResult({
    required this.localHashAccounts,
    required this.noFactorAccounts,
    required this.halfMigratedAccounts,
    required this.localHashSampleUIds,
    required this.noFactorSampleUIds,
    required this.halfMigratedSampleUIds,
    required this.generatedAt,
  });

  final int localHashAccounts;
  final int noFactorAccounts;
  final int halfMigratedAccounts;
  final List<String> localHashSampleUIds;
  final List<String> noFactorSampleUIds;
  final List<String> halfMigratedSampleUIds;
  final DateTime generatedAt;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'localHashAccounts': 'localHashAccounts',
    'noFactorAccounts': 'noFactorAccounts',
    'halfMigratedAccounts': 'halfMigratedAccounts',
    'localHashSampleUIds': 'localHashSampleUIds',
    'noFactorSampleUIds': 'noFactorSampleUIds',
    'halfMigratedSampleUIds': 'halfMigratedSampleUIds',
    'generatedAt': 'generatedAt',
  };

  factory LegacyPasswordMigrationAuditResult.fromJson(Map<String, dynamic> json) {
    return LegacyPasswordMigrationAuditResult(
      localHashAccounts: tkwfDecodeInt(json['localHashAccounts'], 'LegacyPasswordMigrationAuditResult.localHashAccounts'),
      noFactorAccounts: tkwfDecodeInt(json['noFactorAccounts'], 'LegacyPasswordMigrationAuditResult.noFactorAccounts'),
      halfMigratedAccounts: tkwfDecodeInt(json['halfMigratedAccounts'], 'LegacyPasswordMigrationAuditResult.halfMigratedAccounts'),
      localHashSampleUIds: tkwfDecodeListOf<String>(json['localHashSampleUIds'], 'LegacyPasswordMigrationAuditResult.localHashSampleUIds', (item, itemPath) => tkwfDecodeString(item, itemPath)),
      noFactorSampleUIds: tkwfDecodeListOf<String>(json['noFactorSampleUIds'], 'LegacyPasswordMigrationAuditResult.noFactorSampleUIds', (item, itemPath) => tkwfDecodeString(item, itemPath)),
      halfMigratedSampleUIds: tkwfDecodeListOf<String>(json['halfMigratedSampleUIds'], 'LegacyPasswordMigrationAuditResult.halfMigratedSampleUIds', (item, itemPath) => tkwfDecodeString(item, itemPath)),
      generatedAt: tkwfDecodeDateTime(json['generatedAt'], 'LegacyPasswordMigrationAuditResult.generatedAt'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'localHashAccounts': localHashAccounts,
      'noFactorAccounts': noFactorAccounts,
      'halfMigratedAccounts': halfMigratedAccounts,
      'localHashSampleUIds': localHashSampleUIds,
      'noFactorSampleUIds': noFactorSampleUIds,
      'halfMigratedSampleUIds': halfMigratedSampleUIds,
      'generatedAt': tkwfEncodeDateTime(generatedAt),
    };
  }
}

class LocalDateOperationFilterInput {
  const LocalDateOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
    this.gt,
    this.ngt,
    this.gte,
    this.ngte,
    this.lt,
    this.nlt,
    this.lte,
    this.nlte,
  });

  final String? eq;
  final String? neq;
  final List<String?>? in_;
  final List<String?>? nin;
  final String? gt;
  final String? ngt;
  final String? gte;
  final String? ngte;
  final String? lt;
  final String? nlt;
  final String? lte;
  final String? nlte;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
    'gt': 'gt',
    'ngt': 'ngt',
    'gte': 'gte',
    'ngte': 'ngte',
    'lt': 'lt',
    'nlt': 'nlt',
    'lte': 'lte',
    'nlte': 'nlte',
  };

  factory LocalDateOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return LocalDateOperationFilterInput(
      eq: json['eq'] == null ? null : tkwfDecodeString(json['eq'], 'LocalDateOperationFilterInput.eq'),
      neq: json['neq'] == null ? null : tkwfDecodeString(json['neq'], 'LocalDateOperationFilterInput.neq'),
      in_: json['in'] == null ? null : tkwfDecodeListOf<String?>(json['in'], 'LocalDateOperationFilterInput.in', (item, itemPath) => item == null ? null : tkwfDecodeString(item, itemPath)),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<String?>(json['nin'], 'LocalDateOperationFilterInput.nin', (item, itemPath) => item == null ? null : tkwfDecodeString(item, itemPath)),
      gt: json['gt'] == null ? null : tkwfDecodeString(json['gt'], 'LocalDateOperationFilterInput.gt'),
      ngt: json['ngt'] == null ? null : tkwfDecodeString(json['ngt'], 'LocalDateOperationFilterInput.ngt'),
      gte: json['gte'] == null ? null : tkwfDecodeString(json['gte'], 'LocalDateOperationFilterInput.gte'),
      ngte: json['ngte'] == null ? null : tkwfDecodeString(json['ngte'], 'LocalDateOperationFilterInput.ngte'),
      lt: json['lt'] == null ? null : tkwfDecodeString(json['lt'], 'LocalDateOperationFilterInput.lt'),
      nlt: json['nlt'] == null ? null : tkwfDecodeString(json['nlt'], 'LocalDateOperationFilterInput.nlt'),
      lte: json['lte'] == null ? null : tkwfDecodeString(json['lte'], 'LocalDateOperationFilterInput.lte'),
      nlte: json['nlte'] == null ? null : tkwfDecodeString(json['nlte'], 'LocalDateOperationFilterInput.nlte'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (eq != null) 'eq': eq,
      if (neq != null) 'neq': neq,
      if (in_ != null) 'in': in_,
      if (nin != null) 'nin': nin,
      if (gt != null) 'gt': gt,
      if (ngt != null) 'ngt': ngt,
      if (gte != null) 'gte': gte,
      if (ngte != null) 'ngte': ngte,
      if (lt != null) 'lt': lt,
      if (nlt != null) 'nlt': nlt,
      if (lte != null) 'lte': lte,
      if (nlte != null) 'nlte': nlte,
    };
  }
}

class LoginContextInput {
  const LoginContextInput({
    required this.userName,
    required this.credential,
    required this.loginFrom,
    required this.authType,
    this.authInfo,
    this.deviceId,
    this.extensions,
  });

  final String userName;
  final String credential;
  final EnumLoginFrom loginFrom;
  final EnumLoginAuthType authType;
  final String? authInfo;
  final String? deviceId;
  final List<ExtensionEntryInput>? extensions;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'userName': 'userName',
    'credential': 'credential',
    'loginFrom': 'loginFrom',
    'authType': 'authType',
    'authInfo': 'authInfo',
    'deviceId': 'deviceId',
    'extensions': 'extensions',
  };

  factory LoginContextInput.fromJson(Map<String, dynamic> json) {
    return LoginContextInput(
      userName: tkwfDecodeString(json['userName'], 'LoginContextInput.userName'),
      credential: tkwfDecodeString(json['credential'], 'LoginContextInput.credential'),
      loginFrom: EnumLoginFrom.fromWire(tkwfDecodeString(json['loginFrom'], 'LoginContextInput.loginFrom')),
      authType: EnumLoginAuthType.fromWire(tkwfDecodeString(json['authType'], 'LoginContextInput.authType')),
      authInfo: json['authInfo'] == null ? null : tkwfDecodeString(json['authInfo'], 'LoginContextInput.authInfo'),
      deviceId: json['deviceId'] == null ? null : tkwfDecodeString(json['deviceId'], 'LoginContextInput.deviceId'),
      extensions: json['extensions'] == null ? null : tkwfDecodeListOf<ExtensionEntryInput>(json['extensions'], 'LoginContextInput.extensions', (item, itemPath) => ExtensionEntryInput.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'userName': userName,
      'credential': credential,
      'loginFrom': loginFrom.toJson(),
      'authType': authType.toJson(),
      if (authInfo != null) 'authInfo': authInfo,
      if (deviceId != null) 'deviceId': deviceId,
      if (extensions != null) 'extensions': extensions!.map((e) => e.toJson()).toList(),
    };
  }
}

class LoginPayload {
  const LoginPayload({
    required this.success,
    this.userName,
    this.displayName,
    this.sessionKey,
    this.accessToken,
    this.refreshToken,
    this.expiresAt,
    this.deviceId,
    this.extensions,
  });

  final bool success;
  final String? userName;
  final String? displayName;
  final String? sessionKey;
  final String? accessToken;
  final String? refreshToken;
  final DateTime? expiresAt;
  final String? deviceId;
  final List<ExtensionEntry>? extensions;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'success': 'success',
    'userName': 'userName',
    'displayName': 'displayName',
    'sessionKey': 'sessionKey',
    'accessToken': 'accessToken',
    'refreshToken': 'refreshToken',
    'expiresAt': 'expiresAt',
    'deviceId': 'deviceId',
    'extensions': 'extensions',
  };

  factory LoginPayload.fromJson(Map<String, dynamic> json) {
    return LoginPayload(
      success: tkwfDecodeBool(json['success'], 'LoginPayload.success'),
      userName: json['userName'] == null ? null : tkwfDecodeString(json['userName'], 'LoginPayload.userName'),
      displayName: json['displayName'] == null ? null : tkwfDecodeString(json['displayName'], 'LoginPayload.displayName'),
      sessionKey: json['sessionKey'] == null ? null : tkwfDecodeString(json['sessionKey'], 'LoginPayload.sessionKey'),
      accessToken: json['accessToken'] == null ? null : tkwfDecodeString(json['accessToken'], 'LoginPayload.accessToken'),
      refreshToken: json['refreshToken'] == null ? null : tkwfDecodeString(json['refreshToken'], 'LoginPayload.refreshToken'),
      expiresAt: json['expiresAt'] == null ? null : tkwfDecodeDateTime(json['expiresAt'], 'LoginPayload.expiresAt'),
      deviceId: json['deviceId'] == null ? null : tkwfDecodeString(json['deviceId'], 'LoginPayload.deviceId'),
      extensions: json['extensions'] == null ? null : tkwfDecodeListOf<ExtensionEntry>(json['extensions'], 'LoginPayload.extensions', (item, itemPath) => ExtensionEntry.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'success': success,
      if (userName != null) 'userName': userName,
      if (displayName != null) 'displayName': displayName,
      if (sessionKey != null) 'sessionKey': sessionKey,
      if (accessToken != null) 'accessToken': accessToken,
      if (refreshToken != null) 'refreshToken': refreshToken,
      if (expiresAt != null) 'expiresAt': tkwfEncodeDateTime(expiresAt!),
      if (deviceId != null) 'deviceId': deviceId,
      if (extensions != null) 'extensions': extensions!.map((e) => e.toJson()).toList(),
    };
  }
}

class LongOperationFilterInput {
  const LongOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
    this.gt,
    this.ngt,
    this.gte,
    this.ngte,
    this.lt,
    this.nlt,
    this.lte,
    this.nlte,
  });

  final int? eq;
  final int? neq;
  final List<int?>? in_;
  final List<int?>? nin;
  final int? gt;
  final int? ngt;
  final int? gte;
  final int? ngte;
  final int? lt;
  final int? nlt;
  final int? lte;
  final int? nlte;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
    'gt': 'gt',
    'ngt': 'ngt',
    'gte': 'gte',
    'ngte': 'ngte',
    'lt': 'lt',
    'nlt': 'nlt',
    'lte': 'lte',
    'nlte': 'nlte',
  };

  factory LongOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return LongOperationFilterInput(
      eq: json['eq'] == null ? null : tkwfDecodeInt(json['eq'], 'LongOperationFilterInput.eq'),
      neq: json['neq'] == null ? null : tkwfDecodeInt(json['neq'], 'LongOperationFilterInput.neq'),
      in_: json['in'] == null ? null : tkwfDecodeListOf<int?>(json['in'], 'LongOperationFilterInput.in', (item, itemPath) => item == null ? null : tkwfDecodeInt(item, itemPath)),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<int?>(json['nin'], 'LongOperationFilterInput.nin', (item, itemPath) => item == null ? null : tkwfDecodeInt(item, itemPath)),
      gt: json['gt'] == null ? null : tkwfDecodeInt(json['gt'], 'LongOperationFilterInput.gt'),
      ngt: json['ngt'] == null ? null : tkwfDecodeInt(json['ngt'], 'LongOperationFilterInput.ngt'),
      gte: json['gte'] == null ? null : tkwfDecodeInt(json['gte'], 'LongOperationFilterInput.gte'),
      ngte: json['ngte'] == null ? null : tkwfDecodeInt(json['ngte'], 'LongOperationFilterInput.ngte'),
      lt: json['lt'] == null ? null : tkwfDecodeInt(json['lt'], 'LongOperationFilterInput.lt'),
      nlt: json['nlt'] == null ? null : tkwfDecodeInt(json['nlt'], 'LongOperationFilterInput.nlt'),
      lte: json['lte'] == null ? null : tkwfDecodeInt(json['lte'], 'LongOperationFilterInput.lte'),
      nlte: json['nlte'] == null ? null : tkwfDecodeInt(json['nlte'], 'LongOperationFilterInput.nlte'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (eq != null) 'eq': eq,
      if (neq != null) 'neq': neq,
      if (in_ != null) 'in': in_,
      if (nin != null) 'nin': nin,
      if (gt != null) 'gt': gt,
      if (ngt != null) 'ngt': ngt,
      if (gte != null) 'gte': gte,
      if (ngte != null) 'ngte': ngte,
      if (lt != null) 'lt': lt,
      if (nlt != null) 'nlt': nlt,
      if (lte != null) 'lte': lte,
      if (nlte != null) 'nlte': nlte,
    };
  }
}

class LotteryActivityDetailResponseDto {
  const LotteryActivityDetailResponseDto({
    required this.activity,
    required this.prizes,
  });

  final LotteryActivityDto activity;
  final List<LotteryPrizeDto> prizes;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'activity': 'activity',
    'prizes': 'prizes',
  };

  factory LotteryActivityDetailResponseDto.fromJson(Map<String, dynamic> json) {
    return LotteryActivityDetailResponseDto(
      activity: LotteryActivityDto.fromJson(tkwfDecodeMap(json['activity'], 'LotteryActivityDetailResponseDto.activity')),
      prizes: tkwfDecodeListOf<LotteryPrizeDto>(json['prizes'], 'LotteryActivityDetailResponseDto.prizes', (item, itemPath) => LotteryPrizeDto.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'activity': activity.toJson(),
      'prizes': prizes.map((e) => e.toJson()).toList(),
    };
  }
}

class LotteryActivityDto {
  const LotteryActivityDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.merchantUId,
    required this.activityId,
    required this.templateType,
    required this.costPoints,
    required this.costPointsType,
    this.dailyLimit,
    this.totalLimit,
    this.description,
    required this.isEnabled,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String merchantUId;
  final int activityId;
  final LotteryTemplateEnum templateType;
  final String costPoints;
  final String costPointsType;
  final int? dailyLimit;
  final int? totalLimit;
  final String? description;
  final bool isEnabled;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'activityId': 'activityId',
    'templateType': 'templateType',
    'costPoints': 'costPoints',
    'costPointsType': 'costPointsType',
    'dailyLimit': 'dailyLimit',
    'totalLimit': 'totalLimit',
    'description': 'description',
    'isEnabled': 'isEnabled',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory LotteryActivityDto.fromJson(Map<String, dynamic> json) {
    return LotteryActivityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'LotteryActivityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'LotteryActivityDto.id'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'LotteryActivityDto.merchantUId'),
      activityId: tkwfDecodeInt(json['activityId'], 'LotteryActivityDto.activityId'),
      templateType: LotteryTemplateEnum.fromWire(tkwfDecodeString(json['templateType'], 'LotteryActivityDto.templateType')),
      costPoints: tkwfDecodeDecimal(json['costPoints'], 'LotteryActivityDto.costPoints'),
      costPointsType: tkwfDecodeString(json['costPointsType'], 'LotteryActivityDto.costPointsType'),
      dailyLimit: json['dailyLimit'] == null ? null : tkwfDecodeInt(json['dailyLimit'], 'LotteryActivityDto.dailyLimit'),
      totalLimit: json['totalLimit'] == null ? null : tkwfDecodeInt(json['totalLimit'], 'LotteryActivityDto.totalLimit'),
      description: json['description'] == null ? null : tkwfDecodeString(json['description'], 'LotteryActivityDto.description'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'LotteryActivityDto.isEnabled'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'LotteryActivityDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'LotteryActivityDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'LotteryActivityDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'merchantUId': merchantUId,
      'activityId': activityId,
      'templateType': templateType.toJson(),
      'costPoints': costPoints,
      'costPointsType': costPointsType,
      if (dailyLimit != null) 'dailyLimit': dailyLimit,
      if (totalLimit != null) 'totalLimit': totalLimit,
      if (description != null) 'description': description,
      'isEnabled': isEnabled,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class LotteryActivityListResponseDto {
  const LotteryActivityListResponseDto({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.total,
  });

  final List<LotteryActivityDto> items;
  final int page;
  final int pageSize;
  final int total;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'page': 'page',
    'pageSize': 'pageSize',
    'total': 'total',
  };

  factory LotteryActivityListResponseDto.fromJson(Map<String, dynamic> json) {
    return LotteryActivityListResponseDto(
      items: tkwfDecodeListOf<LotteryActivityDto>(json['items'], 'LotteryActivityListResponseDto.items', (item, itemPath) => LotteryActivityDto.fromJson(tkwfDecodeMap(item, itemPath))),
      page: tkwfDecodeInt(json['page'], 'LotteryActivityListResponseDto.page'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'LotteryActivityListResponseDto.pageSize'),
      total: tkwfDecodeInt(json['total'], 'LotteryActivityListResponseDto.total'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'page': page,
      'pageSize': pageSize,
      'total': total,
    };
  }
}

class LotteryActivityStatsResponseDto {
  const LotteryActivityStatsResponseDto({
    required this.totalCount,
    required this.winCount,
    required this.winRate,
  });

  final int totalCount;
  final int winCount;
  final String winRate;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'totalCount': 'totalCount',
    'winCount': 'winCount',
    'winRate': 'winRate',
  };

  factory LotteryActivityStatsResponseDto.fromJson(Map<String, dynamic> json) {
    return LotteryActivityStatsResponseDto(
      totalCount: tkwfDecodeInt(json['totalCount'], 'LotteryActivityStatsResponseDto.totalCount'),
      winCount: tkwfDecodeInt(json['winCount'], 'LotteryActivityStatsResponseDto.winCount'),
      winRate: tkwfDecodeDecimal(json['winRate'], 'LotteryActivityStatsResponseDto.winRate'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'totalCount': totalCount,
      'winCount': winCount,
      'winRate': winRate,
    };
  }
}

class LotteryPrizeDto {
  const LotteryPrizeDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.lotteryActivityId,
    required this.prizeType,
    required this.prizeName,
    required this.prizeValue,
    this.prizeIcon,
    required this.probability,
    required this.sortOrder,
    required this.isJackpot,
    this.totalQuantity,
    this.remainingQuantity,
    required this.isEnabled,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final int lotteryActivityId;
  final LotteryPrizeTypeEnum prizeType;
  final String prizeName;
  final String prizeValue;
  final String? prizeIcon;
  final String probability;
  final int sortOrder;
  final bool isJackpot;
  final int? totalQuantity;
  final int? remainingQuantity;
  final bool isEnabled;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'lotteryActivityId': 'lotteryActivityId',
    'prizeType': 'prizeType',
    'prizeName': 'prizeName',
    'prizeValue': 'prizeValue',
    'prizeIcon': 'prizeIcon',
    'probability': 'probability',
    'sortOrder': 'sortOrder',
    'isJackpot': 'isJackpot',
    'totalQuantity': 'totalQuantity',
    'remainingQuantity': 'remainingQuantity',
    'isEnabled': 'isEnabled',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory LotteryPrizeDto.fromJson(Map<String, dynamic> json) {
    return LotteryPrizeDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'LotteryPrizeDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'LotteryPrizeDto.id'),
      lotteryActivityId: tkwfDecodeInt(json['lotteryActivityId'], 'LotteryPrizeDto.lotteryActivityId'),
      prizeType: LotteryPrizeTypeEnum.fromWire(tkwfDecodeString(json['prizeType'], 'LotteryPrizeDto.prizeType')),
      prizeName: tkwfDecodeString(json['prizeName'], 'LotteryPrizeDto.prizeName'),
      prizeValue: tkwfDecodeDecimal(json['prizeValue'], 'LotteryPrizeDto.prizeValue'),
      prizeIcon: json['prizeIcon'] == null ? null : tkwfDecodeString(json['prizeIcon'], 'LotteryPrizeDto.prizeIcon'),
      probability: tkwfDecodeDecimal(json['probability'], 'LotteryPrizeDto.probability'),
      sortOrder: tkwfDecodeInt(json['sortOrder'], 'LotteryPrizeDto.sortOrder'),
      isJackpot: tkwfDecodeBool(json['isJackpot'], 'LotteryPrizeDto.isJackpot'),
      totalQuantity: json['totalQuantity'] == null ? null : tkwfDecodeInt(json['totalQuantity'], 'LotteryPrizeDto.totalQuantity'),
      remainingQuantity: json['remainingQuantity'] == null ? null : tkwfDecodeInt(json['remainingQuantity'], 'LotteryPrizeDto.remainingQuantity'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'LotteryPrizeDto.isEnabled'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'LotteryPrizeDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'LotteryPrizeDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'LotteryPrizeDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'lotteryActivityId': lotteryActivityId,
      'prizeType': prizeType.toJson(),
      'prizeName': prizeName,
      'prizeValue': prizeValue,
      if (prizeIcon != null) 'prizeIcon': prizeIcon,
      'probability': probability,
      'sortOrder': sortOrder,
      'isJackpot': isJackpot,
      if (totalQuantity != null) 'totalQuantity': totalQuantity,
      if (remainingQuantity != null) 'remainingQuantity': remainingQuantity,
      'isEnabled': isEnabled,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class LotteryRecordItemDto {
  const LotteryRecordItemDto({
    required this.id,
    required this.isWin,
    this.prizeName,
    this.prizeIcon,
    required this.createTime,
  });

  final int id;
  final bool isWin;
  final String? prizeName;
  final String? prizeIcon;
  final DateTime createTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'isWin': 'isWin',
    'prizeName': 'prizeName',
    'prizeIcon': 'prizeIcon',
    'createTime': 'createTime',
  };

  factory LotteryRecordItemDto.fromJson(Map<String, dynamic> json) {
    return LotteryRecordItemDto(
      id: tkwfDecodeInt(json['id'], 'LotteryRecordItemDto.id'),
      isWin: tkwfDecodeBool(json['isWin'], 'LotteryRecordItemDto.isWin'),
      prizeName: json['prizeName'] == null ? null : tkwfDecodeString(json['prizeName'], 'LotteryRecordItemDto.prizeName'),
      prizeIcon: json['prizeIcon'] == null ? null : tkwfDecodeString(json['prizeIcon'], 'LotteryRecordItemDto.prizeIcon'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'LotteryRecordItemDto.createTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'isWin': isWin,
      if (prizeName != null) 'prizeName': prizeName,
      if (prizeIcon != null) 'prizeIcon': prizeIcon,
      'createTime': tkwfEncodeDateTime(createTime),
    };
  }
}

class MaterialEntity {
  const MaterialEntity({
    required this.isFromPersistentSource,
    required this.id,
    required this.name,
    this.content,
    this.title,
    this.description,
    this.url,
    this.picUrl,
    required this.kind,
    required this.isEnabled,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String name;
  final String? content;
  final String? title;
  final String? description;
  final String? url;
  final String? picUrl;
  final int kind;
  final bool isEnabled;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'name': 'name',
    'content': 'content',
    'title': 'title',
    'description': 'description',
    'url': 'url',
    'picUrl': 'picUrl',
    'kind': 'kind',
    'isEnabled': 'isEnabled',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory MaterialEntity.fromJson(Map<String, dynamic> json) {
    return MaterialEntity(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MaterialEntity.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MaterialEntity.id'),
      name: tkwfDecodeString(json['name'], 'MaterialEntity.name'),
      content: json['content'] == null ? null : tkwfDecodeString(json['content'], 'MaterialEntity.content'),
      title: json['title'] == null ? null : tkwfDecodeString(json['title'], 'MaterialEntity.title'),
      description: json['description'] == null ? null : tkwfDecodeString(json['description'], 'MaterialEntity.description'),
      url: json['url'] == null ? null : tkwfDecodeString(json['url'], 'MaterialEntity.url'),
      picUrl: json['picUrl'] == null ? null : tkwfDecodeString(json['picUrl'], 'MaterialEntity.picUrl'),
      kind: tkwfDecodeInt(json['kind'], 'MaterialEntity.kind'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'MaterialEntity.isEnabled'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MaterialEntity.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MaterialEntity.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'name': name,
      if (content != null) 'content': content,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (url != null) 'url': url,
      if (picUrl != null) 'picUrl': picUrl,
      'kind': kind,
      'isEnabled': isEnabled,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class MaterialEntityDto {
  const MaterialEntityDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.name,
    this.content,
    this.title,
    this.description,
    this.url,
    this.picUrl,
    required this.kind,
    required this.isEnabled,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String name;
  final String? content;
  final String? title;
  final String? description;
  final String? url;
  final String? picUrl;
  final int kind;
  final bool isEnabled;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'name': 'name',
    'content': 'content',
    'title': 'title',
    'description': 'description',
    'url': 'url',
    'picUrl': 'picUrl',
    'kind': 'kind',
    'isEnabled': 'isEnabled',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory MaterialEntityDto.fromJson(Map<String, dynamic> json) {
    return MaterialEntityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MaterialEntityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MaterialEntityDto.id'),
      name: tkwfDecodeString(json['name'], 'MaterialEntityDto.name'),
      content: json['content'] == null ? null : tkwfDecodeString(json['content'], 'MaterialEntityDto.content'),
      title: json['title'] == null ? null : tkwfDecodeString(json['title'], 'MaterialEntityDto.title'),
      description: json['description'] == null ? null : tkwfDecodeString(json['description'], 'MaterialEntityDto.description'),
      url: json['url'] == null ? null : tkwfDecodeString(json['url'], 'MaterialEntityDto.url'),
      picUrl: json['picUrl'] == null ? null : tkwfDecodeString(json['picUrl'], 'MaterialEntityDto.picUrl'),
      kind: tkwfDecodeInt(json['kind'], 'MaterialEntityDto.kind'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'MaterialEntityDto.isEnabled'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MaterialEntityDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MaterialEntityDto.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'name': name,
      if (content != null) 'content': content,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (url != null) 'url': url,
      if (picUrl != null) 'picUrl': picUrl,
      'kind': kind,
      'isEnabled': isEnabled,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class MaterialEntityInput {
  const MaterialEntityInput({
    required this.isFromPersistentSource,
    required this.id,
    required this.name,
    this.content,
    this.title,
    this.description,
    this.url,
    this.picUrl,
    required this.kind,
    required this.isEnabled,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String name;
  final String? content;
  final String? title;
  final String? description;
  final String? url;
  final String? picUrl;
  final int kind;
  final bool isEnabled;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'name': 'name',
    'content': 'content',
    'title': 'title',
    'description': 'description',
    'url': 'url',
    'picUrl': 'picUrl',
    'kind': 'kind',
    'isEnabled': 'isEnabled',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory MaterialEntityInput.fromJson(Map<String, dynamic> json) {
    return MaterialEntityInput(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MaterialEntityInput.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MaterialEntityInput.id'),
      name: tkwfDecodeString(json['name'], 'MaterialEntityInput.name'),
      content: json['content'] == null ? null : tkwfDecodeString(json['content'], 'MaterialEntityInput.content'),
      title: json['title'] == null ? null : tkwfDecodeString(json['title'], 'MaterialEntityInput.title'),
      description: json['description'] == null ? null : tkwfDecodeString(json['description'], 'MaterialEntityInput.description'),
      url: json['url'] == null ? null : tkwfDecodeString(json['url'], 'MaterialEntityInput.url'),
      picUrl: json['picUrl'] == null ? null : tkwfDecodeString(json['picUrl'], 'MaterialEntityInput.picUrl'),
      kind: tkwfDecodeInt(json['kind'], 'MaterialEntityInput.kind'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'MaterialEntityInput.isEnabled'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MaterialEntityInput.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MaterialEntityInput.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'name': name,
      if (content != null) 'content': content,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (url != null) 'url': url,
      if (picUrl != null) 'picUrl': picUrl,
      'kind': kind,
      'isEnabled': isEnabled,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class MemberCount {
  const MemberCount({
    required this.id,
    required this.totalMemberCount,
    required this.isFromPersistentSource,
  });

  final int id;
  final int totalMemberCount;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalMemberCount': 'totalMemberCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MemberCount.fromJson(Map<String, dynamic> json) {
    return MemberCount(
      id: tkwfDecodeInt(json['id'], 'MemberCount.id'),
      totalMemberCount: tkwfDecodeInt(json['totalMemberCount'], 'MemberCount.totalMemberCount'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MemberCount.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'totalMemberCount': totalMemberCount,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class MemberCountAggregate {
  const MemberCountAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final MemberCountSumFields? sum;
  final MemberCountAvgFields? avg;
  final MemberCountMinFields? min;
  final MemberCountMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory MemberCountAggregate.fromJson(Map<String, dynamic> json) {
    return MemberCountAggregate(
      count: tkwfDecodeInt(json['count'], 'MemberCountAggregate.count'),
      sum: json['sum'] == null ? null : MemberCountSumFields.fromJson(tkwfDecodeMap(json['sum'], 'MemberCountAggregate.sum')),
      avg: json['avg'] == null ? null : MemberCountAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'MemberCountAggregate.avg')),
      min: json['min'] == null ? null : MemberCountMinFields.fromJson(tkwfDecodeMap(json['min'], 'MemberCountAggregate.min')),
      max: json['max'] == null ? null : MemberCountMaxFields.fromJson(tkwfDecodeMap(json['max'], 'MemberCountAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class MemberCountAvgFields {
  const MemberCountAvgFields({
    this.id,
    this.totalMemberCount,
  });

  final String? id;
  final String? totalMemberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalMemberCount': 'totalMemberCount',
  };

  factory MemberCountAvgFields.fromJson(Map<String, dynamic> json) {
    return MemberCountAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MemberCountAvgFields.id'),
      totalMemberCount: json['totalMemberCount'] == null ? null : tkwfDecodeDecimal(json['totalMemberCount'], 'MemberCountAvgFields.totalMemberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalMemberCount != null) 'totalMemberCount': totalMemberCount,
    };
  }
}

class MemberCountConnection {
  const MemberCountConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<MemberCountEdge>? edges;
  final List<MemberCount?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory MemberCountConnection.fromJson(Map<String, dynamic> json) {
    return MemberCountConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'MemberCountConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<MemberCountEdge>(json['edges'], 'MemberCountConnection.edges', (item, itemPath) => MemberCountEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<MemberCount?>(json['nodes'], 'MemberCountConnection.nodes', (item, itemPath) => item == null ? null : MemberCount.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'MemberCountConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class MemberCountDto {
  const MemberCountDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.totalMemberCount,
  });

  final bool isFromPersistentSource;
  final int id;
  final int totalMemberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'totalMemberCount': 'totalMemberCount',
  };

  factory MemberCountDto.fromJson(Map<String, dynamic> json) {
    return MemberCountDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MemberCountDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MemberCountDto.id'),
      totalMemberCount: tkwfDecodeInt(json['totalMemberCount'], 'MemberCountDto.totalMemberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'totalMemberCount': totalMemberCount,
    };
  }
}

class MemberCountEdge {
  const MemberCountEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final MemberCount? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory MemberCountEdge.fromJson(Map<String, dynamic> json) {
    return MemberCountEdge(
      cursor: tkwfDecodeString(json['cursor'], 'MemberCountEdge.cursor'),
      node: json['node'] == null ? null : MemberCount.fromJson(tkwfDecodeMap(json['node'], 'MemberCountEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class MemberCountFilterInput {
  const MemberCountFilterInput({
    this.and,
    this.or,
    this.id,
    this.totalMemberCount,
    this.isFromPersistentSource,
  });

  final List<MemberCountFilterInput>? and;
  final List<MemberCountFilterInput>? or;
  final LongOperationFilterInput? id;
  final LongOperationFilterInput? totalMemberCount;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'totalMemberCount': 'totalMemberCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MemberCountFilterInput.fromJson(Map<String, dynamic> json) {
    return MemberCountFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<MemberCountFilterInput>(json['and'], 'MemberCountFilterInput.and', (item, itemPath) => MemberCountFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<MemberCountFilterInput>(json['or'], 'MemberCountFilterInput.or', (item, itemPath) => MemberCountFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'MemberCountFilterInput.id')),
      totalMemberCount: json['totalMemberCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['totalMemberCount'], 'MemberCountFilterInput.totalMemberCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'MemberCountFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (totalMemberCount != null) 'totalMemberCount': totalMemberCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class MemberCountMaxFields {
  const MemberCountMaxFields({
    this.id,
    this.totalMemberCount,
  });

  final String? id;
  final String? totalMemberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalMemberCount': 'totalMemberCount',
  };

  factory MemberCountMaxFields.fromJson(Map<String, dynamic> json) {
    return MemberCountMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MemberCountMaxFields.id'),
      totalMemberCount: json['totalMemberCount'] == null ? null : tkwfDecodeDecimal(json['totalMemberCount'], 'MemberCountMaxFields.totalMemberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalMemberCount != null) 'totalMemberCount': totalMemberCount,
    };
  }
}

class MemberCountMinFields {
  const MemberCountMinFields({
    this.id,
    this.totalMemberCount,
  });

  final String? id;
  final String? totalMemberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalMemberCount': 'totalMemberCount',
  };

  factory MemberCountMinFields.fromJson(Map<String, dynamic> json) {
    return MemberCountMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MemberCountMinFields.id'),
      totalMemberCount: json['totalMemberCount'] == null ? null : tkwfDecodeDecimal(json['totalMemberCount'], 'MemberCountMinFields.totalMemberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalMemberCount != null) 'totalMemberCount': totalMemberCount,
    };
  }
}

class MemberCountSortInput {
  const MemberCountSortInput({
    this.id,
    this.totalMemberCount,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? totalMemberCount;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalMemberCount': 'totalMemberCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MemberCountSortInput.fromJson(Map<String, dynamic> json) {
    return MemberCountSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'MemberCountSortInput.id')),
      totalMemberCount: json['totalMemberCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['totalMemberCount'], 'MemberCountSortInput.totalMemberCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'MemberCountSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (totalMemberCount != null) 'totalMemberCount': totalMemberCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class MemberCountSumFields {
  const MemberCountSumFields({
    this.id,
    this.totalMemberCount,
  });

  final String? id;
  final String? totalMemberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalMemberCount': 'totalMemberCount',
  };

  factory MemberCountSumFields.fromJson(Map<String, dynamic> json) {
    return MemberCountSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MemberCountSumFields.id'),
      totalMemberCount: json['totalMemberCount'] == null ? null : tkwfDecodeDecimal(json['totalMemberCount'], 'MemberCountSumFields.totalMemberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalMemberCount != null) 'totalMemberCount': totalMemberCount,
    };
  }
}

class MemberInfoDto {
  const MemberInfoDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.uId,
    required this.merchantUId,
    required this.memberUId,
    this.platformUId,
    this.displayName,
    this.avatar,
    this.mobile,
    this.email,
    this.nickName,
    this.gender,
    this.birthdayDate,
    required this.isMobileVerified,
    required this.totalEarnedPoints,
    required this.totalSpentPoints,
    required this.totalPoints,
    required this.activePoints,
    required this.consumptionPoints,
    required this.experiencePoints,
    this.currentLevelId,
    this.currentLevelName,
    this.registerSource,
    required this.status,
    this.freezeReasons,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String uId;
  final String merchantUId;
  final String memberUId;
  final String? platformUId;
  final String? displayName;
  final String? avatar;
  final String? mobile;
  final String? email;
  final String? nickName;
  final GenderEnum? gender;
  final DateTime? birthdayDate;
  final bool isMobileVerified;
  final String totalEarnedPoints;
  final String totalSpentPoints;
  final String totalPoints;
  final String activePoints;
  final String consumptionPoints;
  final String experiencePoints;
  final int? currentLevelId;
  final String? currentLevelName;
  final String? registerSource;
  final MemberStatusEnum status;
  final String? freezeReasons;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'uId': 'uId',
    'merchantUId': 'merchantUId',
    'memberUId': 'memberUId',
    'platformUId': 'platformUId',
    'displayName': 'displayName',
    'avatar': 'avatar',
    'mobile': 'mobile',
    'email': 'email',
    'nickName': 'nickName',
    'gender': 'gender',
    'birthdayDate': 'birthdayDate',
    'isMobileVerified': 'isMobileVerified',
    'totalEarnedPoints': 'totalEarnedPoints',
    'totalSpentPoints': 'totalSpentPoints',
    'totalPoints': 'totalPoints',
    'activePoints': 'activePoints',
    'consumptionPoints': 'consumptionPoints',
    'experiencePoints': 'experiencePoints',
    'currentLevelId': 'currentLevelId',
    'currentLevelName': 'currentLevelName',
    'registerSource': 'registerSource',
    'status': 'status',
    'freezeReasons': 'freezeReasons',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory MemberInfoDto.fromJson(Map<String, dynamic> json) {
    return MemberInfoDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MemberInfoDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MemberInfoDto.id'),
      uId: tkwfDecodeString(json['uId'], 'MemberInfoDto.uId'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'MemberInfoDto.merchantUId'),
      memberUId: tkwfDecodeString(json['memberUId'], 'MemberInfoDto.memberUId'),
      platformUId: json['platformUId'] == null ? null : tkwfDecodeString(json['platformUId'], 'MemberInfoDto.platformUId'),
      displayName: json['displayName'] == null ? null : tkwfDecodeString(json['displayName'], 'MemberInfoDto.displayName'),
      avatar: json['avatar'] == null ? null : tkwfDecodeString(json['avatar'], 'MemberInfoDto.avatar'),
      mobile: json['mobile'] == null ? null : tkwfDecodeString(json['mobile'], 'MemberInfoDto.mobile'),
      email: json['email'] == null ? null : tkwfDecodeString(json['email'], 'MemberInfoDto.email'),
      nickName: json['nickName'] == null ? null : tkwfDecodeString(json['nickName'], 'MemberInfoDto.nickName'),
      gender: json['gender'] == null ? null : GenderEnum.fromWire(tkwfDecodeString(json['gender'], 'MemberInfoDto.gender')),
      birthdayDate: json['birthdayDate'] == null ? null : tkwfDecodeDateTime(json['birthdayDate'], 'MemberInfoDto.birthdayDate'),
      isMobileVerified: tkwfDecodeBool(json['isMobileVerified'], 'MemberInfoDto.isMobileVerified'),
      totalEarnedPoints: tkwfDecodeDecimal(json['totalEarnedPoints'], 'MemberInfoDto.totalEarnedPoints'),
      totalSpentPoints: tkwfDecodeDecimal(json['totalSpentPoints'], 'MemberInfoDto.totalSpentPoints'),
      totalPoints: tkwfDecodeDecimal(json['totalPoints'], 'MemberInfoDto.totalPoints'),
      activePoints: tkwfDecodeDecimal(json['activePoints'], 'MemberInfoDto.activePoints'),
      consumptionPoints: tkwfDecodeDecimal(json['consumptionPoints'], 'MemberInfoDto.consumptionPoints'),
      experiencePoints: tkwfDecodeDecimal(json['experiencePoints'], 'MemberInfoDto.experiencePoints'),
      currentLevelId: json['currentLevelId'] == null ? null : tkwfDecodeInt(json['currentLevelId'], 'MemberInfoDto.currentLevelId'),
      currentLevelName: json['currentLevelName'] == null ? null : tkwfDecodeString(json['currentLevelName'], 'MemberInfoDto.currentLevelName'),
      registerSource: json['registerSource'] == null ? null : tkwfDecodeString(json['registerSource'], 'MemberInfoDto.registerSource'),
      status: MemberStatusEnum.fromWire(tkwfDecodeString(json['status'], 'MemberInfoDto.status')),
      freezeReasons: json['freezeReasons'] == null ? null : tkwfDecodeString(json['freezeReasons'], 'MemberInfoDto.freezeReasons'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MemberInfoDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MemberInfoDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'MemberInfoDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'uId': uId,
      'merchantUId': merchantUId,
      'memberUId': memberUId,
      if (platformUId != null) 'platformUId': platformUId,
      if (displayName != null) 'displayName': displayName,
      if (avatar != null) 'avatar': avatar,
      if (mobile != null) 'mobile': mobile,
      if (email != null) 'email': email,
      if (nickName != null) 'nickName': nickName,
      if (gender != null) 'gender': gender!.toJson(),
      if (birthdayDate != null) 'birthdayDate': tkwfEncodeDateTime(birthdayDate!),
      'isMobileVerified': isMobileVerified,
      'totalEarnedPoints': totalEarnedPoints,
      'totalSpentPoints': totalSpentPoints,
      'totalPoints': totalPoints,
      'activePoints': activePoints,
      'consumptionPoints': consumptionPoints,
      'experiencePoints': experiencePoints,
      if (currentLevelId != null) 'currentLevelId': currentLevelId,
      if (currentLevelName != null) 'currentLevelName': currentLevelName,
      if (registerSource != null) 'registerSource': registerSource,
      'status': status.toJson(),
      if (freezeReasons != null) 'freezeReasons': freezeReasons,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class MemberLevelConfig {
  const MemberLevelConfig({
    required this.isFromPersistentSource,
    required this.id,
    required this.uId,
    required this.merchantUId,
    required this.levelNumber,
    required this.levelName,
    required this.requiredExperience,
    required this.isDefault,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String uId;
  final String merchantUId;
  final int levelNumber;
  final String levelName;
  final String requiredExperience;
  final bool isDefault;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'uId': 'uId',
    'merchantUId': 'merchantUId',
    'levelNumber': 'levelNumber',
    'levelName': 'levelName',
    'requiredExperience': 'requiredExperience',
    'isDefault': 'isDefault',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory MemberLevelConfig.fromJson(Map<String, dynamic> json) {
    return MemberLevelConfig(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MemberLevelConfig.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MemberLevelConfig.id'),
      uId: tkwfDecodeString(json['uId'], 'MemberLevelConfig.uId'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'MemberLevelConfig.merchantUId'),
      levelNumber: tkwfDecodeInt(json['levelNumber'], 'MemberLevelConfig.levelNumber'),
      levelName: tkwfDecodeString(json['levelName'], 'MemberLevelConfig.levelName'),
      requiredExperience: tkwfDecodeDecimal(json['requiredExperience'], 'MemberLevelConfig.requiredExperience'),
      isDefault: tkwfDecodeBool(json['isDefault'], 'MemberLevelConfig.isDefault'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MemberLevelConfig.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MemberLevelConfig.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'MemberLevelConfig.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'uId': uId,
      'merchantUId': merchantUId,
      'levelNumber': levelNumber,
      'levelName': levelName,
      'requiredExperience': requiredExperience,
      'isDefault': isDefault,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class MemberLevelConfigDto {
  const MemberLevelConfigDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.uId,
    required this.merchantUId,
    required this.levelNumber,
    required this.levelName,
    required this.requiredExperience,
    required this.isDefault,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String uId;
  final String merchantUId;
  final int levelNumber;
  final String levelName;
  final String requiredExperience;
  final bool isDefault;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'uId': 'uId',
    'merchantUId': 'merchantUId',
    'levelNumber': 'levelNumber',
    'levelName': 'levelName',
    'requiredExperience': 'requiredExperience',
    'isDefault': 'isDefault',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory MemberLevelConfigDto.fromJson(Map<String, dynamic> json) {
    return MemberLevelConfigDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MemberLevelConfigDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MemberLevelConfigDto.id'),
      uId: tkwfDecodeString(json['uId'], 'MemberLevelConfigDto.uId'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'MemberLevelConfigDto.merchantUId'),
      levelNumber: tkwfDecodeInt(json['levelNumber'], 'MemberLevelConfigDto.levelNumber'),
      levelName: tkwfDecodeString(json['levelName'], 'MemberLevelConfigDto.levelName'),
      requiredExperience: tkwfDecodeDecimal(json['requiredExperience'], 'MemberLevelConfigDto.requiredExperience'),
      isDefault: tkwfDecodeBool(json['isDefault'], 'MemberLevelConfigDto.isDefault'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MemberLevelConfigDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MemberLevelConfigDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'MemberLevelConfigDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'uId': uId,
      'merchantUId': merchantUId,
      'levelNumber': levelNumber,
      'levelName': levelName,
      'requiredExperience': requiredExperience,
      'isDefault': isDefault,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class MemberNewByDateView {
  const MemberNewByDateView({
    required this.id,
    required this.merchantUId,
    required this.registerDate,
    required this.memberCount,
    required this.isFromPersistentSource,
  });

  final int id;
  final String merchantUId;
  final String registerDate;
  final int memberCount;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'merchantUId': 'merchantUId',
    'registerDate': 'registerDate',
    'memberCount': 'memberCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MemberNewByDateView.fromJson(Map<String, dynamic> json) {
    return MemberNewByDateView(
      id: tkwfDecodeInt(json['id'], 'MemberNewByDateView.id'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'MemberNewByDateView.merchantUId'),
      registerDate: tkwfDecodeString(json['registerDate'], 'MemberNewByDateView.registerDate'),
      memberCount: tkwfDecodeInt(json['memberCount'], 'MemberNewByDateView.memberCount'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MemberNewByDateView.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'merchantUId': merchantUId,
      'registerDate': registerDate,
      'memberCount': memberCount,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class MemberNewByDateViewAggregate {
  const MemberNewByDateViewAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final MemberNewByDateViewSumFields? sum;
  final MemberNewByDateViewAvgFields? avg;
  final MemberNewByDateViewMinFields? min;
  final MemberNewByDateViewMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory MemberNewByDateViewAggregate.fromJson(Map<String, dynamic> json) {
    return MemberNewByDateViewAggregate(
      count: tkwfDecodeInt(json['count'], 'MemberNewByDateViewAggregate.count'),
      sum: json['sum'] == null ? null : MemberNewByDateViewSumFields.fromJson(tkwfDecodeMap(json['sum'], 'MemberNewByDateViewAggregate.sum')),
      avg: json['avg'] == null ? null : MemberNewByDateViewAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'MemberNewByDateViewAggregate.avg')),
      min: json['min'] == null ? null : MemberNewByDateViewMinFields.fromJson(tkwfDecodeMap(json['min'], 'MemberNewByDateViewAggregate.min')),
      max: json['max'] == null ? null : MemberNewByDateViewMaxFields.fromJson(tkwfDecodeMap(json['max'], 'MemberNewByDateViewAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class MemberNewByDateViewAvgFields {
  const MemberNewByDateViewAvgFields({
    this.id,
    this.memberCount,
  });

  final String? id;
  final String? memberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'memberCount': 'memberCount',
  };

  factory MemberNewByDateViewAvgFields.fromJson(Map<String, dynamic> json) {
    return MemberNewByDateViewAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MemberNewByDateViewAvgFields.id'),
      memberCount: json['memberCount'] == null ? null : tkwfDecodeDecimal(json['memberCount'], 'MemberNewByDateViewAvgFields.memberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (memberCount != null) 'memberCount': memberCount,
    };
  }
}

class MemberNewByDateViewConnection {
  const MemberNewByDateViewConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<MemberNewByDateViewEdge>? edges;
  final List<MemberNewByDateView?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory MemberNewByDateViewConnection.fromJson(Map<String, dynamic> json) {
    return MemberNewByDateViewConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'MemberNewByDateViewConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<MemberNewByDateViewEdge>(json['edges'], 'MemberNewByDateViewConnection.edges', (item, itemPath) => MemberNewByDateViewEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<MemberNewByDateView?>(json['nodes'], 'MemberNewByDateViewConnection.nodes', (item, itemPath) => item == null ? null : MemberNewByDateView.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'MemberNewByDateViewConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class MemberNewByDateViewDto {
  const MemberNewByDateViewDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.merchantUId,
    required this.registerDate,
    required this.memberCount,
  });

  final bool isFromPersistentSource;
  final int id;
  final String merchantUId;
  final String registerDate;
  final int memberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'registerDate': 'registerDate',
    'memberCount': 'memberCount',
  };

  factory MemberNewByDateViewDto.fromJson(Map<String, dynamic> json) {
    return MemberNewByDateViewDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MemberNewByDateViewDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MemberNewByDateViewDto.id'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'MemberNewByDateViewDto.merchantUId'),
      registerDate: tkwfDecodeString(json['registerDate'], 'MemberNewByDateViewDto.registerDate'),
      memberCount: tkwfDecodeInt(json['memberCount'], 'MemberNewByDateViewDto.memberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'merchantUId': merchantUId,
      'registerDate': registerDate,
      'memberCount': memberCount,
    };
  }
}

class MemberNewByDateViewEdge {
  const MemberNewByDateViewEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final MemberNewByDateView? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory MemberNewByDateViewEdge.fromJson(Map<String, dynamic> json) {
    return MemberNewByDateViewEdge(
      cursor: tkwfDecodeString(json['cursor'], 'MemberNewByDateViewEdge.cursor'),
      node: json['node'] == null ? null : MemberNewByDateView.fromJson(tkwfDecodeMap(json['node'], 'MemberNewByDateViewEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class MemberNewByDateViewFilterInput {
  const MemberNewByDateViewFilterInput({
    this.and,
    this.or,
    this.id,
    this.merchantUId,
    this.registerDate,
    this.memberCount,
    this.isFromPersistentSource,
  });

  final List<MemberNewByDateViewFilterInput>? and;
  final List<MemberNewByDateViewFilterInput>? or;
  final LongOperationFilterInput? id;
  final StringOperationFilterInput? merchantUId;
  final LocalDateOperationFilterInput? registerDate;
  final LongOperationFilterInput? memberCount;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'registerDate': 'registerDate',
    'memberCount': 'memberCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MemberNewByDateViewFilterInput.fromJson(Map<String, dynamic> json) {
    return MemberNewByDateViewFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<MemberNewByDateViewFilterInput>(json['and'], 'MemberNewByDateViewFilterInput.and', (item, itemPath) => MemberNewByDateViewFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<MemberNewByDateViewFilterInput>(json['or'], 'MemberNewByDateViewFilterInput.or', (item, itemPath) => MemberNewByDateViewFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'MemberNewByDateViewFilterInput.id')),
      merchantUId: json['merchantUId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['merchantUId'], 'MemberNewByDateViewFilterInput.merchantUId')),
      registerDate: json['registerDate'] == null ? null : LocalDateOperationFilterInput.fromJson(tkwfDecodeMap(json['registerDate'], 'MemberNewByDateViewFilterInput.registerDate')),
      memberCount: json['memberCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['memberCount'], 'MemberNewByDateViewFilterInput.memberCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'MemberNewByDateViewFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (merchantUId != null) 'merchantUId': merchantUId!.toJson(),
      if (registerDate != null) 'registerDate': registerDate!.toJson(),
      if (memberCount != null) 'memberCount': memberCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class MemberNewByDateViewMaxFields {
  const MemberNewByDateViewMaxFields({
    this.id,
    this.memberCount,
  });

  final String? id;
  final String? memberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'memberCount': 'memberCount',
  };

  factory MemberNewByDateViewMaxFields.fromJson(Map<String, dynamic> json) {
    return MemberNewByDateViewMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MemberNewByDateViewMaxFields.id'),
      memberCount: json['memberCount'] == null ? null : tkwfDecodeDecimal(json['memberCount'], 'MemberNewByDateViewMaxFields.memberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (memberCount != null) 'memberCount': memberCount,
    };
  }
}

class MemberNewByDateViewMinFields {
  const MemberNewByDateViewMinFields({
    this.id,
    this.memberCount,
  });

  final String? id;
  final String? memberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'memberCount': 'memberCount',
  };

  factory MemberNewByDateViewMinFields.fromJson(Map<String, dynamic> json) {
    return MemberNewByDateViewMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MemberNewByDateViewMinFields.id'),
      memberCount: json['memberCount'] == null ? null : tkwfDecodeDecimal(json['memberCount'], 'MemberNewByDateViewMinFields.memberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (memberCount != null) 'memberCount': memberCount,
    };
  }
}

class MemberNewByDateViewSortInput {
  const MemberNewByDateViewSortInput({
    this.id,
    this.merchantUId,
    this.registerDate,
    this.memberCount,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? merchantUId;
  final SortEnumType? registerDate;
  final SortEnumType? memberCount;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'merchantUId': 'merchantUId',
    'registerDate': 'registerDate',
    'memberCount': 'memberCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MemberNewByDateViewSortInput.fromJson(Map<String, dynamic> json) {
    return MemberNewByDateViewSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'MemberNewByDateViewSortInput.id')),
      merchantUId: json['merchantUId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['merchantUId'], 'MemberNewByDateViewSortInput.merchantUId')),
      registerDate: json['registerDate'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['registerDate'], 'MemberNewByDateViewSortInput.registerDate')),
      memberCount: json['memberCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['memberCount'], 'MemberNewByDateViewSortInput.memberCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'MemberNewByDateViewSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (merchantUId != null) 'merchantUId': merchantUId!.toJson(),
      if (registerDate != null) 'registerDate': registerDate!.toJson(),
      if (memberCount != null) 'memberCount': memberCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class MemberNewByDateViewSumFields {
  const MemberNewByDateViewSumFields({
    this.id,
    this.memberCount,
  });

  final String? id;
  final String? memberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'memberCount': 'memberCount',
  };

  factory MemberNewByDateViewSumFields.fromJson(Map<String, dynamic> json) {
    return MemberNewByDateViewSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MemberNewByDateViewSumFields.id'),
      memberCount: json['memberCount'] == null ? null : tkwfDecodeDecimal(json['memberCount'], 'MemberNewByDateViewSumFields.memberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (memberCount != null) 'memberCount': memberCount,
    };
  }
}

class MemberPointsLogDto {
  const MemberPointsLogDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.uId,
    required this.merchantUId,
    required this.memberUId,
    this.userName,
    required this.pointsType,
    required this.changeType,
    required this.points,
    required this.changeAmount,
    required this.balanceAfter,
    required this.source,
    this.sourceType,
    this.sourceId,
    this.remark,
    this.experienceChange,
    this.consumptionPointsChange,
    this.activePointsChange,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
    this.requestId,
  });

  final bool isFromPersistentSource;
  final int id;
  final String uId;
  final String merchantUId;
  final String memberUId;
  final String? userName;
  final String pointsType;
  final String changeType;
  final String points;
  final String changeAmount;
  final String balanceAfter;
  final String source;
  final String? sourceType;
  final int? sourceId;
  final String? remark;
  final String? experienceChange;
  final String? consumptionPointsChange;
  final String? activePointsChange;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;
  final String? requestId;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'uId': 'uId',
    'merchantUId': 'merchantUId',
    'memberUId': 'memberUId',
    'userName': 'userName',
    'pointsType': 'pointsType',
    'changeType': 'changeType',
    'points': 'points',
    'changeAmount': 'changeAmount',
    'balanceAfter': 'balanceAfter',
    'source': 'source',
    'sourceType': 'sourceType',
    'sourceId': 'sourceId',
    'remark': 'remark',
    'experienceChange': 'experienceChange',
    'consumptionPointsChange': 'consumptionPointsChange',
    'activePointsChange': 'activePointsChange',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'requestId': 'requestId',
  };

  factory MemberPointsLogDto.fromJson(Map<String, dynamic> json) {
    return MemberPointsLogDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MemberPointsLogDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MemberPointsLogDto.id'),
      uId: tkwfDecodeString(json['uId'], 'MemberPointsLogDto.uId'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'MemberPointsLogDto.merchantUId'),
      memberUId: tkwfDecodeString(json['memberUId'], 'MemberPointsLogDto.memberUId'),
      userName: json['userName'] == null ? null : tkwfDecodeString(json['userName'], 'MemberPointsLogDto.userName'),
      pointsType: tkwfDecodeString(json['pointsType'], 'MemberPointsLogDto.pointsType'),
      changeType: tkwfDecodeString(json['changeType'], 'MemberPointsLogDto.changeType'),
      points: tkwfDecodeDecimal(json['points'], 'MemberPointsLogDto.points'),
      changeAmount: tkwfDecodeDecimal(json['changeAmount'], 'MemberPointsLogDto.changeAmount'),
      balanceAfter: tkwfDecodeDecimal(json['balanceAfter'], 'MemberPointsLogDto.balanceAfter'),
      source: tkwfDecodeString(json['source'], 'MemberPointsLogDto.source'),
      sourceType: json['sourceType'] == null ? null : tkwfDecodeString(json['sourceType'], 'MemberPointsLogDto.sourceType'),
      sourceId: json['sourceId'] == null ? null : tkwfDecodeInt(json['sourceId'], 'MemberPointsLogDto.sourceId'),
      remark: json['remark'] == null ? null : tkwfDecodeString(json['remark'], 'MemberPointsLogDto.remark'),
      experienceChange: json['experienceChange'] == null ? null : tkwfDecodeDecimal(json['experienceChange'], 'MemberPointsLogDto.experienceChange'),
      consumptionPointsChange: json['consumptionPointsChange'] == null ? null : tkwfDecodeDecimal(json['consumptionPointsChange'], 'MemberPointsLogDto.consumptionPointsChange'),
      activePointsChange: json['activePointsChange'] == null ? null : tkwfDecodeDecimal(json['activePointsChange'], 'MemberPointsLogDto.activePointsChange'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MemberPointsLogDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MemberPointsLogDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'MemberPointsLogDto.isDeleted'),
      requestId: json['requestId'] == null ? null : tkwfDecodeString(json['requestId'], 'MemberPointsLogDto.requestId'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'uId': uId,
      'merchantUId': merchantUId,
      'memberUId': memberUId,
      if (userName != null) 'userName': userName,
      'pointsType': pointsType,
      'changeType': changeType,
      'points': points,
      'changeAmount': changeAmount,
      'balanceAfter': balanceAfter,
      'source': source,
      if (sourceType != null) 'sourceType': sourceType,
      if (sourceId != null) 'sourceId': sourceId,
      if (remark != null) 'remark': remark,
      if (experienceChange != null) 'experienceChange': experienceChange,
      if (consumptionPointsChange != null) 'consumptionPointsChange': consumptionPointsChange,
      if (activePointsChange != null) 'activePointsChange': activePointsChange,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
      if (requestId != null) 'requestId': requestId,
    };
  }
}

class MemberSourceDistView {
  const MemberSourceDistView({
    required this.id,
    required this.registerSource,
    required this.memberCount,
    required this.isFromPersistentSource,
  });

  final int id;
  final String registerSource;
  final int memberCount;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'registerSource': 'registerSource',
    'memberCount': 'memberCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MemberSourceDistView.fromJson(Map<String, dynamic> json) {
    return MemberSourceDistView(
      id: tkwfDecodeInt(json['id'], 'MemberSourceDistView.id'),
      registerSource: tkwfDecodeString(json['registerSource'], 'MemberSourceDistView.registerSource'),
      memberCount: tkwfDecodeInt(json['memberCount'], 'MemberSourceDistView.memberCount'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MemberSourceDistView.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'registerSource': registerSource,
      'memberCount': memberCount,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class MemberSourceDistViewAggregate {
  const MemberSourceDistViewAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final MemberSourceDistViewSumFields? sum;
  final MemberSourceDistViewAvgFields? avg;
  final MemberSourceDistViewMinFields? min;
  final MemberSourceDistViewMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory MemberSourceDistViewAggregate.fromJson(Map<String, dynamic> json) {
    return MemberSourceDistViewAggregate(
      count: tkwfDecodeInt(json['count'], 'MemberSourceDistViewAggregate.count'),
      sum: json['sum'] == null ? null : MemberSourceDistViewSumFields.fromJson(tkwfDecodeMap(json['sum'], 'MemberSourceDistViewAggregate.sum')),
      avg: json['avg'] == null ? null : MemberSourceDistViewAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'MemberSourceDistViewAggregate.avg')),
      min: json['min'] == null ? null : MemberSourceDistViewMinFields.fromJson(tkwfDecodeMap(json['min'], 'MemberSourceDistViewAggregate.min')),
      max: json['max'] == null ? null : MemberSourceDistViewMaxFields.fromJson(tkwfDecodeMap(json['max'], 'MemberSourceDistViewAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class MemberSourceDistViewAvgFields {
  const MemberSourceDistViewAvgFields({
    this.id,
    this.memberCount,
  });

  final String? id;
  final String? memberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'memberCount': 'memberCount',
  };

  factory MemberSourceDistViewAvgFields.fromJson(Map<String, dynamic> json) {
    return MemberSourceDistViewAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MemberSourceDistViewAvgFields.id'),
      memberCount: json['memberCount'] == null ? null : tkwfDecodeDecimal(json['memberCount'], 'MemberSourceDistViewAvgFields.memberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (memberCount != null) 'memberCount': memberCount,
    };
  }
}

class MemberSourceDistViewConnection {
  const MemberSourceDistViewConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<MemberSourceDistViewEdge>? edges;
  final List<MemberSourceDistView?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory MemberSourceDistViewConnection.fromJson(Map<String, dynamic> json) {
    return MemberSourceDistViewConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'MemberSourceDistViewConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<MemberSourceDistViewEdge>(json['edges'], 'MemberSourceDistViewConnection.edges', (item, itemPath) => MemberSourceDistViewEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<MemberSourceDistView?>(json['nodes'], 'MemberSourceDistViewConnection.nodes', (item, itemPath) => item == null ? null : MemberSourceDistView.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'MemberSourceDistViewConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class MemberSourceDistViewDto {
  const MemberSourceDistViewDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.registerSource,
    required this.memberCount,
  });

  final bool isFromPersistentSource;
  final int id;
  final String registerSource;
  final int memberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'registerSource': 'registerSource',
    'memberCount': 'memberCount',
  };

  factory MemberSourceDistViewDto.fromJson(Map<String, dynamic> json) {
    return MemberSourceDistViewDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MemberSourceDistViewDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MemberSourceDistViewDto.id'),
      registerSource: tkwfDecodeString(json['registerSource'], 'MemberSourceDistViewDto.registerSource'),
      memberCount: tkwfDecodeInt(json['memberCount'], 'MemberSourceDistViewDto.memberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'registerSource': registerSource,
      'memberCount': memberCount,
    };
  }
}

class MemberSourceDistViewEdge {
  const MemberSourceDistViewEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final MemberSourceDistView? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory MemberSourceDistViewEdge.fromJson(Map<String, dynamic> json) {
    return MemberSourceDistViewEdge(
      cursor: tkwfDecodeString(json['cursor'], 'MemberSourceDistViewEdge.cursor'),
      node: json['node'] == null ? null : MemberSourceDistView.fromJson(tkwfDecodeMap(json['node'], 'MemberSourceDistViewEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class MemberSourceDistViewFilterInput {
  const MemberSourceDistViewFilterInput({
    this.and,
    this.or,
    this.id,
    this.registerSource,
    this.memberCount,
    this.isFromPersistentSource,
  });

  final List<MemberSourceDistViewFilterInput>? and;
  final List<MemberSourceDistViewFilterInput>? or;
  final LongOperationFilterInput? id;
  final StringOperationFilterInput? registerSource;
  final LongOperationFilterInput? memberCount;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'registerSource': 'registerSource',
    'memberCount': 'memberCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MemberSourceDistViewFilterInput.fromJson(Map<String, dynamic> json) {
    return MemberSourceDistViewFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<MemberSourceDistViewFilterInput>(json['and'], 'MemberSourceDistViewFilterInput.and', (item, itemPath) => MemberSourceDistViewFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<MemberSourceDistViewFilterInput>(json['or'], 'MemberSourceDistViewFilterInput.or', (item, itemPath) => MemberSourceDistViewFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'MemberSourceDistViewFilterInput.id')),
      registerSource: json['registerSource'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['registerSource'], 'MemberSourceDistViewFilterInput.registerSource')),
      memberCount: json['memberCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['memberCount'], 'MemberSourceDistViewFilterInput.memberCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'MemberSourceDistViewFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (registerSource != null) 'registerSource': registerSource!.toJson(),
      if (memberCount != null) 'memberCount': memberCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class MemberSourceDistViewMaxFields {
  const MemberSourceDistViewMaxFields({
    this.id,
    this.memberCount,
  });

  final String? id;
  final String? memberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'memberCount': 'memberCount',
  };

  factory MemberSourceDistViewMaxFields.fromJson(Map<String, dynamic> json) {
    return MemberSourceDistViewMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MemberSourceDistViewMaxFields.id'),
      memberCount: json['memberCount'] == null ? null : tkwfDecodeDecimal(json['memberCount'], 'MemberSourceDistViewMaxFields.memberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (memberCount != null) 'memberCount': memberCount,
    };
  }
}

class MemberSourceDistViewMinFields {
  const MemberSourceDistViewMinFields({
    this.id,
    this.memberCount,
  });

  final String? id;
  final String? memberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'memberCount': 'memberCount',
  };

  factory MemberSourceDistViewMinFields.fromJson(Map<String, dynamic> json) {
    return MemberSourceDistViewMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MemberSourceDistViewMinFields.id'),
      memberCount: json['memberCount'] == null ? null : tkwfDecodeDecimal(json['memberCount'], 'MemberSourceDistViewMinFields.memberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (memberCount != null) 'memberCount': memberCount,
    };
  }
}

class MemberSourceDistViewSortInput {
  const MemberSourceDistViewSortInput({
    this.id,
    this.registerSource,
    this.memberCount,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? registerSource;
  final SortEnumType? memberCount;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'registerSource': 'registerSource',
    'memberCount': 'memberCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MemberSourceDistViewSortInput.fromJson(Map<String, dynamic> json) {
    return MemberSourceDistViewSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'MemberSourceDistViewSortInput.id')),
      registerSource: json['registerSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['registerSource'], 'MemberSourceDistViewSortInput.registerSource')),
      memberCount: json['memberCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['memberCount'], 'MemberSourceDistViewSortInput.memberCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'MemberSourceDistViewSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (registerSource != null) 'registerSource': registerSource!.toJson(),
      if (memberCount != null) 'memberCount': memberCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class MemberSourceDistViewSumFields {
  const MemberSourceDistViewSumFields({
    this.id,
    this.memberCount,
  });

  final String? id;
  final String? memberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'memberCount': 'memberCount',
  };

  factory MemberSourceDistViewSumFields.fromJson(Map<String, dynamic> json) {
    return MemberSourceDistViewSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MemberSourceDistViewSumFields.id'),
      memberCount: json['memberCount'] == null ? null : tkwfDecodeDecimal(json['memberCount'], 'MemberSourceDistViewSumFields.memberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (memberCount != null) 'memberCount': memberCount,
    };
  }
}

class MenuPublishLogEntity {
  const MenuPublishLogEntity({
    required this.isFromPersistentSource,
    required this.id,
    required this.channelId,
    required this.operator_,
    required this.operateAt,
    required this.action,
    this.remark,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String channelId;
  final String operator_;
  final DateTime operateAt;
  final int action;
  final String? remark;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'channelId': 'channelId',
    'operator_': 'operator',
    'operateAt': 'operateAt',
    'action': 'action',
    'remark': 'remark',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory MenuPublishLogEntity.fromJson(Map<String, dynamic> json) {
    return MenuPublishLogEntity(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MenuPublishLogEntity.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MenuPublishLogEntity.id'),
      channelId: tkwfDecodeString(json['channelId'], 'MenuPublishLogEntity.channelId'),
      operator_: tkwfDecodeString(json['operator'], 'MenuPublishLogEntity.operator'),
      operateAt: tkwfDecodeDateTime(json['operateAt'], 'MenuPublishLogEntity.operateAt'),
      action: tkwfDecodeInt(json['action'], 'MenuPublishLogEntity.action'),
      remark: json['remark'] == null ? null : tkwfDecodeString(json['remark'], 'MenuPublishLogEntity.remark'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MenuPublishLogEntity.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MenuPublishLogEntity.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'channelId': channelId,
      'operator': operator_,
      'operateAt': tkwfEncodeDateTime(operateAt),
      'action': action,
      if (remark != null) 'remark': remark,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class MenuPublishLogEntityDto {
  const MenuPublishLogEntityDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.channelId,
    required this.operator_,
    required this.operateAt,
    required this.action,
    this.remark,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String channelId;
  final String operator_;
  final DateTime operateAt;
  final int action;
  final String? remark;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'channelId': 'channelId',
    'operator_': 'operator',
    'operateAt': 'operateAt',
    'action': 'action',
    'remark': 'remark',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory MenuPublishLogEntityDto.fromJson(Map<String, dynamic> json) {
    return MenuPublishLogEntityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MenuPublishLogEntityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MenuPublishLogEntityDto.id'),
      channelId: tkwfDecodeString(json['channelId'], 'MenuPublishLogEntityDto.channelId'),
      operator_: tkwfDecodeString(json['operator'], 'MenuPublishLogEntityDto.operator'),
      operateAt: tkwfDecodeDateTime(json['operateAt'], 'MenuPublishLogEntityDto.operateAt'),
      action: tkwfDecodeInt(json['action'], 'MenuPublishLogEntityDto.action'),
      remark: json['remark'] == null ? null : tkwfDecodeString(json['remark'], 'MenuPublishLogEntityDto.remark'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MenuPublishLogEntityDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MenuPublishLogEntityDto.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'channelId': channelId,
      'operator': operator_,
      'operateAt': tkwfEncodeDateTime(operateAt),
      'action': action,
      if (remark != null) 'remark': remark,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class MenuVersionEntity {
  const MenuVersionEntity({
    required this.isFromPersistentSource,
    required this.id,
    required this.channelId,
    required this.versionNo,
    this.beforeJson,
    required this.afterJson,
    required this.operator_,
    required this.publishedAt,
    required this.result,
    this.errorCode,
    this.errorMsg,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String channelId;
  final int versionNo;
  final String? beforeJson;
  final String afterJson;
  final String operator_;
  final DateTime publishedAt;
  final int result;
  final String? errorCode;
  final String? errorMsg;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'channelId': 'channelId',
    'versionNo': 'versionNo',
    'beforeJson': 'beforeJson',
    'afterJson': 'afterJson',
    'operator_': 'operator',
    'publishedAt': 'publishedAt',
    'result': 'result',
    'errorCode': 'errorCode',
    'errorMsg': 'errorMsg',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory MenuVersionEntity.fromJson(Map<String, dynamic> json) {
    return MenuVersionEntity(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MenuVersionEntity.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MenuVersionEntity.id'),
      channelId: tkwfDecodeString(json['channelId'], 'MenuVersionEntity.channelId'),
      versionNo: tkwfDecodeInt(json['versionNo'], 'MenuVersionEntity.versionNo'),
      beforeJson: json['beforeJson'] == null ? null : tkwfDecodeString(json['beforeJson'], 'MenuVersionEntity.beforeJson'),
      afterJson: tkwfDecodeString(json['afterJson'], 'MenuVersionEntity.afterJson'),
      operator_: tkwfDecodeString(json['operator'], 'MenuVersionEntity.operator'),
      publishedAt: tkwfDecodeDateTime(json['publishedAt'], 'MenuVersionEntity.publishedAt'),
      result: tkwfDecodeInt(json['result'], 'MenuVersionEntity.result'),
      errorCode: json['errorCode'] == null ? null : tkwfDecodeString(json['errorCode'], 'MenuVersionEntity.errorCode'),
      errorMsg: json['errorMsg'] == null ? null : tkwfDecodeString(json['errorMsg'], 'MenuVersionEntity.errorMsg'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MenuVersionEntity.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MenuVersionEntity.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'channelId': channelId,
      'versionNo': versionNo,
      if (beforeJson != null) 'beforeJson': beforeJson,
      'afterJson': afterJson,
      'operator': operator_,
      'publishedAt': tkwfEncodeDateTime(publishedAt),
      'result': result,
      if (errorCode != null) 'errorCode': errorCode,
      if (errorMsg != null) 'errorMsg': errorMsg,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class MenuVersionEntityDto {
  const MenuVersionEntityDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.channelId,
    required this.versionNo,
    this.beforeJson,
    required this.afterJson,
    required this.operator_,
    required this.publishedAt,
    required this.result,
    this.errorCode,
    this.errorMsg,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String channelId;
  final int versionNo;
  final String? beforeJson;
  final String afterJson;
  final String operator_;
  final DateTime publishedAt;
  final int result;
  final String? errorCode;
  final String? errorMsg;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'channelId': 'channelId',
    'versionNo': 'versionNo',
    'beforeJson': 'beforeJson',
    'afterJson': 'afterJson',
    'operator_': 'operator',
    'publishedAt': 'publishedAt',
    'result': 'result',
    'errorCode': 'errorCode',
    'errorMsg': 'errorMsg',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory MenuVersionEntityDto.fromJson(Map<String, dynamic> json) {
    return MenuVersionEntityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MenuVersionEntityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MenuVersionEntityDto.id'),
      channelId: tkwfDecodeString(json['channelId'], 'MenuVersionEntityDto.channelId'),
      versionNo: tkwfDecodeInt(json['versionNo'], 'MenuVersionEntityDto.versionNo'),
      beforeJson: json['beforeJson'] == null ? null : tkwfDecodeString(json['beforeJson'], 'MenuVersionEntityDto.beforeJson'),
      afterJson: tkwfDecodeString(json['afterJson'], 'MenuVersionEntityDto.afterJson'),
      operator_: tkwfDecodeString(json['operator'], 'MenuVersionEntityDto.operator'),
      publishedAt: tkwfDecodeDateTime(json['publishedAt'], 'MenuVersionEntityDto.publishedAt'),
      result: tkwfDecodeInt(json['result'], 'MenuVersionEntityDto.result'),
      errorCode: json['errorCode'] == null ? null : tkwfDecodeString(json['errorCode'], 'MenuVersionEntityDto.errorCode'),
      errorMsg: json['errorMsg'] == null ? null : tkwfDecodeString(json['errorMsg'], 'MenuVersionEntityDto.errorMsg'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MenuVersionEntityDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MenuVersionEntityDto.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'channelId': channelId,
      'versionNo': versionNo,
      if (beforeJson != null) 'beforeJson': beforeJson,
      'afterJson': afterJson,
      'operator': operator_,
      'publishedAt': tkwfEncodeDateTime(publishedAt),
      'result': result,
      if (errorCode != null) 'errorCode': errorCode,
      if (errorMsg != null) 'errorMsg': errorMsg,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class MerchantFinanceSummaryDto {
  const MerchantFinanceSummaryDto({
    required this.totalSales,
    required this.transactionCount,
    required this.storeCount,
    required this.memberCount,
  });

  final String totalSales;
  final int transactionCount;
  final int storeCount;
  final int memberCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'totalSales': 'totalSales',
    'transactionCount': 'transactionCount',
    'storeCount': 'storeCount',
    'memberCount': 'memberCount',
  };

  factory MerchantFinanceSummaryDto.fromJson(Map<String, dynamic> json) {
    return MerchantFinanceSummaryDto(
      totalSales: tkwfDecodeDecimal(json['totalSales'], 'MerchantFinanceSummaryDto.totalSales'),
      transactionCount: tkwfDecodeInt(json['transactionCount'], 'MerchantFinanceSummaryDto.transactionCount'),
      storeCount: tkwfDecodeInt(json['storeCount'], 'MerchantFinanceSummaryDto.storeCount'),
      memberCount: tkwfDecodeInt(json['memberCount'], 'MerchantFinanceSummaryDto.memberCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'totalSales': totalSales,
      'transactionCount': transactionCount,
      'storeCount': storeCount,
      'memberCount': memberCount,
    };
  }
}

class MerchantInfo {
  const MerchantInfo({
    required this.id,
    required this.uId,
    required this.code,
    required this.name,
    required this.shortName,
    required this.creditCode,
    required this.address,
    required this.contactPhone,
    required this.contactPerson,
    required this.contactEmail,
    required this.status,
    required this.platformTypes,
    required this.enableAutoReconciliation,
    required this.auditPassTime,
    this.externalChannelType,
    this.externalChannelId,
    required this.createTime,
    required this.updateTime,
    required this.lastOperatorUid,
    required this.isDeleted,
    required this.isFromPersistentSource,
  });

  final int id;
  final String uId;
  final String code;
  final String name;
  final String shortName;
  final String creditCode;
  final String address;
  final String contactPhone;
  final String contactPerson;
  final String contactEmail;
  final MerchantStatusEnum status;
  final String platformTypes;
  final bool enableAutoReconciliation;
  final DateTime auditPassTime;
  final String? externalChannelType;
  final String? externalChannelId;
  final DateTime createTime;
  final DateTime updateTime;
  final String lastOperatorUid;
  final bool isDeleted;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'code': 'code',
    'name': 'name',
    'shortName': 'shortName',
    'creditCode': 'creditCode',
    'address': 'address',
    'contactPhone': 'contactPhone',
    'contactPerson': 'contactPerson',
    'contactEmail': 'contactEmail',
    'status': 'status',
    'platformTypes': 'platformTypes',
    'enableAutoReconciliation': 'enableAutoReconciliation',
    'auditPassTime': 'auditPassTime',
    'externalChannelType': 'externalChannelType',
    'externalChannelId': 'externalChannelId',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'lastOperatorUid': 'lastOperatorUid',
    'isDeleted': 'isDeleted',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MerchantInfo.fromJson(Map<String, dynamic> json) {
    return MerchantInfo(
      id: tkwfDecodeInt(json['id'], 'MerchantInfo.id'),
      uId: tkwfDecodeString(json['uId'], 'MerchantInfo.uId'),
      code: tkwfDecodeString(json['code'], 'MerchantInfo.code'),
      name: tkwfDecodeString(json['name'], 'MerchantInfo.name'),
      shortName: tkwfDecodeString(json['shortName'], 'MerchantInfo.shortName'),
      creditCode: tkwfDecodeString(json['creditCode'], 'MerchantInfo.creditCode'),
      address: tkwfDecodeString(json['address'], 'MerchantInfo.address'),
      contactPhone: tkwfDecodeString(json['contactPhone'], 'MerchantInfo.contactPhone'),
      contactPerson: tkwfDecodeString(json['contactPerson'], 'MerchantInfo.contactPerson'),
      contactEmail: tkwfDecodeString(json['contactEmail'], 'MerchantInfo.contactEmail'),
      status: MerchantStatusEnum.fromWire(tkwfDecodeString(json['status'], 'MerchantInfo.status')),
      platformTypes: tkwfDecodeString(json['platformTypes'], 'MerchantInfo.platformTypes'),
      enableAutoReconciliation: tkwfDecodeBool(json['enableAutoReconciliation'], 'MerchantInfo.enableAutoReconciliation'),
      auditPassTime: tkwfDecodeDateTime(json['auditPassTime'], 'MerchantInfo.auditPassTime'),
      externalChannelType: json['externalChannelType'] == null ? null : tkwfDecodeString(json['externalChannelType'], 'MerchantInfo.externalChannelType'),
      externalChannelId: json['externalChannelId'] == null ? null : tkwfDecodeString(json['externalChannelId'], 'MerchantInfo.externalChannelId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MerchantInfo.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MerchantInfo.updateTime'),
      lastOperatorUid: tkwfDecodeString(json['lastOperatorUid'], 'MerchantInfo.lastOperatorUid'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'MerchantInfo.isDeleted'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MerchantInfo.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'uId': uId,
      'code': code,
      'name': name,
      'shortName': shortName,
      'creditCode': creditCode,
      'address': address,
      'contactPhone': contactPhone,
      'contactPerson': contactPerson,
      'contactEmail': contactEmail,
      'status': status.toJson(),
      'platformTypes': platformTypes,
      'enableAutoReconciliation': enableAutoReconciliation,
      'auditPassTime': tkwfEncodeDateTime(auditPassTime),
      if (externalChannelType != null) 'externalChannelType': externalChannelType,
      if (externalChannelId != null) 'externalChannelId': externalChannelId,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'lastOperatorUid': lastOperatorUid,
      'isDeleted': isDeleted,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class MerchantInfoAggregate {
  const MerchantInfoAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final MerchantInfoSumFields? sum;
  final MerchantInfoAvgFields? avg;
  final MerchantInfoMinFields? min;
  final MerchantInfoMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory MerchantInfoAggregate.fromJson(Map<String, dynamic> json) {
    return MerchantInfoAggregate(
      count: tkwfDecodeInt(json['count'], 'MerchantInfoAggregate.count'),
      sum: json['sum'] == null ? null : MerchantInfoSumFields.fromJson(tkwfDecodeMap(json['sum'], 'MerchantInfoAggregate.sum')),
      avg: json['avg'] == null ? null : MerchantInfoAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'MerchantInfoAggregate.avg')),
      min: json['min'] == null ? null : MerchantInfoMinFields.fromJson(tkwfDecodeMap(json['min'], 'MerchantInfoAggregate.min')),
      max: json['max'] == null ? null : MerchantInfoMaxFields.fromJson(tkwfDecodeMap(json['max'], 'MerchantInfoAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class MerchantInfoAvgFields {
  const MerchantInfoAvgFields({
    this.id,
  });

  final String? id;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
  };

  factory MerchantInfoAvgFields.fromJson(Map<String, dynamic> json) {
    return MerchantInfoAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MerchantInfoAvgFields.id'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
    };
  }
}

class MerchantInfoConnection {
  const MerchantInfoConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<MerchantInfoEdge>? edges;
  final List<MerchantInfo?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory MerchantInfoConnection.fromJson(Map<String, dynamic> json) {
    return MerchantInfoConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'MerchantInfoConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<MerchantInfoEdge>(json['edges'], 'MerchantInfoConnection.edges', (item, itemPath) => MerchantInfoEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<MerchantInfo?>(json['nodes'], 'MerchantInfoConnection.nodes', (item, itemPath) => item == null ? null : MerchantInfo.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'MerchantInfoConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class MerchantInfoDto {
  const MerchantInfoDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.uId,
    required this.code,
    required this.name,
    required this.shortName,
    required this.creditCode,
    required this.address,
    required this.contactPhone,
    required this.contactPerson,
    required this.contactEmail,
    required this.status,
    required this.platformTypes,
    required this.enableAutoReconciliation,
    required this.auditPassTime,
    this.externalChannelType,
    this.externalChannelId,
    required this.createTime,
    required this.updateTime,
    required this.lastOperatorUid,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String uId;
  final String code;
  final String name;
  final String shortName;
  final String creditCode;
  final String address;
  final String contactPhone;
  final String contactPerson;
  final String contactEmail;
  final MerchantStatusEnum status;
  final String platformTypes;
  final bool enableAutoReconciliation;
  final DateTime auditPassTime;
  final String? externalChannelType;
  final String? externalChannelId;
  final DateTime createTime;
  final DateTime updateTime;
  final String lastOperatorUid;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'uId': 'uId',
    'code': 'code',
    'name': 'name',
    'shortName': 'shortName',
    'creditCode': 'creditCode',
    'address': 'address',
    'contactPhone': 'contactPhone',
    'contactPerson': 'contactPerson',
    'contactEmail': 'contactEmail',
    'status': 'status',
    'platformTypes': 'platformTypes',
    'enableAutoReconciliation': 'enableAutoReconciliation',
    'auditPassTime': 'auditPassTime',
    'externalChannelType': 'externalChannelType',
    'externalChannelId': 'externalChannelId',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'lastOperatorUid': 'lastOperatorUid',
    'isDeleted': 'isDeleted',
  };

  factory MerchantInfoDto.fromJson(Map<String, dynamic> json) {
    return MerchantInfoDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MerchantInfoDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MerchantInfoDto.id'),
      uId: tkwfDecodeString(json['uId'], 'MerchantInfoDto.uId'),
      code: tkwfDecodeString(json['code'], 'MerchantInfoDto.code'),
      name: tkwfDecodeString(json['name'], 'MerchantInfoDto.name'),
      shortName: tkwfDecodeString(json['shortName'], 'MerchantInfoDto.shortName'),
      creditCode: tkwfDecodeString(json['creditCode'], 'MerchantInfoDto.creditCode'),
      address: tkwfDecodeString(json['address'], 'MerchantInfoDto.address'),
      contactPhone: tkwfDecodeString(json['contactPhone'], 'MerchantInfoDto.contactPhone'),
      contactPerson: tkwfDecodeString(json['contactPerson'], 'MerchantInfoDto.contactPerson'),
      contactEmail: tkwfDecodeString(json['contactEmail'], 'MerchantInfoDto.contactEmail'),
      status: MerchantStatusEnum.fromWire(tkwfDecodeString(json['status'], 'MerchantInfoDto.status')),
      platformTypes: tkwfDecodeString(json['platformTypes'], 'MerchantInfoDto.platformTypes'),
      enableAutoReconciliation: tkwfDecodeBool(json['enableAutoReconciliation'], 'MerchantInfoDto.enableAutoReconciliation'),
      auditPassTime: tkwfDecodeDateTime(json['auditPassTime'], 'MerchantInfoDto.auditPassTime'),
      externalChannelType: json['externalChannelType'] == null ? null : tkwfDecodeString(json['externalChannelType'], 'MerchantInfoDto.externalChannelType'),
      externalChannelId: json['externalChannelId'] == null ? null : tkwfDecodeString(json['externalChannelId'], 'MerchantInfoDto.externalChannelId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MerchantInfoDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MerchantInfoDto.updateTime'),
      lastOperatorUid: tkwfDecodeString(json['lastOperatorUid'], 'MerchantInfoDto.lastOperatorUid'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'MerchantInfoDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'uId': uId,
      'code': code,
      'name': name,
      'shortName': shortName,
      'creditCode': creditCode,
      'address': address,
      'contactPhone': contactPhone,
      'contactPerson': contactPerson,
      'contactEmail': contactEmail,
      'status': status.toJson(),
      'platformTypes': platformTypes,
      'enableAutoReconciliation': enableAutoReconciliation,
      'auditPassTime': tkwfEncodeDateTime(auditPassTime),
      if (externalChannelType != null) 'externalChannelType': externalChannelType,
      if (externalChannelId != null) 'externalChannelId': externalChannelId,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'lastOperatorUid': lastOperatorUid,
      'isDeleted': isDeleted,
    };
  }
}

class MerchantInfoEdge {
  const MerchantInfoEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final MerchantInfo? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory MerchantInfoEdge.fromJson(Map<String, dynamic> json) {
    return MerchantInfoEdge(
      cursor: tkwfDecodeString(json['cursor'], 'MerchantInfoEdge.cursor'),
      node: json['node'] == null ? null : MerchantInfo.fromJson(tkwfDecodeMap(json['node'], 'MerchantInfoEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class MerchantInfoFilterInput {
  const MerchantInfoFilterInput({
    this.and,
    this.or,
    this.id,
    this.uId,
    this.code,
    this.name,
    this.shortName,
    this.creditCode,
    this.address,
    this.contactPhone,
    this.contactPerson,
    this.contactEmail,
    this.status,
    this.platformTypes,
    this.enableAutoReconciliation,
    this.auditPassTime,
    this.externalChannelType,
    this.externalChannelId,
    this.createTime,
    this.updateTime,
    this.lastOperatorUid,
    this.isDeleted,
    this.isFromPersistentSource,
  });

  final List<MerchantInfoFilterInput>? and;
  final List<MerchantInfoFilterInput>? or;
  final LongOperationFilterInput? id;
  final StringOperationFilterInput? uId;
  final StringOperationFilterInput? code;
  final StringOperationFilterInput? name;
  final StringOperationFilterInput? shortName;
  final StringOperationFilterInput? creditCode;
  final StringOperationFilterInput? address;
  final StringOperationFilterInput? contactPhone;
  final StringOperationFilterInput? contactPerson;
  final StringOperationFilterInput? contactEmail;
  final MerchantStatusEnumOperationFilterInput? status;
  final StringOperationFilterInput? platformTypes;
  final BooleanOperationFilterInput? enableAutoReconciliation;
  final DateTimeOperationFilterInput? auditPassTime;
  final StringOperationFilterInput? externalChannelType;
  final StringOperationFilterInput? externalChannelId;
  final DateTimeOperationFilterInput? createTime;
  final DateTimeOperationFilterInput? updateTime;
  final StringOperationFilterInput? lastOperatorUid;
  final BooleanOperationFilterInput? isDeleted;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'uId': 'uId',
    'code': 'code',
    'name': 'name',
    'shortName': 'shortName',
    'creditCode': 'creditCode',
    'address': 'address',
    'contactPhone': 'contactPhone',
    'contactPerson': 'contactPerson',
    'contactEmail': 'contactEmail',
    'status': 'status',
    'platformTypes': 'platformTypes',
    'enableAutoReconciliation': 'enableAutoReconciliation',
    'auditPassTime': 'auditPassTime',
    'externalChannelType': 'externalChannelType',
    'externalChannelId': 'externalChannelId',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'lastOperatorUid': 'lastOperatorUid',
    'isDeleted': 'isDeleted',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MerchantInfoFilterInput.fromJson(Map<String, dynamic> json) {
    return MerchantInfoFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<MerchantInfoFilterInput>(json['and'], 'MerchantInfoFilterInput.and', (item, itemPath) => MerchantInfoFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<MerchantInfoFilterInput>(json['or'], 'MerchantInfoFilterInput.or', (item, itemPath) => MerchantInfoFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'MerchantInfoFilterInput.id')),
      uId: json['uId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['uId'], 'MerchantInfoFilterInput.uId')),
      code: json['code'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['code'], 'MerchantInfoFilterInput.code')),
      name: json['name'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['name'], 'MerchantInfoFilterInput.name')),
      shortName: json['shortName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['shortName'], 'MerchantInfoFilterInput.shortName')),
      creditCode: json['creditCode'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['creditCode'], 'MerchantInfoFilterInput.creditCode')),
      address: json['address'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['address'], 'MerchantInfoFilterInput.address')),
      contactPhone: json['contactPhone'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['contactPhone'], 'MerchantInfoFilterInput.contactPhone')),
      contactPerson: json['contactPerson'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['contactPerson'], 'MerchantInfoFilterInput.contactPerson')),
      contactEmail: json['contactEmail'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['contactEmail'], 'MerchantInfoFilterInput.contactEmail')),
      status: json['status'] == null ? null : MerchantStatusEnumOperationFilterInput.fromJson(tkwfDecodeMap(json['status'], 'MerchantInfoFilterInput.status')),
      platformTypes: json['platformTypes'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['platformTypes'], 'MerchantInfoFilterInput.platformTypes')),
      enableAutoReconciliation: json['enableAutoReconciliation'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['enableAutoReconciliation'], 'MerchantInfoFilterInput.enableAutoReconciliation')),
      auditPassTime: json['auditPassTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['auditPassTime'], 'MerchantInfoFilterInput.auditPassTime')),
      externalChannelType: json['externalChannelType'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['externalChannelType'], 'MerchantInfoFilterInput.externalChannelType')),
      externalChannelId: json['externalChannelId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['externalChannelId'], 'MerchantInfoFilterInput.externalChannelId')),
      createTime: json['createTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['createTime'], 'MerchantInfoFilterInput.createTime')),
      updateTime: json['updateTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['updateTime'], 'MerchantInfoFilterInput.updateTime')),
      lastOperatorUid: json['lastOperatorUid'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['lastOperatorUid'], 'MerchantInfoFilterInput.lastOperatorUid')),
      isDeleted: json['isDeleted'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isDeleted'], 'MerchantInfoFilterInput.isDeleted')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'MerchantInfoFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (uId != null) 'uId': uId!.toJson(),
      if (code != null) 'code': code!.toJson(),
      if (name != null) 'name': name!.toJson(),
      if (shortName != null) 'shortName': shortName!.toJson(),
      if (creditCode != null) 'creditCode': creditCode!.toJson(),
      if (address != null) 'address': address!.toJson(),
      if (contactPhone != null) 'contactPhone': contactPhone!.toJson(),
      if (contactPerson != null) 'contactPerson': contactPerson!.toJson(),
      if (contactEmail != null) 'contactEmail': contactEmail!.toJson(),
      if (status != null) 'status': status!.toJson(),
      if (platformTypes != null) 'platformTypes': platformTypes!.toJson(),
      if (enableAutoReconciliation != null) 'enableAutoReconciliation': enableAutoReconciliation!.toJson(),
      if (auditPassTime != null) 'auditPassTime': auditPassTime!.toJson(),
      if (externalChannelType != null) 'externalChannelType': externalChannelType!.toJson(),
      if (externalChannelId != null) 'externalChannelId': externalChannelId!.toJson(),
      if (createTime != null) 'createTime': createTime!.toJson(),
      if (updateTime != null) 'updateTime': updateTime!.toJson(),
      if (lastOperatorUid != null) 'lastOperatorUid': lastOperatorUid!.toJson(),
      if (isDeleted != null) 'isDeleted': isDeleted!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class MerchantInfoMaxFields {
  const MerchantInfoMaxFields({
    this.id,
  });

  final String? id;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
  };

  factory MerchantInfoMaxFields.fromJson(Map<String, dynamic> json) {
    return MerchantInfoMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MerchantInfoMaxFields.id'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
    };
  }
}

class MerchantInfoMinFields {
  const MerchantInfoMinFields({
    this.id,
  });

  final String? id;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
  };

  factory MerchantInfoMinFields.fromJson(Map<String, dynamic> json) {
    return MerchantInfoMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MerchantInfoMinFields.id'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
    };
  }
}

class MerchantInfoSortInput {
  const MerchantInfoSortInput({
    this.id,
    this.uId,
    this.code,
    this.name,
    this.shortName,
    this.creditCode,
    this.address,
    this.contactPhone,
    this.contactPerson,
    this.contactEmail,
    this.status,
    this.platformTypes,
    this.enableAutoReconciliation,
    this.auditPassTime,
    this.externalChannelType,
    this.externalChannelId,
    this.createTime,
    this.updateTime,
    this.lastOperatorUid,
    this.isDeleted,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? uId;
  final SortEnumType? code;
  final SortEnumType? name;
  final SortEnumType? shortName;
  final SortEnumType? creditCode;
  final SortEnumType? address;
  final SortEnumType? contactPhone;
  final SortEnumType? contactPerson;
  final SortEnumType? contactEmail;
  final SortEnumType? status;
  final SortEnumType? platformTypes;
  final SortEnumType? enableAutoReconciliation;
  final SortEnumType? auditPassTime;
  final SortEnumType? externalChannelType;
  final SortEnumType? externalChannelId;
  final SortEnumType? createTime;
  final SortEnumType? updateTime;
  final SortEnumType? lastOperatorUid;
  final SortEnumType? isDeleted;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'code': 'code',
    'name': 'name',
    'shortName': 'shortName',
    'creditCode': 'creditCode',
    'address': 'address',
    'contactPhone': 'contactPhone',
    'contactPerson': 'contactPerson',
    'contactEmail': 'contactEmail',
    'status': 'status',
    'platformTypes': 'platformTypes',
    'enableAutoReconciliation': 'enableAutoReconciliation',
    'auditPassTime': 'auditPassTime',
    'externalChannelType': 'externalChannelType',
    'externalChannelId': 'externalChannelId',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'lastOperatorUid': 'lastOperatorUid',
    'isDeleted': 'isDeleted',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MerchantInfoSortInput.fromJson(Map<String, dynamic> json) {
    return MerchantInfoSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'MerchantInfoSortInput.id')),
      uId: json['uId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['uId'], 'MerchantInfoSortInput.uId')),
      code: json['code'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['code'], 'MerchantInfoSortInput.code')),
      name: json['name'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['name'], 'MerchantInfoSortInput.name')),
      shortName: json['shortName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['shortName'], 'MerchantInfoSortInput.shortName')),
      creditCode: json['creditCode'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['creditCode'], 'MerchantInfoSortInput.creditCode')),
      address: json['address'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['address'], 'MerchantInfoSortInput.address')),
      contactPhone: json['contactPhone'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['contactPhone'], 'MerchantInfoSortInput.contactPhone')),
      contactPerson: json['contactPerson'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['contactPerson'], 'MerchantInfoSortInput.contactPerson')),
      contactEmail: json['contactEmail'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['contactEmail'], 'MerchantInfoSortInput.contactEmail')),
      status: json['status'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['status'], 'MerchantInfoSortInput.status')),
      platformTypes: json['platformTypes'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['platformTypes'], 'MerchantInfoSortInput.platformTypes')),
      enableAutoReconciliation: json['enableAutoReconciliation'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['enableAutoReconciliation'], 'MerchantInfoSortInput.enableAutoReconciliation')),
      auditPassTime: json['auditPassTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['auditPassTime'], 'MerchantInfoSortInput.auditPassTime')),
      externalChannelType: json['externalChannelType'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['externalChannelType'], 'MerchantInfoSortInput.externalChannelType')),
      externalChannelId: json['externalChannelId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['externalChannelId'], 'MerchantInfoSortInput.externalChannelId')),
      createTime: json['createTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['createTime'], 'MerchantInfoSortInput.createTime')),
      updateTime: json['updateTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['updateTime'], 'MerchantInfoSortInput.updateTime')),
      lastOperatorUid: json['lastOperatorUid'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['lastOperatorUid'], 'MerchantInfoSortInput.lastOperatorUid')),
      isDeleted: json['isDeleted'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isDeleted'], 'MerchantInfoSortInput.isDeleted')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'MerchantInfoSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (uId != null) 'uId': uId!.toJson(),
      if (code != null) 'code': code!.toJson(),
      if (name != null) 'name': name!.toJson(),
      if (shortName != null) 'shortName': shortName!.toJson(),
      if (creditCode != null) 'creditCode': creditCode!.toJson(),
      if (address != null) 'address': address!.toJson(),
      if (contactPhone != null) 'contactPhone': contactPhone!.toJson(),
      if (contactPerson != null) 'contactPerson': contactPerson!.toJson(),
      if (contactEmail != null) 'contactEmail': contactEmail!.toJson(),
      if (status != null) 'status': status!.toJson(),
      if (platformTypes != null) 'platformTypes': platformTypes!.toJson(),
      if (enableAutoReconciliation != null) 'enableAutoReconciliation': enableAutoReconciliation!.toJson(),
      if (auditPassTime != null) 'auditPassTime': auditPassTime!.toJson(),
      if (externalChannelType != null) 'externalChannelType': externalChannelType!.toJson(),
      if (externalChannelId != null) 'externalChannelId': externalChannelId!.toJson(),
      if (createTime != null) 'createTime': createTime!.toJson(),
      if (updateTime != null) 'updateTime': updateTime!.toJson(),
      if (lastOperatorUid != null) 'lastOperatorUid': lastOperatorUid!.toJson(),
      if (isDeleted != null) 'isDeleted': isDeleted!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class MerchantInfoSumFields {
  const MerchantInfoSumFields({
    this.id,
  });

  final String? id;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
  };

  factory MerchantInfoSumFields.fromJson(Map<String, dynamic> json) {
    return MerchantInfoSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MerchantInfoSumFields.id'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
    };
  }
}

class MerchantListResponseDto {
  const MerchantListResponseDto({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.total,
  });

  final List<MerchantInfoDto> items;
  final int page;
  final int pageSize;
  final int total;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'page': 'page',
    'pageSize': 'pageSize',
    'total': 'total',
  };

  factory MerchantListResponseDto.fromJson(Map<String, dynamic> json) {
    return MerchantListResponseDto(
      items: tkwfDecodeListOf<MerchantInfoDto>(json['items'], 'MerchantListResponseDto.items', (item, itemPath) => MerchantInfoDto.fromJson(tkwfDecodeMap(item, itemPath))),
      page: tkwfDecodeInt(json['page'], 'MerchantListResponseDto.page'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'MerchantListResponseDto.pageSize'),
      total: tkwfDecodeInt(json['total'], 'MerchantListResponseDto.total'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'page': page,
      'pageSize': pageSize,
      'total': total,
    };
  }
}

class MerchantProfileDto {
  const MerchantProfileDto({
    required this.uId,
    required this.name,
    required this.shortName,
    required this.code,
    required this.creditCode,
    required this.address,
    required this.contactPerson,
    required this.contactPhone,
    required this.contactEmail,
    required this.status,
    required this.platformTypes,
    required this.createTime,
  });

  final String uId;
  final String name;
  final String shortName;
  final String code;
  final String creditCode;
  final String address;
  final String contactPerson;
  final String contactPhone;
  final String contactEmail;
  final String status;
  final String platformTypes;
  final DateTime createTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'uId': 'uId',
    'name': 'name',
    'shortName': 'shortName',
    'code': 'code',
    'creditCode': 'creditCode',
    'address': 'address',
    'contactPerson': 'contactPerson',
    'contactPhone': 'contactPhone',
    'contactEmail': 'contactEmail',
    'status': 'status',
    'platformTypes': 'platformTypes',
    'createTime': 'createTime',
  };

  factory MerchantProfileDto.fromJson(Map<String, dynamic> json) {
    return MerchantProfileDto(
      uId: tkwfDecodeString(json['uId'], 'MerchantProfileDto.uId'),
      name: tkwfDecodeString(json['name'], 'MerchantProfileDto.name'),
      shortName: tkwfDecodeString(json['shortName'], 'MerchantProfileDto.shortName'),
      code: tkwfDecodeString(json['code'], 'MerchantProfileDto.code'),
      creditCode: tkwfDecodeString(json['creditCode'], 'MerchantProfileDto.creditCode'),
      address: tkwfDecodeString(json['address'], 'MerchantProfileDto.address'),
      contactPerson: tkwfDecodeString(json['contactPerson'], 'MerchantProfileDto.contactPerson'),
      contactPhone: tkwfDecodeString(json['contactPhone'], 'MerchantProfileDto.contactPhone'),
      contactEmail: tkwfDecodeString(json['contactEmail'], 'MerchantProfileDto.contactEmail'),
      status: tkwfDecodeString(json['status'], 'MerchantProfileDto.status'),
      platformTypes: tkwfDecodeString(json['platformTypes'], 'MerchantProfileDto.platformTypes'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MerchantProfileDto.createTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'uId': uId,
      'name': name,
      'shortName': shortName,
      'code': code,
      'creditCode': creditCode,
      'address': address,
      'contactPerson': contactPerson,
      'contactPhone': contactPhone,
      'contactEmail': contactEmail,
      'status': status,
      'platformTypes': platformTypes,
      'createTime': tkwfEncodeDateTime(createTime),
    };
  }
}

class MerchantStatusEnumOperationFilterInput {
  const MerchantStatusEnumOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
  });

  final MerchantStatusEnum? eq;
  final MerchantStatusEnum? neq;
  final List<MerchantStatusEnum>? in_;
  final List<MerchantStatusEnum>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
  };

  factory MerchantStatusEnumOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return MerchantStatusEnumOperationFilterInput(
      eq: json['eq'] == null ? null : MerchantStatusEnum.fromWire(tkwfDecodeString(json['eq'], 'MerchantStatusEnumOperationFilterInput.eq')),
      neq: json['neq'] == null ? null : MerchantStatusEnum.fromWire(tkwfDecodeString(json['neq'], 'MerchantStatusEnumOperationFilterInput.neq')),
      in_: json['in'] == null ? null : tkwfDecodeListOf<MerchantStatusEnum>(json['in'], 'MerchantStatusEnumOperationFilterInput.in', (item, itemPath) => MerchantStatusEnum.fromWire(tkwfDecodeString(item, itemPath))),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<MerchantStatusEnum>(json['nin'], 'MerchantStatusEnumOperationFilterInput.nin', (item, itemPath) => MerchantStatusEnum.fromWire(tkwfDecodeString(item, itemPath))),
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

class MerchantUserInfo {
  const MerchantUserInfo({
    required this.id,
    required this.uId,
    required this.platformUserUId,
    required this.userName,
    required this.passwordHashed,
    required this.passwordSalt,
    required this.wxUnionId,
    required this.wxOpenId,
    required this.isWxBound,
    required this.nickName,
    required this.mobile,
    required this.email,
    required this.avatar,
    required this.gender,
    required this.birthdayDate,
    required this.age,
    required this.description,
    required this.merchantUid,
    required this.department,
    required this.roles,
    required this.userStatus,
    required this.isLocked,
    required this.createTime,
    required this.updateTime,
    required this.lastLoginTime,
    required this.lastLoginIp,
    required this.isDeleted,
    required this.isFromPersistentSource,
  });

  final int id;
  final String uId;
  final String platformUserUId;
  final String userName;
  final String passwordHashed;
  final String passwordSalt;
  final String wxUnionId;
  final String wxOpenId;
  final bool isWxBound;
  final String nickName;
  final String mobile;
  final String email;
  final String avatar;
  final GenderEnum gender;
  final DateTime birthdayDate;
  final int age;
  final String description;
  final String merchantUid;
  final String department;
  final String roles;
  final UserStatusEnum userStatus;
  final bool isLocked;
  final DateTime createTime;
  final DateTime updateTime;
  final DateTime lastLoginTime;
  final String lastLoginIp;
  final bool isDeleted;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'platformUserUId': 'platformUserUId',
    'userName': 'userName',
    'passwordHashed': 'passwordHashed',
    'passwordSalt': 'passwordSalt',
    'wxUnionId': 'wxUnionId',
    'wxOpenId': 'wxOpenId',
    'isWxBound': 'isWxBound',
    'nickName': 'nickName',
    'mobile': 'mobile',
    'email': 'email',
    'avatar': 'avatar',
    'gender': 'gender',
    'birthdayDate': 'birthdayDate',
    'age': 'age',
    'description': 'description',
    'merchantUid': 'merchantUid',
    'department': 'department',
    'roles': 'roles',
    'userStatus': 'userStatus',
    'isLocked': 'isLocked',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'lastLoginTime': 'lastLoginTime',
    'lastLoginIp': 'lastLoginIp',
    'isDeleted': 'isDeleted',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MerchantUserInfo.fromJson(Map<String, dynamic> json) {
    return MerchantUserInfo(
      id: tkwfDecodeInt(json['id'], 'MerchantUserInfo.id'),
      uId: tkwfDecodeString(json['uId'], 'MerchantUserInfo.uId'),
      platformUserUId: tkwfDecodeString(json['platformUserUId'], 'MerchantUserInfo.platformUserUId'),
      userName: tkwfDecodeString(json['userName'], 'MerchantUserInfo.userName'),
      passwordHashed: tkwfDecodeString(json['passwordHashed'], 'MerchantUserInfo.passwordHashed'),
      passwordSalt: tkwfDecodeString(json['passwordSalt'], 'MerchantUserInfo.passwordSalt'),
      wxUnionId: tkwfDecodeString(json['wxUnionId'], 'MerchantUserInfo.wxUnionId'),
      wxOpenId: tkwfDecodeString(json['wxOpenId'], 'MerchantUserInfo.wxOpenId'),
      isWxBound: tkwfDecodeBool(json['isWxBound'], 'MerchantUserInfo.isWxBound'),
      nickName: tkwfDecodeString(json['nickName'], 'MerchantUserInfo.nickName'),
      mobile: tkwfDecodeString(json['mobile'], 'MerchantUserInfo.mobile'),
      email: tkwfDecodeString(json['email'], 'MerchantUserInfo.email'),
      avatar: tkwfDecodeString(json['avatar'], 'MerchantUserInfo.avatar'),
      gender: GenderEnum.fromWire(tkwfDecodeString(json['gender'], 'MerchantUserInfo.gender')),
      birthdayDate: tkwfDecodeDateTime(json['birthdayDate'], 'MerchantUserInfo.birthdayDate'),
      age: tkwfDecodeInt(json['age'], 'MerchantUserInfo.age'),
      description: tkwfDecodeString(json['description'], 'MerchantUserInfo.description'),
      merchantUid: tkwfDecodeString(json['merchantUid'], 'MerchantUserInfo.merchantUid'),
      department: tkwfDecodeString(json['department'], 'MerchantUserInfo.department'),
      roles: tkwfDecodeString(json['roles'], 'MerchantUserInfo.roles'),
      userStatus: UserStatusEnum.fromWire(tkwfDecodeString(json['userStatus'], 'MerchantUserInfo.userStatus')),
      isLocked: tkwfDecodeBool(json['isLocked'], 'MerchantUserInfo.isLocked'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MerchantUserInfo.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MerchantUserInfo.updateTime'),
      lastLoginTime: tkwfDecodeDateTime(json['lastLoginTime'], 'MerchantUserInfo.lastLoginTime'),
      lastLoginIp: tkwfDecodeString(json['lastLoginIp'], 'MerchantUserInfo.lastLoginIp'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'MerchantUserInfo.isDeleted'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MerchantUserInfo.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'uId': uId,
      'platformUserUId': platformUserUId,
      'userName': userName,
      'passwordHashed': passwordHashed,
      'passwordSalt': passwordSalt,
      'wxUnionId': wxUnionId,
      'wxOpenId': wxOpenId,
      'isWxBound': isWxBound,
      'nickName': nickName,
      'mobile': mobile,
      'email': email,
      'avatar': avatar,
      'gender': gender.toJson(),
      'birthdayDate': tkwfEncodeDateTime(birthdayDate),
      'age': age,
      'description': description,
      'merchantUid': merchantUid,
      'department': department,
      'roles': roles,
      'userStatus': userStatus.toJson(),
      'isLocked': isLocked,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'lastLoginTime': tkwfEncodeDateTime(lastLoginTime),
      'lastLoginIp': lastLoginIp,
      'isDeleted': isDeleted,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class MerchantUserInfoAggregate {
  const MerchantUserInfoAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final MerchantUserInfoSumFields? sum;
  final MerchantUserInfoAvgFields? avg;
  final MerchantUserInfoMinFields? min;
  final MerchantUserInfoMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory MerchantUserInfoAggregate.fromJson(Map<String, dynamic> json) {
    return MerchantUserInfoAggregate(
      count: tkwfDecodeInt(json['count'], 'MerchantUserInfoAggregate.count'),
      sum: json['sum'] == null ? null : MerchantUserInfoSumFields.fromJson(tkwfDecodeMap(json['sum'], 'MerchantUserInfoAggregate.sum')),
      avg: json['avg'] == null ? null : MerchantUserInfoAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'MerchantUserInfoAggregate.avg')),
      min: json['min'] == null ? null : MerchantUserInfoMinFields.fromJson(tkwfDecodeMap(json['min'], 'MerchantUserInfoAggregate.min')),
      max: json['max'] == null ? null : MerchantUserInfoMaxFields.fromJson(tkwfDecodeMap(json['max'], 'MerchantUserInfoAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class MerchantUserInfoAvgFields {
  const MerchantUserInfoAvgFields({
    this.id,
    this.age,
  });

  final String? id;
  final String? age;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'age': 'age',
  };

  factory MerchantUserInfoAvgFields.fromJson(Map<String, dynamic> json) {
    return MerchantUserInfoAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MerchantUserInfoAvgFields.id'),
      age: json['age'] == null ? null : tkwfDecodeDecimal(json['age'], 'MerchantUserInfoAvgFields.age'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (age != null) 'age': age,
    };
  }
}

class MerchantUserInfoConnection {
  const MerchantUserInfoConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<MerchantUserInfoEdge>? edges;
  final List<MerchantUserInfo?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory MerchantUserInfoConnection.fromJson(Map<String, dynamic> json) {
    return MerchantUserInfoConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'MerchantUserInfoConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<MerchantUserInfoEdge>(json['edges'], 'MerchantUserInfoConnection.edges', (item, itemPath) => MerchantUserInfoEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<MerchantUserInfo?>(json['nodes'], 'MerchantUserInfoConnection.nodes', (item, itemPath) => item == null ? null : MerchantUserInfo.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'MerchantUserInfoConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class MerchantUserInfoDto {
  const MerchantUserInfoDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.uId,
    required this.platformUserUId,
    required this.userName,
    required this.wxUnionId,
    required this.wxOpenId,
    required this.isWxBound,
    required this.nickName,
    required this.mobile,
    required this.email,
    required this.avatar,
    required this.gender,
    required this.birthdayDate,
    required this.description,
    required this.merchantUid,
    required this.department,
    required this.roles,
    required this.userStatus,
    required this.isLocked,
    required this.createTime,
    required this.updateTime,
    required this.lastLoginTime,
    required this.lastLoginIp,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String uId;
  final String platformUserUId;
  final String userName;
  final String wxUnionId;
  final String wxOpenId;
  final bool isWxBound;
  final String nickName;
  final String mobile;
  final String email;
  final String avatar;
  final GenderEnum gender;
  final DateTime birthdayDate;
  final String description;
  final String merchantUid;
  final String department;
  final String roles;
  final UserStatusEnum userStatus;
  final bool isLocked;
  final DateTime createTime;
  final DateTime updateTime;
  final DateTime lastLoginTime;
  final String lastLoginIp;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'uId': 'uId',
    'platformUserUId': 'platformUserUId',
    'userName': 'userName',
    'wxUnionId': 'wxUnionId',
    'wxOpenId': 'wxOpenId',
    'isWxBound': 'isWxBound',
    'nickName': 'nickName',
    'mobile': 'mobile',
    'email': 'email',
    'avatar': 'avatar',
    'gender': 'gender',
    'birthdayDate': 'birthdayDate',
    'description': 'description',
    'merchantUid': 'merchantUid',
    'department': 'department',
    'roles': 'roles',
    'userStatus': 'userStatus',
    'isLocked': 'isLocked',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'lastLoginTime': 'lastLoginTime',
    'lastLoginIp': 'lastLoginIp',
    'isDeleted': 'isDeleted',
  };

  factory MerchantUserInfoDto.fromJson(Map<String, dynamic> json) {
    return MerchantUserInfoDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MerchantUserInfoDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MerchantUserInfoDto.id'),
      uId: tkwfDecodeString(json['uId'], 'MerchantUserInfoDto.uId'),
      platformUserUId: tkwfDecodeString(json['platformUserUId'], 'MerchantUserInfoDto.platformUserUId'),
      userName: tkwfDecodeString(json['userName'], 'MerchantUserInfoDto.userName'),
      wxUnionId: tkwfDecodeString(json['wxUnionId'], 'MerchantUserInfoDto.wxUnionId'),
      wxOpenId: tkwfDecodeString(json['wxOpenId'], 'MerchantUserInfoDto.wxOpenId'),
      isWxBound: tkwfDecodeBool(json['isWxBound'], 'MerchantUserInfoDto.isWxBound'),
      nickName: tkwfDecodeString(json['nickName'], 'MerchantUserInfoDto.nickName'),
      mobile: tkwfDecodeString(json['mobile'], 'MerchantUserInfoDto.mobile'),
      email: tkwfDecodeString(json['email'], 'MerchantUserInfoDto.email'),
      avatar: tkwfDecodeString(json['avatar'], 'MerchantUserInfoDto.avatar'),
      gender: GenderEnum.fromWire(tkwfDecodeString(json['gender'], 'MerchantUserInfoDto.gender')),
      birthdayDate: tkwfDecodeDateTime(json['birthdayDate'], 'MerchantUserInfoDto.birthdayDate'),
      description: tkwfDecodeString(json['description'], 'MerchantUserInfoDto.description'),
      merchantUid: tkwfDecodeString(json['merchantUid'], 'MerchantUserInfoDto.merchantUid'),
      department: tkwfDecodeString(json['department'], 'MerchantUserInfoDto.department'),
      roles: tkwfDecodeString(json['roles'], 'MerchantUserInfoDto.roles'),
      userStatus: UserStatusEnum.fromWire(tkwfDecodeString(json['userStatus'], 'MerchantUserInfoDto.userStatus')),
      isLocked: tkwfDecodeBool(json['isLocked'], 'MerchantUserInfoDto.isLocked'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MerchantUserInfoDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MerchantUserInfoDto.updateTime'),
      lastLoginTime: tkwfDecodeDateTime(json['lastLoginTime'], 'MerchantUserInfoDto.lastLoginTime'),
      lastLoginIp: tkwfDecodeString(json['lastLoginIp'], 'MerchantUserInfoDto.lastLoginIp'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'MerchantUserInfoDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'uId': uId,
      'platformUserUId': platformUserUId,
      'userName': userName,
      'wxUnionId': wxUnionId,
      'wxOpenId': wxOpenId,
      'isWxBound': isWxBound,
      'nickName': nickName,
      'mobile': mobile,
      'email': email,
      'avatar': avatar,
      'gender': gender.toJson(),
      'birthdayDate': tkwfEncodeDateTime(birthdayDate),
      'description': description,
      'merchantUid': merchantUid,
      'department': department,
      'roles': roles,
      'userStatus': userStatus.toJson(),
      'isLocked': isLocked,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'lastLoginTime': tkwfEncodeDateTime(lastLoginTime),
      'lastLoginIp': lastLoginIp,
      'isDeleted': isDeleted,
    };
  }
}

class MerchantUserInfoEdge {
  const MerchantUserInfoEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final MerchantUserInfo? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory MerchantUserInfoEdge.fromJson(Map<String, dynamic> json) {
    return MerchantUserInfoEdge(
      cursor: tkwfDecodeString(json['cursor'], 'MerchantUserInfoEdge.cursor'),
      node: json['node'] == null ? null : MerchantUserInfo.fromJson(tkwfDecodeMap(json['node'], 'MerchantUserInfoEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class MerchantUserInfoFilterInput {
  const MerchantUserInfoFilterInput({
    this.and,
    this.or,
    this.id,
    this.uId,
    this.platformUserUId,
    this.userName,
    this.passwordHashed,
    this.passwordSalt,
    this.wxUnionId,
    this.wxOpenId,
    this.isWxBound,
    this.nickName,
    this.mobile,
    this.email,
    this.avatar,
    this.gender,
    this.birthdayDate,
    this.age,
    this.description,
    this.merchantUid,
    this.department,
    this.roles,
    this.userStatus,
    this.isLocked,
    this.createTime,
    this.updateTime,
    this.lastLoginTime,
    this.lastLoginIp,
    this.isDeleted,
    this.isFromPersistentSource,
  });

  final List<MerchantUserInfoFilterInput>? and;
  final List<MerchantUserInfoFilterInput>? or;
  final LongOperationFilterInput? id;
  final StringOperationFilterInput? uId;
  final StringOperationFilterInput? platformUserUId;
  final StringOperationFilterInput? userName;
  final StringOperationFilterInput? passwordHashed;
  final StringOperationFilterInput? passwordSalt;
  final StringOperationFilterInput? wxUnionId;
  final StringOperationFilterInput? wxOpenId;
  final BooleanOperationFilterInput? isWxBound;
  final StringOperationFilterInput? nickName;
  final StringOperationFilterInput? mobile;
  final StringOperationFilterInput? email;
  final StringOperationFilterInput? avatar;
  final GenderEnumOperationFilterInput? gender;
  final DateTimeOperationFilterInput? birthdayDate;
  final IntOperationFilterInput? age;
  final StringOperationFilterInput? description;
  final StringOperationFilterInput? merchantUid;
  final StringOperationFilterInput? department;
  final StringOperationFilterInput? roles;
  final UserStatusEnumOperationFilterInput? userStatus;
  final BooleanOperationFilterInput? isLocked;
  final DateTimeOperationFilterInput? createTime;
  final DateTimeOperationFilterInput? updateTime;
  final DateTimeOperationFilterInput? lastLoginTime;
  final StringOperationFilterInput? lastLoginIp;
  final BooleanOperationFilterInput? isDeleted;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'uId': 'uId',
    'platformUserUId': 'platformUserUId',
    'userName': 'userName',
    'passwordHashed': 'passwordHashed',
    'passwordSalt': 'passwordSalt',
    'wxUnionId': 'wxUnionId',
    'wxOpenId': 'wxOpenId',
    'isWxBound': 'isWxBound',
    'nickName': 'nickName',
    'mobile': 'mobile',
    'email': 'email',
    'avatar': 'avatar',
    'gender': 'gender',
    'birthdayDate': 'birthdayDate',
    'age': 'age',
    'description': 'description',
    'merchantUid': 'merchantUid',
    'department': 'department',
    'roles': 'roles',
    'userStatus': 'userStatus',
    'isLocked': 'isLocked',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'lastLoginTime': 'lastLoginTime',
    'lastLoginIp': 'lastLoginIp',
    'isDeleted': 'isDeleted',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MerchantUserInfoFilterInput.fromJson(Map<String, dynamic> json) {
    return MerchantUserInfoFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<MerchantUserInfoFilterInput>(json['and'], 'MerchantUserInfoFilterInput.and', (item, itemPath) => MerchantUserInfoFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<MerchantUserInfoFilterInput>(json['or'], 'MerchantUserInfoFilterInput.or', (item, itemPath) => MerchantUserInfoFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'MerchantUserInfoFilterInput.id')),
      uId: json['uId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['uId'], 'MerchantUserInfoFilterInput.uId')),
      platformUserUId: json['platformUserUId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['platformUserUId'], 'MerchantUserInfoFilterInput.platformUserUId')),
      userName: json['userName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['userName'], 'MerchantUserInfoFilterInput.userName')),
      passwordHashed: json['passwordHashed'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['passwordHashed'], 'MerchantUserInfoFilterInput.passwordHashed')),
      passwordSalt: json['passwordSalt'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['passwordSalt'], 'MerchantUserInfoFilterInput.passwordSalt')),
      wxUnionId: json['wxUnionId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['wxUnionId'], 'MerchantUserInfoFilterInput.wxUnionId')),
      wxOpenId: json['wxOpenId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['wxOpenId'], 'MerchantUserInfoFilterInput.wxOpenId')),
      isWxBound: json['isWxBound'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isWxBound'], 'MerchantUserInfoFilterInput.isWxBound')),
      nickName: json['nickName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['nickName'], 'MerchantUserInfoFilterInput.nickName')),
      mobile: json['mobile'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['mobile'], 'MerchantUserInfoFilterInput.mobile')),
      email: json['email'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['email'], 'MerchantUserInfoFilterInput.email')),
      avatar: json['avatar'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['avatar'], 'MerchantUserInfoFilterInput.avatar')),
      gender: json['gender'] == null ? null : GenderEnumOperationFilterInput.fromJson(tkwfDecodeMap(json['gender'], 'MerchantUserInfoFilterInput.gender')),
      birthdayDate: json['birthdayDate'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['birthdayDate'], 'MerchantUserInfoFilterInput.birthdayDate')),
      age: json['age'] == null ? null : IntOperationFilterInput.fromJson(tkwfDecodeMap(json['age'], 'MerchantUserInfoFilterInput.age')),
      description: json['description'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['description'], 'MerchantUserInfoFilterInput.description')),
      merchantUid: json['merchantUid'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['merchantUid'], 'MerchantUserInfoFilterInput.merchantUid')),
      department: json['department'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['department'], 'MerchantUserInfoFilterInput.department')),
      roles: json['roles'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['roles'], 'MerchantUserInfoFilterInput.roles')),
      userStatus: json['userStatus'] == null ? null : UserStatusEnumOperationFilterInput.fromJson(tkwfDecodeMap(json['userStatus'], 'MerchantUserInfoFilterInput.userStatus')),
      isLocked: json['isLocked'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isLocked'], 'MerchantUserInfoFilterInput.isLocked')),
      createTime: json['createTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['createTime'], 'MerchantUserInfoFilterInput.createTime')),
      updateTime: json['updateTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['updateTime'], 'MerchantUserInfoFilterInput.updateTime')),
      lastLoginTime: json['lastLoginTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['lastLoginTime'], 'MerchantUserInfoFilterInput.lastLoginTime')),
      lastLoginIp: json['lastLoginIp'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['lastLoginIp'], 'MerchantUserInfoFilterInput.lastLoginIp')),
      isDeleted: json['isDeleted'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isDeleted'], 'MerchantUserInfoFilterInput.isDeleted')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'MerchantUserInfoFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (uId != null) 'uId': uId!.toJson(),
      if (platformUserUId != null) 'platformUserUId': platformUserUId!.toJson(),
      if (userName != null) 'userName': userName!.toJson(),
      if (passwordHashed != null) 'passwordHashed': passwordHashed!.toJson(),
      if (passwordSalt != null) 'passwordSalt': passwordSalt!.toJson(),
      if (wxUnionId != null) 'wxUnionId': wxUnionId!.toJson(),
      if (wxOpenId != null) 'wxOpenId': wxOpenId!.toJson(),
      if (isWxBound != null) 'isWxBound': isWxBound!.toJson(),
      if (nickName != null) 'nickName': nickName!.toJson(),
      if (mobile != null) 'mobile': mobile!.toJson(),
      if (email != null) 'email': email!.toJson(),
      if (avatar != null) 'avatar': avatar!.toJson(),
      if (gender != null) 'gender': gender!.toJson(),
      if (birthdayDate != null) 'birthdayDate': birthdayDate!.toJson(),
      if (age != null) 'age': age!.toJson(),
      if (description != null) 'description': description!.toJson(),
      if (merchantUid != null) 'merchantUid': merchantUid!.toJson(),
      if (department != null) 'department': department!.toJson(),
      if (roles != null) 'roles': roles!.toJson(),
      if (userStatus != null) 'userStatus': userStatus!.toJson(),
      if (isLocked != null) 'isLocked': isLocked!.toJson(),
      if (createTime != null) 'createTime': createTime!.toJson(),
      if (updateTime != null) 'updateTime': updateTime!.toJson(),
      if (lastLoginTime != null) 'lastLoginTime': lastLoginTime!.toJson(),
      if (lastLoginIp != null) 'lastLoginIp': lastLoginIp!.toJson(),
      if (isDeleted != null) 'isDeleted': isDeleted!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class MerchantUserInfoMaxFields {
  const MerchantUserInfoMaxFields({
    this.id,
    this.age,
  });

  final String? id;
  final String? age;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'age': 'age',
  };

  factory MerchantUserInfoMaxFields.fromJson(Map<String, dynamic> json) {
    return MerchantUserInfoMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MerchantUserInfoMaxFields.id'),
      age: json['age'] == null ? null : tkwfDecodeDecimal(json['age'], 'MerchantUserInfoMaxFields.age'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (age != null) 'age': age,
    };
  }
}

class MerchantUserInfoMinFields {
  const MerchantUserInfoMinFields({
    this.id,
    this.age,
  });

  final String? id;
  final String? age;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'age': 'age',
  };

  factory MerchantUserInfoMinFields.fromJson(Map<String, dynamic> json) {
    return MerchantUserInfoMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MerchantUserInfoMinFields.id'),
      age: json['age'] == null ? null : tkwfDecodeDecimal(json['age'], 'MerchantUserInfoMinFields.age'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (age != null) 'age': age,
    };
  }
}

class MerchantUserInfoSortInput {
  const MerchantUserInfoSortInput({
    this.id,
    this.uId,
    this.platformUserUId,
    this.userName,
    this.passwordHashed,
    this.passwordSalt,
    this.wxUnionId,
    this.wxOpenId,
    this.isWxBound,
    this.nickName,
    this.mobile,
    this.email,
    this.avatar,
    this.gender,
    this.birthdayDate,
    this.age,
    this.description,
    this.merchantUid,
    this.department,
    this.roles,
    this.userStatus,
    this.isLocked,
    this.createTime,
    this.updateTime,
    this.lastLoginTime,
    this.lastLoginIp,
    this.isDeleted,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? uId;
  final SortEnumType? platformUserUId;
  final SortEnumType? userName;
  final SortEnumType? passwordHashed;
  final SortEnumType? passwordSalt;
  final SortEnumType? wxUnionId;
  final SortEnumType? wxOpenId;
  final SortEnumType? isWxBound;
  final SortEnumType? nickName;
  final SortEnumType? mobile;
  final SortEnumType? email;
  final SortEnumType? avatar;
  final SortEnumType? gender;
  final SortEnumType? birthdayDate;
  final SortEnumType? age;
  final SortEnumType? description;
  final SortEnumType? merchantUid;
  final SortEnumType? department;
  final SortEnumType? roles;
  final SortEnumType? userStatus;
  final SortEnumType? isLocked;
  final SortEnumType? createTime;
  final SortEnumType? updateTime;
  final SortEnumType? lastLoginTime;
  final SortEnumType? lastLoginIp;
  final SortEnumType? isDeleted;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'platformUserUId': 'platformUserUId',
    'userName': 'userName',
    'passwordHashed': 'passwordHashed',
    'passwordSalt': 'passwordSalt',
    'wxUnionId': 'wxUnionId',
    'wxOpenId': 'wxOpenId',
    'isWxBound': 'isWxBound',
    'nickName': 'nickName',
    'mobile': 'mobile',
    'email': 'email',
    'avatar': 'avatar',
    'gender': 'gender',
    'birthdayDate': 'birthdayDate',
    'age': 'age',
    'description': 'description',
    'merchantUid': 'merchantUid',
    'department': 'department',
    'roles': 'roles',
    'userStatus': 'userStatus',
    'isLocked': 'isLocked',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'lastLoginTime': 'lastLoginTime',
    'lastLoginIp': 'lastLoginIp',
    'isDeleted': 'isDeleted',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory MerchantUserInfoSortInput.fromJson(Map<String, dynamic> json) {
    return MerchantUserInfoSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'MerchantUserInfoSortInput.id')),
      uId: json['uId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['uId'], 'MerchantUserInfoSortInput.uId')),
      platformUserUId: json['platformUserUId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['platformUserUId'], 'MerchantUserInfoSortInput.platformUserUId')),
      userName: json['userName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['userName'], 'MerchantUserInfoSortInput.userName')),
      passwordHashed: json['passwordHashed'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['passwordHashed'], 'MerchantUserInfoSortInput.passwordHashed')),
      passwordSalt: json['passwordSalt'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['passwordSalt'], 'MerchantUserInfoSortInput.passwordSalt')),
      wxUnionId: json['wxUnionId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['wxUnionId'], 'MerchantUserInfoSortInput.wxUnionId')),
      wxOpenId: json['wxOpenId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['wxOpenId'], 'MerchantUserInfoSortInput.wxOpenId')),
      isWxBound: json['isWxBound'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isWxBound'], 'MerchantUserInfoSortInput.isWxBound')),
      nickName: json['nickName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['nickName'], 'MerchantUserInfoSortInput.nickName')),
      mobile: json['mobile'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['mobile'], 'MerchantUserInfoSortInput.mobile')),
      email: json['email'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['email'], 'MerchantUserInfoSortInput.email')),
      avatar: json['avatar'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['avatar'], 'MerchantUserInfoSortInput.avatar')),
      gender: json['gender'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['gender'], 'MerchantUserInfoSortInput.gender')),
      birthdayDate: json['birthdayDate'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['birthdayDate'], 'MerchantUserInfoSortInput.birthdayDate')),
      age: json['age'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['age'], 'MerchantUserInfoSortInput.age')),
      description: json['description'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['description'], 'MerchantUserInfoSortInput.description')),
      merchantUid: json['merchantUid'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['merchantUid'], 'MerchantUserInfoSortInput.merchantUid')),
      department: json['department'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['department'], 'MerchantUserInfoSortInput.department')),
      roles: json['roles'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['roles'], 'MerchantUserInfoSortInput.roles')),
      userStatus: json['userStatus'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['userStatus'], 'MerchantUserInfoSortInput.userStatus')),
      isLocked: json['isLocked'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isLocked'], 'MerchantUserInfoSortInput.isLocked')),
      createTime: json['createTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['createTime'], 'MerchantUserInfoSortInput.createTime')),
      updateTime: json['updateTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['updateTime'], 'MerchantUserInfoSortInput.updateTime')),
      lastLoginTime: json['lastLoginTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['lastLoginTime'], 'MerchantUserInfoSortInput.lastLoginTime')),
      lastLoginIp: json['lastLoginIp'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['lastLoginIp'], 'MerchantUserInfoSortInput.lastLoginIp')),
      isDeleted: json['isDeleted'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isDeleted'], 'MerchantUserInfoSortInput.isDeleted')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'MerchantUserInfoSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (uId != null) 'uId': uId!.toJson(),
      if (platformUserUId != null) 'platformUserUId': platformUserUId!.toJson(),
      if (userName != null) 'userName': userName!.toJson(),
      if (passwordHashed != null) 'passwordHashed': passwordHashed!.toJson(),
      if (passwordSalt != null) 'passwordSalt': passwordSalt!.toJson(),
      if (wxUnionId != null) 'wxUnionId': wxUnionId!.toJson(),
      if (wxOpenId != null) 'wxOpenId': wxOpenId!.toJson(),
      if (isWxBound != null) 'isWxBound': isWxBound!.toJson(),
      if (nickName != null) 'nickName': nickName!.toJson(),
      if (mobile != null) 'mobile': mobile!.toJson(),
      if (email != null) 'email': email!.toJson(),
      if (avatar != null) 'avatar': avatar!.toJson(),
      if (gender != null) 'gender': gender!.toJson(),
      if (birthdayDate != null) 'birthdayDate': birthdayDate!.toJson(),
      if (age != null) 'age': age!.toJson(),
      if (description != null) 'description': description!.toJson(),
      if (merchantUid != null) 'merchantUid': merchantUid!.toJson(),
      if (department != null) 'department': department!.toJson(),
      if (roles != null) 'roles': roles!.toJson(),
      if (userStatus != null) 'userStatus': userStatus!.toJson(),
      if (isLocked != null) 'isLocked': isLocked!.toJson(),
      if (createTime != null) 'createTime': createTime!.toJson(),
      if (updateTime != null) 'updateTime': updateTime!.toJson(),
      if (lastLoginTime != null) 'lastLoginTime': lastLoginTime!.toJson(),
      if (lastLoginIp != null) 'lastLoginIp': lastLoginIp!.toJson(),
      if (isDeleted != null) 'isDeleted': isDeleted!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class MerchantUserInfoSumFields {
  const MerchantUserInfoSumFields({
    this.id,
    this.age,
  });

  final String? id;
  final String? age;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'age': 'age',
  };

  factory MerchantUserInfoSumFields.fromJson(Map<String, dynamic> json) {
    return MerchantUserInfoSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'MerchantUserInfoSumFields.id'),
      age: json['age'] == null ? null : tkwfDecodeDecimal(json['age'], 'MerchantUserInfoSumFields.age'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (age != null) 'age': age,
    };
  }
}

class MerchantUserListResponseDto {
  const MerchantUserListResponseDto({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.total,
  });

  final List<MerchantUserInfoDto> items;
  final int page;
  final int pageSize;
  final int total;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'page': 'page',
    'pageSize': 'pageSize',
    'total': 'total',
  };

  factory MerchantUserListResponseDto.fromJson(Map<String, dynamic> json) {
    return MerchantUserListResponseDto(
      items: tkwfDecodeListOf<MerchantUserInfoDto>(json['items'], 'MerchantUserListResponseDto.items', (item, itemPath) => MerchantUserInfoDto.fromJson(tkwfDecodeMap(item, itemPath))),
      page: tkwfDecodeInt(json['page'], 'MerchantUserListResponseDto.page'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'MerchantUserListResponseDto.pageSize'),
      total: tkwfDecodeInt(json['total'], 'MerchantUserListResponseDto.total'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'page': page,
      'pageSize': pageSize,
      'total': total,
    };
  }
}

class MessageForwardLogEntity {
  const MessageForwardLogEntity({
    required this.isFromPersistentSource,
    required this.id,
    required this.channelId,
    this.msgId,
    required this.fromUserName,
    required this.messageType,
    this.matchRuleId,
    required this.forwardMode,
    this.downstreamEndpointId,
    this.statusCode,
    this.responseBody,
    this.durationMs,
    required this.status,
    this.errorMsg,
    this.forwardedAt,
    required this.retryCount,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String channelId;
  final String? msgId;
  final String fromUserName;
  final String messageType;
  final int? matchRuleId;
  final int forwardMode;
  final int? downstreamEndpointId;
  final int? statusCode;
  final String? responseBody;
  final int? durationMs;
  final int status;
  final String? errorMsg;
  final DateTime? forwardedAt;
  final int retryCount;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'channelId': 'channelId',
    'msgId': 'msgId',
    'fromUserName': 'fromUserName',
    'messageType': 'messageType',
    'matchRuleId': 'matchRuleId',
    'forwardMode': 'forwardMode',
    'downstreamEndpointId': 'downstreamEndpointId',
    'statusCode': 'statusCode',
    'responseBody': 'responseBody',
    'durationMs': 'durationMs',
    'status': 'status',
    'errorMsg': 'errorMsg',
    'forwardedAt': 'forwardedAt',
    'retryCount': 'retryCount',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory MessageForwardLogEntity.fromJson(Map<String, dynamic> json) {
    return MessageForwardLogEntity(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MessageForwardLogEntity.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MessageForwardLogEntity.id'),
      channelId: tkwfDecodeString(json['channelId'], 'MessageForwardLogEntity.channelId'),
      msgId: json['msgId'] == null ? null : tkwfDecodeString(json['msgId'], 'MessageForwardLogEntity.msgId'),
      fromUserName: tkwfDecodeString(json['fromUserName'], 'MessageForwardLogEntity.fromUserName'),
      messageType: tkwfDecodeString(json['messageType'], 'MessageForwardLogEntity.messageType'),
      matchRuleId: json['matchRuleId'] == null ? null : tkwfDecodeInt(json['matchRuleId'], 'MessageForwardLogEntity.matchRuleId'),
      forwardMode: tkwfDecodeInt(json['forwardMode'], 'MessageForwardLogEntity.forwardMode'),
      downstreamEndpointId: json['downstreamEndpointId'] == null ? null : tkwfDecodeInt(json['downstreamEndpointId'], 'MessageForwardLogEntity.downstreamEndpointId'),
      statusCode: json['statusCode'] == null ? null : tkwfDecodeInt(json['statusCode'], 'MessageForwardLogEntity.statusCode'),
      responseBody: json['responseBody'] == null ? null : tkwfDecodeString(json['responseBody'], 'MessageForwardLogEntity.responseBody'),
      durationMs: json['durationMs'] == null ? null : tkwfDecodeInt(json['durationMs'], 'MessageForwardLogEntity.durationMs'),
      status: tkwfDecodeInt(json['status'], 'MessageForwardLogEntity.status'),
      errorMsg: json['errorMsg'] == null ? null : tkwfDecodeString(json['errorMsg'], 'MessageForwardLogEntity.errorMsg'),
      forwardedAt: json['forwardedAt'] == null ? null : tkwfDecodeDateTime(json['forwardedAt'], 'MessageForwardLogEntity.forwardedAt'),
      retryCount: tkwfDecodeInt(json['retryCount'], 'MessageForwardLogEntity.retryCount'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MessageForwardLogEntity.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MessageForwardLogEntity.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'channelId': channelId,
      if (msgId != null) 'msgId': msgId,
      'fromUserName': fromUserName,
      'messageType': messageType,
      if (matchRuleId != null) 'matchRuleId': matchRuleId,
      'forwardMode': forwardMode,
      if (downstreamEndpointId != null) 'downstreamEndpointId': downstreamEndpointId,
      if (statusCode != null) 'statusCode': statusCode,
      if (responseBody != null) 'responseBody': responseBody,
      if (durationMs != null) 'durationMs': durationMs,
      'status': status,
      if (errorMsg != null) 'errorMsg': errorMsg,
      if (forwardedAt != null) 'forwardedAt': tkwfEncodeDateTime(forwardedAt!),
      'retryCount': retryCount,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class MessageForwardLogEntityDto {
  const MessageForwardLogEntityDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.channelId,
    this.msgId,
    required this.fromUserName,
    required this.messageType,
    this.matchRuleId,
    required this.forwardMode,
    this.downstreamEndpointId,
    this.statusCode,
    this.responseBody,
    this.durationMs,
    required this.status,
    this.errorMsg,
    this.forwardedAt,
    required this.retryCount,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String channelId;
  final String? msgId;
  final String fromUserName;
  final String messageType;
  final int? matchRuleId;
  final int forwardMode;
  final int? downstreamEndpointId;
  final int? statusCode;
  final String? responseBody;
  final int? durationMs;
  final int status;
  final String? errorMsg;
  final DateTime? forwardedAt;
  final int retryCount;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'channelId': 'channelId',
    'msgId': 'msgId',
    'fromUserName': 'fromUserName',
    'messageType': 'messageType',
    'matchRuleId': 'matchRuleId',
    'forwardMode': 'forwardMode',
    'downstreamEndpointId': 'downstreamEndpointId',
    'statusCode': 'statusCode',
    'responseBody': 'responseBody',
    'durationMs': 'durationMs',
    'status': 'status',
    'errorMsg': 'errorMsg',
    'forwardedAt': 'forwardedAt',
    'retryCount': 'retryCount',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory MessageForwardLogEntityDto.fromJson(Map<String, dynamic> json) {
    return MessageForwardLogEntityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MessageForwardLogEntityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MessageForwardLogEntityDto.id'),
      channelId: tkwfDecodeString(json['channelId'], 'MessageForwardLogEntityDto.channelId'),
      msgId: json['msgId'] == null ? null : tkwfDecodeString(json['msgId'], 'MessageForwardLogEntityDto.msgId'),
      fromUserName: tkwfDecodeString(json['fromUserName'], 'MessageForwardLogEntityDto.fromUserName'),
      messageType: tkwfDecodeString(json['messageType'], 'MessageForwardLogEntityDto.messageType'),
      matchRuleId: json['matchRuleId'] == null ? null : tkwfDecodeInt(json['matchRuleId'], 'MessageForwardLogEntityDto.matchRuleId'),
      forwardMode: tkwfDecodeInt(json['forwardMode'], 'MessageForwardLogEntityDto.forwardMode'),
      downstreamEndpointId: json['downstreamEndpointId'] == null ? null : tkwfDecodeInt(json['downstreamEndpointId'], 'MessageForwardLogEntityDto.downstreamEndpointId'),
      statusCode: json['statusCode'] == null ? null : tkwfDecodeInt(json['statusCode'], 'MessageForwardLogEntityDto.statusCode'),
      responseBody: json['responseBody'] == null ? null : tkwfDecodeString(json['responseBody'], 'MessageForwardLogEntityDto.responseBody'),
      durationMs: json['durationMs'] == null ? null : tkwfDecodeInt(json['durationMs'], 'MessageForwardLogEntityDto.durationMs'),
      status: tkwfDecodeInt(json['status'], 'MessageForwardLogEntityDto.status'),
      errorMsg: json['errorMsg'] == null ? null : tkwfDecodeString(json['errorMsg'], 'MessageForwardLogEntityDto.errorMsg'),
      forwardedAt: json['forwardedAt'] == null ? null : tkwfDecodeDateTime(json['forwardedAt'], 'MessageForwardLogEntityDto.forwardedAt'),
      retryCount: tkwfDecodeInt(json['retryCount'], 'MessageForwardLogEntityDto.retryCount'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MessageForwardLogEntityDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MessageForwardLogEntityDto.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'channelId': channelId,
      if (msgId != null) 'msgId': msgId,
      'fromUserName': fromUserName,
      'messageType': messageType,
      if (matchRuleId != null) 'matchRuleId': matchRuleId,
      'forwardMode': forwardMode,
      if (downstreamEndpointId != null) 'downstreamEndpointId': downstreamEndpointId,
      if (statusCode != null) 'statusCode': statusCode,
      if (responseBody != null) 'responseBody': responseBody,
      if (durationMs != null) 'durationMs': durationMs,
      'status': status,
      if (errorMsg != null) 'errorMsg': errorMsg,
      if (forwardedAt != null) 'forwardedAt': tkwfEncodeDateTime(forwardedAt!),
      'retryCount': retryCount,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class MessageRouteRuleEntity {
  const MessageRouteRuleEntity({
    required this.isFromPersistentSource,
    required this.id,
    required this.channelId,
    required this.name,
    this.msgType,
    this.event,
    required this.matchMode,
    this.triggerKey,
    required this.forwardMode,
    this.endpointId,
    required this.isEnabled,
    required this.sortOrder,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String channelId;
  final String name;
  final String? msgType;
  final String? event;
  final int matchMode;
  final String? triggerKey;
  final int forwardMode;
  final int? endpointId;
  final bool isEnabled;
  final int sortOrder;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'channelId': 'channelId',
    'name': 'name',
    'msgType': 'msgType',
    'event': 'event',
    'matchMode': 'matchMode',
    'triggerKey': 'triggerKey',
    'forwardMode': 'forwardMode',
    'endpointId': 'endpointId',
    'isEnabled': 'isEnabled',
    'sortOrder': 'sortOrder',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory MessageRouteRuleEntity.fromJson(Map<String, dynamic> json) {
    return MessageRouteRuleEntity(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MessageRouteRuleEntity.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MessageRouteRuleEntity.id'),
      channelId: tkwfDecodeString(json['channelId'], 'MessageRouteRuleEntity.channelId'),
      name: tkwfDecodeString(json['name'], 'MessageRouteRuleEntity.name'),
      msgType: json['msgType'] == null ? null : tkwfDecodeString(json['msgType'], 'MessageRouteRuleEntity.msgType'),
      event: json['event'] == null ? null : tkwfDecodeString(json['event'], 'MessageRouteRuleEntity.event'),
      matchMode: tkwfDecodeInt(json['matchMode'], 'MessageRouteRuleEntity.matchMode'),
      triggerKey: json['triggerKey'] == null ? null : tkwfDecodeString(json['triggerKey'], 'MessageRouteRuleEntity.triggerKey'),
      forwardMode: tkwfDecodeInt(json['forwardMode'], 'MessageRouteRuleEntity.forwardMode'),
      endpointId: json['endpointId'] == null ? null : tkwfDecodeInt(json['endpointId'], 'MessageRouteRuleEntity.endpointId'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'MessageRouteRuleEntity.isEnabled'),
      sortOrder: tkwfDecodeInt(json['sortOrder'], 'MessageRouteRuleEntity.sortOrder'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MessageRouteRuleEntity.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MessageRouteRuleEntity.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'channelId': channelId,
      'name': name,
      if (msgType != null) 'msgType': msgType,
      if (event != null) 'event': event,
      'matchMode': matchMode,
      if (triggerKey != null) 'triggerKey': triggerKey,
      'forwardMode': forwardMode,
      if (endpointId != null) 'endpointId': endpointId,
      'isEnabled': isEnabled,
      'sortOrder': sortOrder,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class MessageRouteRuleEntityDto {
  const MessageRouteRuleEntityDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.channelId,
    required this.name,
    this.msgType,
    this.event,
    required this.matchMode,
    this.triggerKey,
    required this.forwardMode,
    this.endpointId,
    required this.isEnabled,
    required this.sortOrder,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String channelId;
  final String name;
  final String? msgType;
  final String? event;
  final int matchMode;
  final String? triggerKey;
  final int forwardMode;
  final int? endpointId;
  final bool isEnabled;
  final int sortOrder;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'channelId': 'channelId',
    'name': 'name',
    'msgType': 'msgType',
    'event': 'event',
    'matchMode': 'matchMode',
    'triggerKey': 'triggerKey',
    'forwardMode': 'forwardMode',
    'endpointId': 'endpointId',
    'isEnabled': 'isEnabled',
    'sortOrder': 'sortOrder',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory MessageRouteRuleEntityDto.fromJson(Map<String, dynamic> json) {
    return MessageRouteRuleEntityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MessageRouteRuleEntityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MessageRouteRuleEntityDto.id'),
      channelId: tkwfDecodeString(json['channelId'], 'MessageRouteRuleEntityDto.channelId'),
      name: tkwfDecodeString(json['name'], 'MessageRouteRuleEntityDto.name'),
      msgType: json['msgType'] == null ? null : tkwfDecodeString(json['msgType'], 'MessageRouteRuleEntityDto.msgType'),
      event: json['event'] == null ? null : tkwfDecodeString(json['event'], 'MessageRouteRuleEntityDto.event'),
      matchMode: tkwfDecodeInt(json['matchMode'], 'MessageRouteRuleEntityDto.matchMode'),
      triggerKey: json['triggerKey'] == null ? null : tkwfDecodeString(json['triggerKey'], 'MessageRouteRuleEntityDto.triggerKey'),
      forwardMode: tkwfDecodeInt(json['forwardMode'], 'MessageRouteRuleEntityDto.forwardMode'),
      endpointId: json['endpointId'] == null ? null : tkwfDecodeInt(json['endpointId'], 'MessageRouteRuleEntityDto.endpointId'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'MessageRouteRuleEntityDto.isEnabled'),
      sortOrder: tkwfDecodeInt(json['sortOrder'], 'MessageRouteRuleEntityDto.sortOrder'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MessageRouteRuleEntityDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MessageRouteRuleEntityDto.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'channelId': channelId,
      'name': name,
      if (msgType != null) 'msgType': msgType,
      if (event != null) 'event': event,
      'matchMode': matchMode,
      if (triggerKey != null) 'triggerKey': triggerKey,
      'forwardMode': forwardMode,
      if (endpointId != null) 'endpointId': endpointId,
      'isEnabled': isEnabled,
      'sortOrder': sortOrder,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class MessageRouteRuleEntityInput {
  const MessageRouteRuleEntityInput({
    required this.isFromPersistentSource,
    required this.id,
    required this.channelId,
    required this.name,
    this.msgType,
    this.event,
    required this.matchMode,
    this.triggerKey,
    required this.forwardMode,
    this.endpointId,
    required this.isEnabled,
    required this.sortOrder,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String channelId;
  final String name;
  final String? msgType;
  final String? event;
  final int matchMode;
  final String? triggerKey;
  final int forwardMode;
  final int? endpointId;
  final bool isEnabled;
  final int sortOrder;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'channelId': 'channelId',
    'name': 'name',
    'msgType': 'msgType',
    'event': 'event',
    'matchMode': 'matchMode',
    'triggerKey': 'triggerKey',
    'forwardMode': 'forwardMode',
    'endpointId': 'endpointId',
    'isEnabled': 'isEnabled',
    'sortOrder': 'sortOrder',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory MessageRouteRuleEntityInput.fromJson(Map<String, dynamic> json) {
    return MessageRouteRuleEntityInput(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'MessageRouteRuleEntityInput.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'MessageRouteRuleEntityInput.id'),
      channelId: tkwfDecodeString(json['channelId'], 'MessageRouteRuleEntityInput.channelId'),
      name: tkwfDecodeString(json['name'], 'MessageRouteRuleEntityInput.name'),
      msgType: json['msgType'] == null ? null : tkwfDecodeString(json['msgType'], 'MessageRouteRuleEntityInput.msgType'),
      event: json['event'] == null ? null : tkwfDecodeString(json['event'], 'MessageRouteRuleEntityInput.event'),
      matchMode: tkwfDecodeInt(json['matchMode'], 'MessageRouteRuleEntityInput.matchMode'),
      triggerKey: json['triggerKey'] == null ? null : tkwfDecodeString(json['triggerKey'], 'MessageRouteRuleEntityInput.triggerKey'),
      forwardMode: tkwfDecodeInt(json['forwardMode'], 'MessageRouteRuleEntityInput.forwardMode'),
      endpointId: json['endpointId'] == null ? null : tkwfDecodeInt(json['endpointId'], 'MessageRouteRuleEntityInput.endpointId'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'MessageRouteRuleEntityInput.isEnabled'),
      sortOrder: tkwfDecodeInt(json['sortOrder'], 'MessageRouteRuleEntityInput.sortOrder'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'MessageRouteRuleEntityInput.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'MessageRouteRuleEntityInput.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'channelId': channelId,
      'name': name,
      if (msgType != null) 'msgType': msgType,
      if (event != null) 'event': event,
      'matchMode': matchMode,
      if (triggerKey != null) 'triggerKey': triggerKey,
      'forwardMode': forwardMode,
      if (endpointId != null) 'endpointId': endpointId,
      'isEnabled': isEnabled,
      'sortOrder': sortOrder,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class MfaLoginResult {
  const MfaLoginResult({
    required this.success,
    required this.pending,
    this.pendingTicket,
    this.method,
    this.sessionKey,
    this.userName,
    this.displayName,
    this.error,
  });

  final bool success;
  final bool pending;
  final String? pendingTicket;
  final String? method;
  final String? sessionKey;
  final String? userName;
  final String? displayName;
  final String? error;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'success': 'success',
    'pending': 'pending',
    'pendingTicket': 'pendingTicket',
    'method': 'method',
    'sessionKey': 'sessionKey',
    'userName': 'userName',
    'displayName': 'displayName',
    'error': 'error',
  };

  factory MfaLoginResult.fromJson(Map<String, dynamic> json) {
    return MfaLoginResult(
      success: tkwfDecodeBool(json['success'], 'MfaLoginResult.success'),
      pending: tkwfDecodeBool(json['pending'], 'MfaLoginResult.pending'),
      pendingTicket: json['pendingTicket'] == null ? null : tkwfDecodeString(json['pendingTicket'], 'MfaLoginResult.pendingTicket'),
      method: json['method'] == null ? null : tkwfDecodeString(json['method'], 'MfaLoginResult.method'),
      sessionKey: json['sessionKey'] == null ? null : tkwfDecodeString(json['sessionKey'], 'MfaLoginResult.sessionKey'),
      userName: json['userName'] == null ? null : tkwfDecodeString(json['userName'], 'MfaLoginResult.userName'),
      displayName: json['displayName'] == null ? null : tkwfDecodeString(json['displayName'], 'MfaLoginResult.displayName'),
      error: json['error'] == null ? null : tkwfDecodeString(json['error'], 'MfaLoginResult.error'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'success': success,
      'pending': pending,
      if (pendingTicket != null) 'pendingTicket': pendingTicket,
      if (method != null) 'method': method,
      if (sessionKey != null) 'sessionKey': sessionKey,
      if (userName != null) 'userName': userName,
      if (displayName != null) 'displayName': displayName,
      if (error != null) 'error': error,
    };
  }
}

class OAuthTicketIssueRequestInput {
  const OAuthTicketIssueRequestInput({
    required this.appId,
    required this.redirectUri,
    this.state,
    this.codeVerifier,
    required this.ticketType,
    this.userId,
    this.authType,
  });

  final String appId;
  final String redirectUri;
  final String? state;
  final String? codeVerifier;
  final String ticketType;
  final String? userId;
  final String? authType;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'appId': 'appId',
    'redirectUri': 'redirectUri',
    'state': 'state',
    'codeVerifier': 'codeVerifier',
    'ticketType': 'ticketType',
    'userId': 'userId',
    'authType': 'authType',
  };

  factory OAuthTicketIssueRequestInput.fromJson(Map<String, dynamic> json) {
    return OAuthTicketIssueRequestInput(
      appId: tkwfDecodeString(json['appId'], 'OAuthTicketIssueRequestInput.appId'),
      redirectUri: tkwfDecodeString(json['redirectUri'], 'OAuthTicketIssueRequestInput.redirectUri'),
      state: json['state'] == null ? null : tkwfDecodeString(json['state'], 'OAuthTicketIssueRequestInput.state'),
      codeVerifier: json['codeVerifier'] == null ? null : tkwfDecodeString(json['codeVerifier'], 'OAuthTicketIssueRequestInput.codeVerifier'),
      ticketType: tkwfDecodeString(json['ticketType'], 'OAuthTicketIssueRequestInput.ticketType'),
      userId: json['userId'] == null ? null : tkwfDecodeString(json['userId'], 'OAuthTicketIssueRequestInput.userId'),
      authType: json['authType'] == null ? null : tkwfDecodeString(json['authType'], 'OAuthTicketIssueRequestInput.authType'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'appId': appId,
      'redirectUri': redirectUri,
      if (state != null) 'state': state,
      if (codeVerifier != null) 'codeVerifier': codeVerifier,
      'ticketType': ticketType,
      if (userId != null) 'userId': userId,
      if (authType != null) 'authType': authType,
    };
  }
}

class OperationOverviewDto {
  const OperationOverviewDto({
    required this.day,
    required this.prevDay,
    required this.monthAvg,
    required this.prevMonthAvg,
    required this.isFirstDayOfMonth,
  });

  final OverviewMetricDto day;
  final OverviewMetricDto prevDay;
  final OverviewMetricDto monthAvg;
  final OverviewMetricDto prevMonthAvg;
  final bool isFirstDayOfMonth;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'day': 'day',
    'prevDay': 'prevDay',
    'monthAvg': 'monthAvg',
    'prevMonthAvg': 'prevMonthAvg',
    'isFirstDayOfMonth': 'isFirstDayOfMonth',
  };

  factory OperationOverviewDto.fromJson(Map<String, dynamic> json) {
    return OperationOverviewDto(
      day: OverviewMetricDto.fromJson(tkwfDecodeMap(json['day'], 'OperationOverviewDto.day')),
      prevDay: OverviewMetricDto.fromJson(tkwfDecodeMap(json['prevDay'], 'OperationOverviewDto.prevDay')),
      monthAvg: OverviewMetricDto.fromJson(tkwfDecodeMap(json['monthAvg'], 'OperationOverviewDto.monthAvg')),
      prevMonthAvg: OverviewMetricDto.fromJson(tkwfDecodeMap(json['prevMonthAvg'], 'OperationOverviewDto.prevMonthAvg')),
      isFirstDayOfMonth: tkwfDecodeBool(json['isFirstDayOfMonth'], 'OperationOverviewDto.isFirstDayOfMonth'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'day': day.toJson(),
      'prevDay': prevDay.toJson(),
      'monthAvg': monthAvg.toJson(),
      'prevMonthAvg': prevMonthAvg.toJson(),
      'isFirstDayOfMonth': isFirstDayOfMonth,
    };
  }
}

class OrderChannelEnumOperationFilterInput {
  const OrderChannelEnumOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
  });

  final OrderChannelEnum? eq;
  final OrderChannelEnum? neq;
  final List<OrderChannelEnum>? in_;
  final List<OrderChannelEnum>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
  };

  factory OrderChannelEnumOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return OrderChannelEnumOperationFilterInput(
      eq: json['eq'] == null ? null : OrderChannelEnum.fromWire(tkwfDecodeString(json['eq'], 'OrderChannelEnumOperationFilterInput.eq')),
      neq: json['neq'] == null ? null : OrderChannelEnum.fromWire(tkwfDecodeString(json['neq'], 'OrderChannelEnumOperationFilterInput.neq')),
      in_: json['in'] == null ? null : tkwfDecodeListOf<OrderChannelEnum>(json['in'], 'OrderChannelEnumOperationFilterInput.in', (item, itemPath) => OrderChannelEnum.fromWire(tkwfDecodeString(item, itemPath))),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<OrderChannelEnum>(json['nin'], 'OrderChannelEnumOperationFilterInput.nin', (item, itemPath) => OrderChannelEnum.fromWire(tkwfDecodeString(item, itemPath))),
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

class OrderStatusTypeEnumOperationFilterInput {
  const OrderStatusTypeEnumOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
  });

  final OrderStatusTypeEnum? eq;
  final OrderStatusTypeEnum? neq;
  final List<OrderStatusTypeEnum>? in_;
  final List<OrderStatusTypeEnum>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
  };

  factory OrderStatusTypeEnumOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return OrderStatusTypeEnumOperationFilterInput(
      eq: json['eq'] == null ? null : OrderStatusTypeEnum.fromWire(tkwfDecodeString(json['eq'], 'OrderStatusTypeEnumOperationFilterInput.eq')),
      neq: json['neq'] == null ? null : OrderStatusTypeEnum.fromWire(tkwfDecodeString(json['neq'], 'OrderStatusTypeEnumOperationFilterInput.neq')),
      in_: json['in'] == null ? null : tkwfDecodeListOf<OrderStatusTypeEnum>(json['in'], 'OrderStatusTypeEnumOperationFilterInput.in', (item, itemPath) => OrderStatusTypeEnum.fromWire(tkwfDecodeString(item, itemPath))),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<OrderStatusTypeEnum>(json['nin'], 'OrderStatusTypeEnumOperationFilterInput.nin', (item, itemPath) => OrderStatusTypeEnum.fromWire(tkwfDecodeString(item, itemPath))),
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

class OverviewMetricDto {
  const OverviewMetricDto({
    required this.orderCount,
    required this.salesAmount,
    required this.avgOrderValue,
    required this.newMemberCount,
    this.browseCount,
  });

  final int orderCount;
  final String salesAmount;
  final String avgOrderValue;
  final int newMemberCount;
  final int? browseCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'orderCount': 'orderCount',
    'salesAmount': 'salesAmount',
    'avgOrderValue': 'avgOrderValue',
    'newMemberCount': 'newMemberCount',
    'browseCount': 'browseCount',
  };

  factory OverviewMetricDto.fromJson(Map<String, dynamic> json) {
    return OverviewMetricDto(
      orderCount: tkwfDecodeInt(json['orderCount'], 'OverviewMetricDto.orderCount'),
      salesAmount: tkwfDecodeDecimal(json['salesAmount'], 'OverviewMetricDto.salesAmount'),
      avgOrderValue: tkwfDecodeDecimal(json['avgOrderValue'], 'OverviewMetricDto.avgOrderValue'),
      newMemberCount: tkwfDecodeInt(json['newMemberCount'], 'OverviewMetricDto.newMemberCount'),
      browseCount: json['browseCount'] == null ? null : tkwfDecodeInt(json['browseCount'], 'OverviewMetricDto.browseCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'orderCount': orderCount,
      'salesAmount': salesAmount,
      'avgOrderValue': avgOrderValue,
      'newMemberCount': newMemberCount,
      if (browseCount != null) 'browseCount': browseCount,
    };
  }
}

class PageInfo {
  const PageInfo({
    required this.hasNextPage,
    required this.hasPreviousPage,
    this.startCursor,
    this.endCursor,
  });

  final bool hasNextPage;
  final bool hasPreviousPage;
  final String? startCursor;
  final String? endCursor;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'hasNextPage': 'hasNextPage',
    'hasPreviousPage': 'hasPreviousPage',
    'startCursor': 'startCursor',
    'endCursor': 'endCursor',
  };

  factory PageInfo.fromJson(Map<String, dynamic> json) {
    return PageInfo(
      hasNextPage: tkwfDecodeBool(json['hasNextPage'], 'PageInfo.hasNextPage'),
      hasPreviousPage: tkwfDecodeBool(json['hasPreviousPage'], 'PageInfo.hasPreviousPage'),
      startCursor: json['startCursor'] == null ? null : tkwfDecodeString(json['startCursor'], 'PageInfo.startCursor'),
      endCursor: json['endCursor'] == null ? null : tkwfDecodeString(json['endCursor'], 'PageInfo.endCursor'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'hasNextPage': hasNextPage,
      'hasPreviousPage': hasPreviousPage,
      if (startCursor != null) 'startCursor': startCursor,
      if (endCursor != null) 'endCursor': endCursor,
    };
  }
}

class PagedResultOfPaymentLogViewDto {
  const PagedResultOfPaymentLogViewDto({
    required this.totalCount,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required this.hasPreviousPage,
    required this.hasNextPage,
    required this.data,
  });

  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final bool hasPreviousPage;
  final bool hasNextPage;
  final List<PaymentLogViewDto> data;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'totalCount': 'totalCount',
    'pageNumber': 'pageNumber',
    'pageSize': 'pageSize',
    'totalPages': 'totalPages',
    'hasPreviousPage': 'hasPreviousPage',
    'hasNextPage': 'hasNextPage',
    'data': 'data',
  };

  factory PagedResultOfPaymentLogViewDto.fromJson(Map<String, dynamic> json) {
    return PagedResultOfPaymentLogViewDto(
      totalCount: tkwfDecodeInt(json['totalCount'], 'PagedResultOfPaymentLogViewDto.totalCount'),
      pageNumber: tkwfDecodeInt(json['pageNumber'], 'PagedResultOfPaymentLogViewDto.pageNumber'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'PagedResultOfPaymentLogViewDto.pageSize'),
      totalPages: tkwfDecodeInt(json['totalPages'], 'PagedResultOfPaymentLogViewDto.totalPages'),
      hasPreviousPage: tkwfDecodeBool(json['hasPreviousPage'], 'PagedResultOfPaymentLogViewDto.hasPreviousPage'),
      hasNextPage: tkwfDecodeBool(json['hasNextPage'], 'PagedResultOfPaymentLogViewDto.hasNextPage'),
      data: tkwfDecodeListOf<PaymentLogViewDto>(json['data'], 'PagedResultOfPaymentLogViewDto.data', (item, itemPath) => PaymentLogViewDto.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'totalCount': totalCount,
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'totalPages': totalPages,
      'hasPreviousPage': hasPreviousPage,
      'hasNextPage': hasNextPage,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}

class ParticipateActivityRequestDtoInput {
  const ParticipateActivityRequestDtoInput({
    required this.requestId,
    required this.memberUId,
    required this.activityId,
    required this.source,
  });

  final String requestId;
  final String memberUId;
  final int activityId;
  final String source;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'requestId': 'requestId',
    'memberUId': 'memberUId',
    'activityId': 'activityId',
    'source': 'source',
  };

  factory ParticipateActivityRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return ParticipateActivityRequestDtoInput(
      requestId: tkwfDecodeString(json['requestId'], 'ParticipateActivityRequestDtoInput.requestId'),
      memberUId: tkwfDecodeString(json['memberUId'], 'ParticipateActivityRequestDtoInput.memberUId'),
      activityId: tkwfDecodeInt(json['activityId'], 'ParticipateActivityRequestDtoInput.activityId'),
      source: tkwfDecodeString(json['source'], 'ParticipateActivityRequestDtoInput.source'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'requestId': requestId,
      'memberUId': memberUId,
      'activityId': activityId,
      'source': source,
    };
  }
}

class ParticipateActivityResponseDto {
  const ParticipateActivityResponseDto({
    required this.success,
    this.errorMessage,
    this.participationId,
    this.rewards,
    required this.needVerification,
    this.verificationCode,
  });

  final bool success;
  final String? errorMessage;
  final int? participationId;
  final List<RewardDto>? rewards;
  final bool needVerification;
  final String? verificationCode;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'success': 'success',
    'errorMessage': 'errorMessage',
    'participationId': 'participationId',
    'rewards': 'rewards',
    'needVerification': 'needVerification',
    'verificationCode': 'verificationCode',
  };

  factory ParticipateActivityResponseDto.fromJson(Map<String, dynamic> json) {
    return ParticipateActivityResponseDto(
      success: tkwfDecodeBool(json['success'], 'ParticipateActivityResponseDto.success'),
      errorMessage: json['errorMessage'] == null ? null : tkwfDecodeString(json['errorMessage'], 'ParticipateActivityResponseDto.errorMessage'),
      participationId: json['participationId'] == null ? null : tkwfDecodeInt(json['participationId'], 'ParticipateActivityResponseDto.participationId'),
      rewards: json['rewards'] == null ? null : tkwfDecodeListOf<RewardDto>(json['rewards'], 'ParticipateActivityResponseDto.rewards', (item, itemPath) => RewardDto.fromJson(tkwfDecodeMap(item, itemPath))),
      needVerification: tkwfDecodeBool(json['needVerification'], 'ParticipateActivityResponseDto.needVerification'),
      verificationCode: json['verificationCode'] == null ? null : tkwfDecodeString(json['verificationCode'], 'ParticipateActivityResponseDto.verificationCode'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'success': success,
      if (errorMessage != null) 'errorMessage': errorMessage,
      if (participationId != null) 'participationId': participationId,
      if (rewards != null) 'rewards': rewards!.map((e) => e.toJson()).toList(),
      'needVerification': needVerification,
      if (verificationCode != null) 'verificationCode': verificationCode,
    };
  }
}

class PasswordLoginRequestInput {
  const PasswordLoginRequestInput({
    required this.identifier,
    required this.clientHash,
    required this.salt,
  });

  final String identifier;
  final String clientHash;
  final String salt;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'identifier': 'identifier',
    'clientHash': 'clientHash',
    'salt': 'salt',
  };

  factory PasswordLoginRequestInput.fromJson(Map<String, dynamic> json) {
    return PasswordLoginRequestInput(
      identifier: tkwfDecodeString(json['identifier'], 'PasswordLoginRequestInput.identifier'),
      clientHash: tkwfDecodeString(json['clientHash'], 'PasswordLoginRequestInput.clientHash'),
      salt: tkwfDecodeString(json['salt'], 'PasswordLoginRequestInput.salt'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'identifier': identifier,
      'clientHash': clientHash,
      'salt': salt,
    };
  }
}

class PaymentDetailModel {
  const PaymentDetailModel({
    required this.totalAmount,
    required this.actualAmount,
    required this.orderCount,
    required this.discountAmount,
    required this.couponAmount,
    required this.meituanAmount,
    required this.douyinAmount,
    required this.posAmount,
    required this.cashAmount,
    required this.cardAmount,
    required this.alipayAmount,
    required this.otherAmount,
  });

  final String totalAmount;
  final String actualAmount;
  final int orderCount;
  final String discountAmount;
  final String couponAmount;
  final String meituanAmount;
  final String douyinAmount;
  final String posAmount;
  final String cashAmount;
  final String cardAmount;
  final String alipayAmount;
  final String otherAmount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'totalAmount': 'totalAmount',
    'actualAmount': 'actualAmount',
    'orderCount': 'orderCount',
    'discountAmount': 'discountAmount',
    'couponAmount': 'couponAmount',
    'meituanAmount': 'meituanAmount',
    'douyinAmount': 'douyinAmount',
    'posAmount': 'posAmount',
    'cashAmount': 'cashAmount',
    'cardAmount': 'cardAmount',
    'alipayAmount': 'alipayAmount',
    'otherAmount': 'otherAmount',
  };

  factory PaymentDetailModel.fromJson(Map<String, dynamic> json) {
    return PaymentDetailModel(
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'PaymentDetailModel.totalAmount'),
      actualAmount: tkwfDecodeDecimal(json['actualAmount'], 'PaymentDetailModel.actualAmount'),
      orderCount: tkwfDecodeInt(json['orderCount'], 'PaymentDetailModel.orderCount'),
      discountAmount: tkwfDecodeDecimal(json['discountAmount'], 'PaymentDetailModel.discountAmount'),
      couponAmount: tkwfDecodeDecimal(json['couponAmount'], 'PaymentDetailModel.couponAmount'),
      meituanAmount: tkwfDecodeDecimal(json['meituanAmount'], 'PaymentDetailModel.meituanAmount'),
      douyinAmount: tkwfDecodeDecimal(json['douyinAmount'], 'PaymentDetailModel.douyinAmount'),
      posAmount: tkwfDecodeDecimal(json['posAmount'], 'PaymentDetailModel.posAmount'),
      cashAmount: tkwfDecodeDecimal(json['cashAmount'], 'PaymentDetailModel.cashAmount'),
      cardAmount: tkwfDecodeDecimal(json['cardAmount'], 'PaymentDetailModel.cardAmount'),
      alipayAmount: tkwfDecodeDecimal(json['alipayAmount'], 'PaymentDetailModel.alipayAmount'),
      otherAmount: tkwfDecodeDecimal(json['otherAmount'], 'PaymentDetailModel.otherAmount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'totalAmount': totalAmount,
      'actualAmount': actualAmount,
      'orderCount': orderCount,
      'discountAmount': discountAmount,
      'couponAmount': couponAmount,
      'meituanAmount': meituanAmount,
      'douyinAmount': douyinAmount,
      'posAmount': posAmount,
      'cashAmount': cashAmount,
      'cardAmount': cardAmount,
      'alipayAmount': alipayAmount,
      'otherAmount': otherAmount,
    };
  }
}

class PaymentLog {
  const PaymentLog({
    required this.id,
    required this.uId,
    required this.storeUid,
    required this.storeName,
    required this.portfolioGroupId,
    required this.portfolioItemId,
    required this.projectName,
    required this.groupName,
    required this.quantity,
    required this.comboName,
    required this.orderFromChannel,
    required this.orderTime,
    required this.orderPerson,
    required this.recommender,
    required this.orderStatus,
    this.orderRemark,
    required this.totalAmount,
    required this.discountAmount,
    required this.actualAmount,
    this.discountRemark,
    required this.tradeType,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.paymentTime,
    this.channelTradeNo,
    required this.checkoutTime,
    this.cashierRemark,
    required this.billNumber,
    this.unmappedColumns,
    required this.billCodes,
    required this.batchId,
    required this.createTime,
    required this.bizDateOnCheckout,
    this.paymentMethodsLog,
    this.paymentMethodsLogJson,
    this.portfolioGroup,
    this.portfolioItem,
    this.importBatch,
    this.storeInfo,
    required this.isFromPersistentSource,
  });

  final int id;
  final String uId;
  final String storeUid;
  final String storeName;
  final int portfolioGroupId;
  final int portfolioItemId;
  final String projectName;
  final String groupName;
  final int quantity;
  final String comboName;
  final OrderChannelEnum orderFromChannel;
  final DateTime orderTime;
  final String orderPerson;
  final String recommender;
  final OrderStatusTypeEnum orderStatus;
  final String? orderRemark;
  final String totalAmount;
  final String discountAmount;
  final String actualAmount;
  final String? discountRemark;
  final TradeTypeEnum tradeType;
  final String paymentMethod;
  final PaymentStatusTypeEnum paymentStatus;
  final DateTime paymentTime;
  final String? channelTradeNo;
  final DateTime checkoutTime;
  final String? cashierRemark;
  final String billNumber;
  final String? unmappedColumns;
  final String billCodes;
  final String batchId;
  final DateTime createTime;
  final String bizDateOnCheckout;
  final PaymentMethodsLog? paymentMethodsLog;
  final String? paymentMethodsLogJson;
  final PortfolioGroupInfo? portfolioGroup;
  final PortfolioItemInfo? portfolioItem;
  final ImportBatch? importBatch;
  final StoreInfo? storeInfo;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'quantity': 'quantity',
    'comboName': 'comboName',
    'orderFromChannel': 'orderFromChannel',
    'orderTime': 'orderTime',
    'orderPerson': 'orderPerson',
    'recommender': 'recommender',
    'orderStatus': 'orderStatus',
    'orderRemark': 'orderRemark',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'discountRemark': 'discountRemark',
    'tradeType': 'tradeType',
    'paymentMethod': 'paymentMethod',
    'paymentStatus': 'paymentStatus',
    'paymentTime': 'paymentTime',
    'channelTradeNo': 'channelTradeNo',
    'checkoutTime': 'checkoutTime',
    'cashierRemark': 'cashierRemark',
    'billNumber': 'billNumber',
    'unmappedColumns': 'unmappedColumns',
    'billCodes': 'billCodes',
    'batchId': 'batchId',
    'createTime': 'createTime',
    'bizDateOnCheckout': 'bizDateOnCheckout',
    'paymentMethodsLog': 'paymentMethodsLog',
    'paymentMethodsLogJson': 'paymentMethodsLogJson',
    'portfolioGroup': 'portfolioGroup',
    'portfolioItem': 'portfolioItem',
    'importBatch': 'importBatch',
    'storeInfo': 'storeInfo',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLog.fromJson(Map<String, dynamic> json) {
    return PaymentLog(
      id: tkwfDecodeInt(json['id'], 'PaymentLog.id'),
      uId: tkwfDecodeString(json['uId'], 'PaymentLog.uId'),
      storeUid: tkwfDecodeString(json['storeUid'], 'PaymentLog.storeUid'),
      storeName: tkwfDecodeString(json['storeName'], 'PaymentLog.storeName'),
      portfolioGroupId: tkwfDecodeInt(json['portfolioGroupId'], 'PaymentLog.portfolioGroupId'),
      portfolioItemId: tkwfDecodeInt(json['portfolioItemId'], 'PaymentLog.portfolioItemId'),
      projectName: tkwfDecodeString(json['projectName'], 'PaymentLog.projectName'),
      groupName: tkwfDecodeString(json['groupName'], 'PaymentLog.groupName'),
      quantity: tkwfDecodeInt(json['quantity'], 'PaymentLog.quantity'),
      comboName: tkwfDecodeString(json['comboName'], 'PaymentLog.comboName'),
      orderFromChannel: OrderChannelEnum.fromWire(tkwfDecodeString(json['orderFromChannel'], 'PaymentLog.orderFromChannel')),
      orderTime: tkwfDecodeDateTime(json['orderTime'], 'PaymentLog.orderTime'),
      orderPerson: tkwfDecodeString(json['orderPerson'], 'PaymentLog.orderPerson'),
      recommender: tkwfDecodeString(json['recommender'], 'PaymentLog.recommender'),
      orderStatus: OrderStatusTypeEnum.fromWire(tkwfDecodeString(json['orderStatus'], 'PaymentLog.orderStatus')),
      orderRemark: json['orderRemark'] == null ? null : tkwfDecodeString(json['orderRemark'], 'PaymentLog.orderRemark'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'PaymentLog.totalAmount'),
      discountAmount: tkwfDecodeDecimal(json['discountAmount'], 'PaymentLog.discountAmount'),
      actualAmount: tkwfDecodeDecimal(json['actualAmount'], 'PaymentLog.actualAmount'),
      discountRemark: json['discountRemark'] == null ? null : tkwfDecodeString(json['discountRemark'], 'PaymentLog.discountRemark'),
      tradeType: TradeTypeEnum.fromWire(tkwfDecodeString(json['tradeType'], 'PaymentLog.tradeType')),
      paymentMethod: tkwfDecodeString(json['paymentMethod'], 'PaymentLog.paymentMethod'),
      paymentStatus: PaymentStatusTypeEnum.fromWire(tkwfDecodeString(json['paymentStatus'], 'PaymentLog.paymentStatus')),
      paymentTime: tkwfDecodeDateTime(json['paymentTime'], 'PaymentLog.paymentTime'),
      channelTradeNo: json['channelTradeNo'] == null ? null : tkwfDecodeString(json['channelTradeNo'], 'PaymentLog.channelTradeNo'),
      checkoutTime: tkwfDecodeDateTime(json['checkoutTime'], 'PaymentLog.checkoutTime'),
      cashierRemark: json['cashierRemark'] == null ? null : tkwfDecodeString(json['cashierRemark'], 'PaymentLog.cashierRemark'),
      billNumber: tkwfDecodeString(json['billNumber'], 'PaymentLog.billNumber'),
      unmappedColumns: json['unmappedColumns'] == null ? null : tkwfDecodeString(json['unmappedColumns'], 'PaymentLog.unmappedColumns'),
      billCodes: tkwfDecodeString(json['billCodes'], 'PaymentLog.billCodes'),
      batchId: tkwfDecodeString(json['batchId'], 'PaymentLog.batchId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'PaymentLog.createTime'),
      bizDateOnCheckout: tkwfDecodeString(json['bizDateOnCheckout'], 'PaymentLog.bizDateOnCheckout'),
      paymentMethodsLog: json['paymentMethodsLog'] == null ? null : PaymentMethodsLog.fromJson(tkwfDecodeMap(json['paymentMethodsLog'], 'PaymentLog.paymentMethodsLog')),
      paymentMethodsLogJson: json['paymentMethodsLogJson'] == null ? null : tkwfDecodeString(json['paymentMethodsLogJson'], 'PaymentLog.paymentMethodsLogJson'),
      portfolioGroup: json['portfolioGroup'] == null ? null : PortfolioGroupInfo.fromJson(tkwfDecodeMap(json['portfolioGroup'], 'PaymentLog.portfolioGroup')),
      portfolioItem: json['portfolioItem'] == null ? null : PortfolioItemInfo.fromJson(tkwfDecodeMap(json['portfolioItem'], 'PaymentLog.portfolioItem')),
      importBatch: json['importBatch'] == null ? null : ImportBatch.fromJson(tkwfDecodeMap(json['importBatch'], 'PaymentLog.importBatch')),
      storeInfo: json['storeInfo'] == null ? null : StoreInfo.fromJson(tkwfDecodeMap(json['storeInfo'], 'PaymentLog.storeInfo')),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PaymentLog.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'uId': uId,
      'storeUid': storeUid,
      'storeName': storeName,
      'portfolioGroupId': portfolioGroupId,
      'portfolioItemId': portfolioItemId,
      'projectName': projectName,
      'groupName': groupName,
      'quantity': quantity,
      'comboName': comboName,
      'orderFromChannel': orderFromChannel.toJson(),
      'orderTime': tkwfEncodeDateTime(orderTime),
      'orderPerson': orderPerson,
      'recommender': recommender,
      'orderStatus': orderStatus.toJson(),
      if (orderRemark != null) 'orderRemark': orderRemark,
      'totalAmount': totalAmount,
      'discountAmount': discountAmount,
      'actualAmount': actualAmount,
      if (discountRemark != null) 'discountRemark': discountRemark,
      'tradeType': tradeType.toJson(),
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus.toJson(),
      'paymentTime': tkwfEncodeDateTime(paymentTime),
      if (channelTradeNo != null) 'channelTradeNo': channelTradeNo,
      'checkoutTime': tkwfEncodeDateTime(checkoutTime),
      if (cashierRemark != null) 'cashierRemark': cashierRemark,
      'billNumber': billNumber,
      if (unmappedColumns != null) 'unmappedColumns': unmappedColumns,
      'billCodes': billCodes,
      'batchId': batchId,
      'createTime': tkwfEncodeDateTime(createTime),
      'bizDateOnCheckout': bizDateOnCheckout,
      if (paymentMethodsLog != null) 'paymentMethodsLog': paymentMethodsLog!.toJson(),
      if (paymentMethodsLogJson != null) 'paymentMethodsLogJson': paymentMethodsLogJson,
      if (portfolioGroup != null) 'portfolioGroup': portfolioGroup!.toJson(),
      if (portfolioItem != null) 'portfolioItem': portfolioItem!.toJson(),
      if (importBatch != null) 'importBatch': importBatch!.toJson(),
      if (storeInfo != null) 'storeInfo': storeInfo!.toJson(),
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class PaymentLogAggregate {
  const PaymentLogAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final PaymentLogSumFields? sum;
  final PaymentLogAvgFields? avg;
  final PaymentLogMinFields? min;
  final PaymentLogMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory PaymentLogAggregate.fromJson(Map<String, dynamic> json) {
    return PaymentLogAggregate(
      count: tkwfDecodeInt(json['count'], 'PaymentLogAggregate.count'),
      sum: json['sum'] == null ? null : PaymentLogSumFields.fromJson(tkwfDecodeMap(json['sum'], 'PaymentLogAggregate.sum')),
      avg: json['avg'] == null ? null : PaymentLogAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'PaymentLogAggregate.avg')),
      min: json['min'] == null ? null : PaymentLogMinFields.fromJson(tkwfDecodeMap(json['min'], 'PaymentLogAggregate.min')),
      max: json['max'] == null ? null : PaymentLogMaxFields.fromJson(tkwfDecodeMap(json['max'], 'PaymentLogAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class PaymentLogAvgFields {
  const PaymentLogAvgFields({
    this.id,
    this.portfolioGroupId,
    this.portfolioItemId,
    this.quantity,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
  });

  final String? id;
  final String? portfolioGroupId;
  final String? portfolioItemId;
  final String? quantity;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'quantity': 'quantity',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
  };

  factory PaymentLogAvgFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogAvgFields.id'),
      portfolioGroupId: json['portfolioGroupId'] == null ? null : tkwfDecodeDecimal(json['portfolioGroupId'], 'PaymentLogAvgFields.portfolioGroupId'),
      portfolioItemId: json['portfolioItemId'] == null ? null : tkwfDecodeDecimal(json['portfolioItemId'], 'PaymentLogAvgFields.portfolioItemId'),
      quantity: json['quantity'] == null ? null : tkwfDecodeDecimal(json['quantity'], 'PaymentLogAvgFields.quantity'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogAvgFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogAvgFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogAvgFields.actualAmount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (portfolioGroupId != null) 'portfolioGroupId': portfolioGroupId,
      if (portfolioItemId != null) 'portfolioItemId': portfolioItemId,
      if (quantity != null) 'quantity': quantity,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
    };
  }
}

class PaymentLogConnection {
  const PaymentLogConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<PaymentLogEdge>? edges;
  final List<PaymentLog?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory PaymentLogConnection.fromJson(Map<String, dynamic> json) {
    return PaymentLogConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'PaymentLogConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<PaymentLogEdge>(json['edges'], 'PaymentLogConnection.edges', (item, itemPath) => PaymentLogEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<PaymentLog?>(json['nodes'], 'PaymentLogConnection.nodes', (item, itemPath) => item == null ? null : PaymentLog.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'PaymentLogConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class PaymentLogDailyStatView {
  const PaymentLogDailyStatView({
    required this.id,
    required this.bizDate,
    required this.totalAmount,
    required this.discountAmount,
    required this.actualAmount,
    required this.paidActualAmount,
    required this.totalCount,
    required this.paidCount,
    required this.unpaidCount,
    required this.refundCount,
    required this.isFromPersistentSource,
  });

  final int id;
  final String bizDate;
  final String totalAmount;
  final String discountAmount;
  final String actualAmount;
  final String paidActualAmount;
  final int totalCount;
  final int paidCount;
  final int unpaidCount;
  final int refundCount;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'bizDate': 'bizDate',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogDailyStatView.fromJson(Map<String, dynamic> json) {
    return PaymentLogDailyStatView(
      id: tkwfDecodeInt(json['id'], 'PaymentLogDailyStatView.id'),
      bizDate: tkwfDecodeString(json['bizDate'], 'PaymentLogDailyStatView.bizDate'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogDailyStatView.totalAmount'),
      discountAmount: tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogDailyStatView.discountAmount'),
      actualAmount: tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogDailyStatView.actualAmount'),
      paidActualAmount: tkwfDecodeDecimal(json['paidActualAmount'], 'PaymentLogDailyStatView.paidActualAmount'),
      totalCount: tkwfDecodeInt(json['totalCount'], 'PaymentLogDailyStatView.totalCount'),
      paidCount: tkwfDecodeInt(json['paidCount'], 'PaymentLogDailyStatView.paidCount'),
      unpaidCount: tkwfDecodeInt(json['unpaidCount'], 'PaymentLogDailyStatView.unpaidCount'),
      refundCount: tkwfDecodeInt(json['refundCount'], 'PaymentLogDailyStatView.refundCount'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PaymentLogDailyStatView.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'bizDate': bizDate,
      'totalAmount': totalAmount,
      'discountAmount': discountAmount,
      'actualAmount': actualAmount,
      'paidActualAmount': paidActualAmount,
      'totalCount': totalCount,
      'paidCount': paidCount,
      'unpaidCount': unpaidCount,
      'refundCount': refundCount,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class PaymentLogDailyStatViewAggregate {
  const PaymentLogDailyStatViewAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final PaymentLogDailyStatViewSumFields? sum;
  final PaymentLogDailyStatViewAvgFields? avg;
  final PaymentLogDailyStatViewMinFields? min;
  final PaymentLogDailyStatViewMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory PaymentLogDailyStatViewAggregate.fromJson(Map<String, dynamic> json) {
    return PaymentLogDailyStatViewAggregate(
      count: tkwfDecodeInt(json['count'], 'PaymentLogDailyStatViewAggregate.count'),
      sum: json['sum'] == null ? null : PaymentLogDailyStatViewSumFields.fromJson(tkwfDecodeMap(json['sum'], 'PaymentLogDailyStatViewAggregate.sum')),
      avg: json['avg'] == null ? null : PaymentLogDailyStatViewAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'PaymentLogDailyStatViewAggregate.avg')),
      min: json['min'] == null ? null : PaymentLogDailyStatViewMinFields.fromJson(tkwfDecodeMap(json['min'], 'PaymentLogDailyStatViewAggregate.min')),
      max: json['max'] == null ? null : PaymentLogDailyStatViewMaxFields.fromJson(tkwfDecodeMap(json['max'], 'PaymentLogDailyStatViewAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class PaymentLogDailyStatViewAvgFields {
  const PaymentLogDailyStatViewAvgFields({
    this.id,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.paidActualAmount,
    this.totalCount,
    this.paidCount,
    this.unpaidCount,
    this.refundCount,
  });

  final String? id;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;
  final String? paidActualAmount;
  final String? totalCount;
  final String? paidCount;
  final String? unpaidCount;
  final String? refundCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
  };

  factory PaymentLogDailyStatViewAvgFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogDailyStatViewAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogDailyStatViewAvgFields.id'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogDailyStatViewAvgFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogDailyStatViewAvgFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogDailyStatViewAvgFields.actualAmount'),
      paidActualAmount: json['paidActualAmount'] == null ? null : tkwfDecodeDecimal(json['paidActualAmount'], 'PaymentLogDailyStatViewAvgFields.paidActualAmount'),
      totalCount: json['totalCount'] == null ? null : tkwfDecodeDecimal(json['totalCount'], 'PaymentLogDailyStatViewAvgFields.totalCount'),
      paidCount: json['paidCount'] == null ? null : tkwfDecodeDecimal(json['paidCount'], 'PaymentLogDailyStatViewAvgFields.paidCount'),
      unpaidCount: json['unpaidCount'] == null ? null : tkwfDecodeDecimal(json['unpaidCount'], 'PaymentLogDailyStatViewAvgFields.unpaidCount'),
      refundCount: json['refundCount'] == null ? null : tkwfDecodeDecimal(json['refundCount'], 'PaymentLogDailyStatViewAvgFields.refundCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
      if (paidActualAmount != null) 'paidActualAmount': paidActualAmount,
      if (totalCount != null) 'totalCount': totalCount,
      if (paidCount != null) 'paidCount': paidCount,
      if (unpaidCount != null) 'unpaidCount': unpaidCount,
      if (refundCount != null) 'refundCount': refundCount,
    };
  }
}

class PaymentLogDailyStatViewConnection {
  const PaymentLogDailyStatViewConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<PaymentLogDailyStatViewEdge>? edges;
  final List<PaymentLogDailyStatView?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory PaymentLogDailyStatViewConnection.fromJson(Map<String, dynamic> json) {
    return PaymentLogDailyStatViewConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'PaymentLogDailyStatViewConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<PaymentLogDailyStatViewEdge>(json['edges'], 'PaymentLogDailyStatViewConnection.edges', (item, itemPath) => PaymentLogDailyStatViewEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<PaymentLogDailyStatView?>(json['nodes'], 'PaymentLogDailyStatViewConnection.nodes', (item, itemPath) => item == null ? null : PaymentLogDailyStatView.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'PaymentLogDailyStatViewConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class PaymentLogDailyStatViewDto {
  const PaymentLogDailyStatViewDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.bizDate,
    required this.totalAmount,
    required this.discountAmount,
    required this.actualAmount,
    required this.paidActualAmount,
    required this.totalCount,
    required this.paidCount,
    required this.unpaidCount,
    required this.refundCount,
  });

  final bool isFromPersistentSource;
  final int id;
  final String bizDate;
  final String totalAmount;
  final String discountAmount;
  final String actualAmount;
  final String paidActualAmount;
  final int totalCount;
  final int paidCount;
  final int unpaidCount;
  final int refundCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'bizDate': 'bizDate',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
  };

  factory PaymentLogDailyStatViewDto.fromJson(Map<String, dynamic> json) {
    return PaymentLogDailyStatViewDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PaymentLogDailyStatViewDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'PaymentLogDailyStatViewDto.id'),
      bizDate: tkwfDecodeString(json['bizDate'], 'PaymentLogDailyStatViewDto.bizDate'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogDailyStatViewDto.totalAmount'),
      discountAmount: tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogDailyStatViewDto.discountAmount'),
      actualAmount: tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogDailyStatViewDto.actualAmount'),
      paidActualAmount: tkwfDecodeDecimal(json['paidActualAmount'], 'PaymentLogDailyStatViewDto.paidActualAmount'),
      totalCount: tkwfDecodeInt(json['totalCount'], 'PaymentLogDailyStatViewDto.totalCount'),
      paidCount: tkwfDecodeInt(json['paidCount'], 'PaymentLogDailyStatViewDto.paidCount'),
      unpaidCount: tkwfDecodeInt(json['unpaidCount'], 'PaymentLogDailyStatViewDto.unpaidCount'),
      refundCount: tkwfDecodeInt(json['refundCount'], 'PaymentLogDailyStatViewDto.refundCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'bizDate': bizDate,
      'totalAmount': totalAmount,
      'discountAmount': discountAmount,
      'actualAmount': actualAmount,
      'paidActualAmount': paidActualAmount,
      'totalCount': totalCount,
      'paidCount': paidCount,
      'unpaidCount': unpaidCount,
      'refundCount': refundCount,
    };
  }
}

class PaymentLogDailyStatViewEdge {
  const PaymentLogDailyStatViewEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final PaymentLogDailyStatView? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory PaymentLogDailyStatViewEdge.fromJson(Map<String, dynamic> json) {
    return PaymentLogDailyStatViewEdge(
      cursor: tkwfDecodeString(json['cursor'], 'PaymentLogDailyStatViewEdge.cursor'),
      node: json['node'] == null ? null : PaymentLogDailyStatView.fromJson(tkwfDecodeMap(json['node'], 'PaymentLogDailyStatViewEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class PaymentLogDailyStatViewFilterInput {
  const PaymentLogDailyStatViewFilterInput({
    this.and,
    this.or,
    this.id,
    this.bizDate,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.paidActualAmount,
    this.totalCount,
    this.paidCount,
    this.unpaidCount,
    this.refundCount,
    this.isFromPersistentSource,
  });

  final List<PaymentLogDailyStatViewFilterInput>? and;
  final List<PaymentLogDailyStatViewFilterInput>? or;
  final LongOperationFilterInput? id;
  final LocalDateOperationFilterInput? bizDate;
  final DecimalOperationFilterInput? totalAmount;
  final DecimalOperationFilterInput? discountAmount;
  final DecimalOperationFilterInput? actualAmount;
  final DecimalOperationFilterInput? paidActualAmount;
  final LongOperationFilterInput? totalCount;
  final LongOperationFilterInput? paidCount;
  final LongOperationFilterInput? unpaidCount;
  final LongOperationFilterInput? refundCount;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'bizDate': 'bizDate',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogDailyStatViewFilterInput.fromJson(Map<String, dynamic> json) {
    return PaymentLogDailyStatViewFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<PaymentLogDailyStatViewFilterInput>(json['and'], 'PaymentLogDailyStatViewFilterInput.and', (item, itemPath) => PaymentLogDailyStatViewFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<PaymentLogDailyStatViewFilterInput>(json['or'], 'PaymentLogDailyStatViewFilterInput.or', (item, itemPath) => PaymentLogDailyStatViewFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'PaymentLogDailyStatViewFilterInput.id')),
      bizDate: json['bizDate'] == null ? null : LocalDateOperationFilterInput.fromJson(tkwfDecodeMap(json['bizDate'], 'PaymentLogDailyStatViewFilterInput.bizDate')),
      totalAmount: json['totalAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['totalAmount'], 'PaymentLogDailyStatViewFilterInput.totalAmount')),
      discountAmount: json['discountAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['discountAmount'], 'PaymentLogDailyStatViewFilterInput.discountAmount')),
      actualAmount: json['actualAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['actualAmount'], 'PaymentLogDailyStatViewFilterInput.actualAmount')),
      paidActualAmount: json['paidActualAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['paidActualAmount'], 'PaymentLogDailyStatViewFilterInput.paidActualAmount')),
      totalCount: json['totalCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['totalCount'], 'PaymentLogDailyStatViewFilterInput.totalCount')),
      paidCount: json['paidCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['paidCount'], 'PaymentLogDailyStatViewFilterInput.paidCount')),
      unpaidCount: json['unpaidCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['unpaidCount'], 'PaymentLogDailyStatViewFilterInput.unpaidCount')),
      refundCount: json['refundCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['refundCount'], 'PaymentLogDailyStatViewFilterInput.refundCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'PaymentLogDailyStatViewFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (bizDate != null) 'bizDate': bizDate!.toJson(),
      if (totalAmount != null) 'totalAmount': totalAmount!.toJson(),
      if (discountAmount != null) 'discountAmount': discountAmount!.toJson(),
      if (actualAmount != null) 'actualAmount': actualAmount!.toJson(),
      if (paidActualAmount != null) 'paidActualAmount': paidActualAmount!.toJson(),
      if (totalCount != null) 'totalCount': totalCount!.toJson(),
      if (paidCount != null) 'paidCount': paidCount!.toJson(),
      if (unpaidCount != null) 'unpaidCount': unpaidCount!.toJson(),
      if (refundCount != null) 'refundCount': refundCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class PaymentLogDailyStatViewMaxFields {
  const PaymentLogDailyStatViewMaxFields({
    this.id,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.paidActualAmount,
    this.totalCount,
    this.paidCount,
    this.unpaidCount,
    this.refundCount,
  });

  final String? id;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;
  final String? paidActualAmount;
  final String? totalCount;
  final String? paidCount;
  final String? unpaidCount;
  final String? refundCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
  };

  factory PaymentLogDailyStatViewMaxFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogDailyStatViewMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogDailyStatViewMaxFields.id'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogDailyStatViewMaxFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogDailyStatViewMaxFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogDailyStatViewMaxFields.actualAmount'),
      paidActualAmount: json['paidActualAmount'] == null ? null : tkwfDecodeDecimal(json['paidActualAmount'], 'PaymentLogDailyStatViewMaxFields.paidActualAmount'),
      totalCount: json['totalCount'] == null ? null : tkwfDecodeDecimal(json['totalCount'], 'PaymentLogDailyStatViewMaxFields.totalCount'),
      paidCount: json['paidCount'] == null ? null : tkwfDecodeDecimal(json['paidCount'], 'PaymentLogDailyStatViewMaxFields.paidCount'),
      unpaidCount: json['unpaidCount'] == null ? null : tkwfDecodeDecimal(json['unpaidCount'], 'PaymentLogDailyStatViewMaxFields.unpaidCount'),
      refundCount: json['refundCount'] == null ? null : tkwfDecodeDecimal(json['refundCount'], 'PaymentLogDailyStatViewMaxFields.refundCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
      if (paidActualAmount != null) 'paidActualAmount': paidActualAmount,
      if (totalCount != null) 'totalCount': totalCount,
      if (paidCount != null) 'paidCount': paidCount,
      if (unpaidCount != null) 'unpaidCount': unpaidCount,
      if (refundCount != null) 'refundCount': refundCount,
    };
  }
}

class PaymentLogDailyStatViewMinFields {
  const PaymentLogDailyStatViewMinFields({
    this.id,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.paidActualAmount,
    this.totalCount,
    this.paidCount,
    this.unpaidCount,
    this.refundCount,
  });

  final String? id;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;
  final String? paidActualAmount;
  final String? totalCount;
  final String? paidCount;
  final String? unpaidCount;
  final String? refundCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
  };

  factory PaymentLogDailyStatViewMinFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogDailyStatViewMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogDailyStatViewMinFields.id'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogDailyStatViewMinFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogDailyStatViewMinFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogDailyStatViewMinFields.actualAmount'),
      paidActualAmount: json['paidActualAmount'] == null ? null : tkwfDecodeDecimal(json['paidActualAmount'], 'PaymentLogDailyStatViewMinFields.paidActualAmount'),
      totalCount: json['totalCount'] == null ? null : tkwfDecodeDecimal(json['totalCount'], 'PaymentLogDailyStatViewMinFields.totalCount'),
      paidCount: json['paidCount'] == null ? null : tkwfDecodeDecimal(json['paidCount'], 'PaymentLogDailyStatViewMinFields.paidCount'),
      unpaidCount: json['unpaidCount'] == null ? null : tkwfDecodeDecimal(json['unpaidCount'], 'PaymentLogDailyStatViewMinFields.unpaidCount'),
      refundCount: json['refundCount'] == null ? null : tkwfDecodeDecimal(json['refundCount'], 'PaymentLogDailyStatViewMinFields.refundCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
      if (paidActualAmount != null) 'paidActualAmount': paidActualAmount,
      if (totalCount != null) 'totalCount': totalCount,
      if (paidCount != null) 'paidCount': paidCount,
      if (unpaidCount != null) 'unpaidCount': unpaidCount,
      if (refundCount != null) 'refundCount': refundCount,
    };
  }
}

class PaymentLogDailyStatViewSortInput {
  const PaymentLogDailyStatViewSortInput({
    this.id,
    this.bizDate,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.paidActualAmount,
    this.totalCount,
    this.paidCount,
    this.unpaidCount,
    this.refundCount,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? bizDate;
  final SortEnumType? totalAmount;
  final SortEnumType? discountAmount;
  final SortEnumType? actualAmount;
  final SortEnumType? paidActualAmount;
  final SortEnumType? totalCount;
  final SortEnumType? paidCount;
  final SortEnumType? unpaidCount;
  final SortEnumType? refundCount;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'bizDate': 'bizDate',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogDailyStatViewSortInput.fromJson(Map<String, dynamic> json) {
    return PaymentLogDailyStatViewSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'PaymentLogDailyStatViewSortInput.id')),
      bizDate: json['bizDate'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['bizDate'], 'PaymentLogDailyStatViewSortInput.bizDate')),
      totalAmount: json['totalAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['totalAmount'], 'PaymentLogDailyStatViewSortInput.totalAmount')),
      discountAmount: json['discountAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['discountAmount'], 'PaymentLogDailyStatViewSortInput.discountAmount')),
      actualAmount: json['actualAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['actualAmount'], 'PaymentLogDailyStatViewSortInput.actualAmount')),
      paidActualAmount: json['paidActualAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['paidActualAmount'], 'PaymentLogDailyStatViewSortInput.paidActualAmount')),
      totalCount: json['totalCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['totalCount'], 'PaymentLogDailyStatViewSortInput.totalCount')),
      paidCount: json['paidCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['paidCount'], 'PaymentLogDailyStatViewSortInput.paidCount')),
      unpaidCount: json['unpaidCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['unpaidCount'], 'PaymentLogDailyStatViewSortInput.unpaidCount')),
      refundCount: json['refundCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['refundCount'], 'PaymentLogDailyStatViewSortInput.refundCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'PaymentLogDailyStatViewSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (bizDate != null) 'bizDate': bizDate!.toJson(),
      if (totalAmount != null) 'totalAmount': totalAmount!.toJson(),
      if (discountAmount != null) 'discountAmount': discountAmount!.toJson(),
      if (actualAmount != null) 'actualAmount': actualAmount!.toJson(),
      if (paidActualAmount != null) 'paidActualAmount': paidActualAmount!.toJson(),
      if (totalCount != null) 'totalCount': totalCount!.toJson(),
      if (paidCount != null) 'paidCount': paidCount!.toJson(),
      if (unpaidCount != null) 'unpaidCount': unpaidCount!.toJson(),
      if (refundCount != null) 'refundCount': refundCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class PaymentLogDailyStatViewSumFields {
  const PaymentLogDailyStatViewSumFields({
    this.id,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.paidActualAmount,
    this.totalCount,
    this.paidCount,
    this.unpaidCount,
    this.refundCount,
  });

  final String? id;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;
  final String? paidActualAmount;
  final String? totalCount;
  final String? paidCount;
  final String? unpaidCount;
  final String? refundCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
  };

  factory PaymentLogDailyStatViewSumFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogDailyStatViewSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogDailyStatViewSumFields.id'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogDailyStatViewSumFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogDailyStatViewSumFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogDailyStatViewSumFields.actualAmount'),
      paidActualAmount: json['paidActualAmount'] == null ? null : tkwfDecodeDecimal(json['paidActualAmount'], 'PaymentLogDailyStatViewSumFields.paidActualAmount'),
      totalCount: json['totalCount'] == null ? null : tkwfDecodeDecimal(json['totalCount'], 'PaymentLogDailyStatViewSumFields.totalCount'),
      paidCount: json['paidCount'] == null ? null : tkwfDecodeDecimal(json['paidCount'], 'PaymentLogDailyStatViewSumFields.paidCount'),
      unpaidCount: json['unpaidCount'] == null ? null : tkwfDecodeDecimal(json['unpaidCount'], 'PaymentLogDailyStatViewSumFields.unpaidCount'),
      refundCount: json['refundCount'] == null ? null : tkwfDecodeDecimal(json['refundCount'], 'PaymentLogDailyStatViewSumFields.refundCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
      if (paidActualAmount != null) 'paidActualAmount': paidActualAmount,
      if (totalCount != null) 'totalCount': totalCount,
      if (paidCount != null) 'paidCount': paidCount,
      if (unpaidCount != null) 'unpaidCount': unpaidCount,
      if (refundCount != null) 'refundCount': refundCount,
    };
  }
}

class PaymentLogDto {
  const PaymentLogDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.uId,
    required this.storeUid,
    required this.storeName,
    required this.portfolioGroupId,
    required this.portfolioItemId,
    required this.projectName,
    required this.groupName,
    required this.quantity,
    required this.comboName,
    required this.orderFromChannel,
    required this.orderTime,
    required this.orderPerson,
    required this.recommender,
    required this.orderStatus,
    this.orderRemark,
    required this.totalAmount,
    required this.discountAmount,
    required this.actualAmount,
    this.discountRemark,
    required this.tradeType,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.paymentTime,
    this.channelTradeNo,
    required this.checkoutTime,
    this.cashierRemark,
    required this.billNumber,
    this.unmappedColumns,
    required this.billCodes,
    required this.batchId,
    required this.createTime,
    required this.bizDateOnCheckout,
    this.paymentMethodsLogJson,
  });

  final bool isFromPersistentSource;
  final int id;
  final String uId;
  final String storeUid;
  final String storeName;
  final int portfolioGroupId;
  final int portfolioItemId;
  final String projectName;
  final String groupName;
  final int quantity;
  final String comboName;
  final OrderChannelEnum orderFromChannel;
  final DateTime orderTime;
  final String orderPerson;
  final String recommender;
  final OrderStatusTypeEnum orderStatus;
  final String? orderRemark;
  final String totalAmount;
  final String discountAmount;
  final String actualAmount;
  final String? discountRemark;
  final TradeTypeEnum tradeType;
  final String paymentMethod;
  final PaymentStatusTypeEnum paymentStatus;
  final DateTime paymentTime;
  final String? channelTradeNo;
  final DateTime checkoutTime;
  final String? cashierRemark;
  final String billNumber;
  final String? unmappedColumns;
  final String billCodes;
  final String batchId;
  final DateTime createTime;
  final String bizDateOnCheckout;
  final String? paymentMethodsLogJson;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'uId': 'uId',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'quantity': 'quantity',
    'comboName': 'comboName',
    'orderFromChannel': 'orderFromChannel',
    'orderTime': 'orderTime',
    'orderPerson': 'orderPerson',
    'recommender': 'recommender',
    'orderStatus': 'orderStatus',
    'orderRemark': 'orderRemark',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'discountRemark': 'discountRemark',
    'tradeType': 'tradeType',
    'paymentMethod': 'paymentMethod',
    'paymentStatus': 'paymentStatus',
    'paymentTime': 'paymentTime',
    'channelTradeNo': 'channelTradeNo',
    'checkoutTime': 'checkoutTime',
    'cashierRemark': 'cashierRemark',
    'billNumber': 'billNumber',
    'unmappedColumns': 'unmappedColumns',
    'billCodes': 'billCodes',
    'batchId': 'batchId',
    'createTime': 'createTime',
    'bizDateOnCheckout': 'bizDateOnCheckout',
    'paymentMethodsLogJson': 'paymentMethodsLogJson',
  };

  factory PaymentLogDto.fromJson(Map<String, dynamic> json) {
    return PaymentLogDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PaymentLogDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'PaymentLogDto.id'),
      uId: tkwfDecodeString(json['uId'], 'PaymentLogDto.uId'),
      storeUid: tkwfDecodeString(json['storeUid'], 'PaymentLogDto.storeUid'),
      storeName: tkwfDecodeString(json['storeName'], 'PaymentLogDto.storeName'),
      portfolioGroupId: tkwfDecodeInt(json['portfolioGroupId'], 'PaymentLogDto.portfolioGroupId'),
      portfolioItemId: tkwfDecodeInt(json['portfolioItemId'], 'PaymentLogDto.portfolioItemId'),
      projectName: tkwfDecodeString(json['projectName'], 'PaymentLogDto.projectName'),
      groupName: tkwfDecodeString(json['groupName'], 'PaymentLogDto.groupName'),
      quantity: tkwfDecodeInt(json['quantity'], 'PaymentLogDto.quantity'),
      comboName: tkwfDecodeString(json['comboName'], 'PaymentLogDto.comboName'),
      orderFromChannel: OrderChannelEnum.fromWire(tkwfDecodeString(json['orderFromChannel'], 'PaymentLogDto.orderFromChannel')),
      orderTime: tkwfDecodeDateTime(json['orderTime'], 'PaymentLogDto.orderTime'),
      orderPerson: tkwfDecodeString(json['orderPerson'], 'PaymentLogDto.orderPerson'),
      recommender: tkwfDecodeString(json['recommender'], 'PaymentLogDto.recommender'),
      orderStatus: OrderStatusTypeEnum.fromWire(tkwfDecodeString(json['orderStatus'], 'PaymentLogDto.orderStatus')),
      orderRemark: json['orderRemark'] == null ? null : tkwfDecodeString(json['orderRemark'], 'PaymentLogDto.orderRemark'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogDto.totalAmount'),
      discountAmount: tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogDto.discountAmount'),
      actualAmount: tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogDto.actualAmount'),
      discountRemark: json['discountRemark'] == null ? null : tkwfDecodeString(json['discountRemark'], 'PaymentLogDto.discountRemark'),
      tradeType: TradeTypeEnum.fromWire(tkwfDecodeString(json['tradeType'], 'PaymentLogDto.tradeType')),
      paymentMethod: tkwfDecodeString(json['paymentMethod'], 'PaymentLogDto.paymentMethod'),
      paymentStatus: PaymentStatusTypeEnum.fromWire(tkwfDecodeString(json['paymentStatus'], 'PaymentLogDto.paymentStatus')),
      paymentTime: tkwfDecodeDateTime(json['paymentTime'], 'PaymentLogDto.paymentTime'),
      channelTradeNo: json['channelTradeNo'] == null ? null : tkwfDecodeString(json['channelTradeNo'], 'PaymentLogDto.channelTradeNo'),
      checkoutTime: tkwfDecodeDateTime(json['checkoutTime'], 'PaymentLogDto.checkoutTime'),
      cashierRemark: json['cashierRemark'] == null ? null : tkwfDecodeString(json['cashierRemark'], 'PaymentLogDto.cashierRemark'),
      billNumber: tkwfDecodeString(json['billNumber'], 'PaymentLogDto.billNumber'),
      unmappedColumns: json['unmappedColumns'] == null ? null : tkwfDecodeString(json['unmappedColumns'], 'PaymentLogDto.unmappedColumns'),
      billCodes: tkwfDecodeString(json['billCodes'], 'PaymentLogDto.billCodes'),
      batchId: tkwfDecodeString(json['batchId'], 'PaymentLogDto.batchId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'PaymentLogDto.createTime'),
      bizDateOnCheckout: tkwfDecodeString(json['bizDateOnCheckout'], 'PaymentLogDto.bizDateOnCheckout'),
      paymentMethodsLogJson: json['paymentMethodsLogJson'] == null ? null : tkwfDecodeString(json['paymentMethodsLogJson'], 'PaymentLogDto.paymentMethodsLogJson'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'uId': uId,
      'storeUid': storeUid,
      'storeName': storeName,
      'portfolioGroupId': portfolioGroupId,
      'portfolioItemId': portfolioItemId,
      'projectName': projectName,
      'groupName': groupName,
      'quantity': quantity,
      'comboName': comboName,
      'orderFromChannel': orderFromChannel.toJson(),
      'orderTime': tkwfEncodeDateTime(orderTime),
      'orderPerson': orderPerson,
      'recommender': recommender,
      'orderStatus': orderStatus.toJson(),
      if (orderRemark != null) 'orderRemark': orderRemark,
      'totalAmount': totalAmount,
      'discountAmount': discountAmount,
      'actualAmount': actualAmount,
      if (discountRemark != null) 'discountRemark': discountRemark,
      'tradeType': tradeType.toJson(),
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus.toJson(),
      'paymentTime': tkwfEncodeDateTime(paymentTime),
      if (channelTradeNo != null) 'channelTradeNo': channelTradeNo,
      'checkoutTime': tkwfEncodeDateTime(checkoutTime),
      if (cashierRemark != null) 'cashierRemark': cashierRemark,
      'billNumber': billNumber,
      if (unmappedColumns != null) 'unmappedColumns': unmappedColumns,
      'billCodes': billCodes,
      'batchId': batchId,
      'createTime': tkwfEncodeDateTime(createTime),
      'bizDateOnCheckout': bizDateOnCheckout,
      if (paymentMethodsLogJson != null) 'paymentMethodsLogJson': paymentMethodsLogJson,
    };
  }
}

class PaymentLogEdge {
  const PaymentLogEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final PaymentLog? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory PaymentLogEdge.fromJson(Map<String, dynamic> json) {
    return PaymentLogEdge(
      cursor: tkwfDecodeString(json['cursor'], 'PaymentLogEdge.cursor'),
      node: json['node'] == null ? null : PaymentLog.fromJson(tkwfDecodeMap(json['node'], 'PaymentLogEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class PaymentLogFilterInput {
  const PaymentLogFilterInput({
    this.and,
    this.or,
    this.id,
    this.uId,
    this.storeUid,
    this.storeName,
    this.portfolioGroupId,
    this.portfolioItemId,
    this.projectName,
    this.groupName,
    this.quantity,
    this.comboName,
    this.orderFromChannel,
    this.orderTime,
    this.orderPerson,
    this.recommender,
    this.orderStatus,
    this.orderRemark,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.discountRemark,
    this.tradeType,
    this.paymentMethod,
    this.paymentStatus,
    this.paymentTime,
    this.channelTradeNo,
    this.checkoutTime,
    this.cashierRemark,
    this.billNumber,
    this.unmappedColumns,
    this.billCodes,
    this.batchId,
    this.createTime,
    this.bizDateOnCheckout,
    this.paymentMethodsLogJson,
    this.isFromPersistentSource,
  });

  final List<PaymentLogFilterInput>? and;
  final List<PaymentLogFilterInput>? or;
  final LongOperationFilterInput? id;
  final StringOperationFilterInput? uId;
  final StringOperationFilterInput? storeUid;
  final StringOperationFilterInput? storeName;
  final LongOperationFilterInput? portfolioGroupId;
  final LongOperationFilterInput? portfolioItemId;
  final StringOperationFilterInput? projectName;
  final StringOperationFilterInput? groupName;
  final IntOperationFilterInput? quantity;
  final StringOperationFilterInput? comboName;
  final OrderChannelEnumOperationFilterInput? orderFromChannel;
  final DateTimeOperationFilterInput? orderTime;
  final StringOperationFilterInput? orderPerson;
  final StringOperationFilterInput? recommender;
  final OrderStatusTypeEnumOperationFilterInput? orderStatus;
  final StringOperationFilterInput? orderRemark;
  final DecimalOperationFilterInput? totalAmount;
  final DecimalOperationFilterInput? discountAmount;
  final DecimalOperationFilterInput? actualAmount;
  final StringOperationFilterInput? discountRemark;
  final TradeTypeEnumOperationFilterInput? tradeType;
  final StringOperationFilterInput? paymentMethod;
  final PaymentStatusTypeEnumOperationFilterInput? paymentStatus;
  final DateTimeOperationFilterInput? paymentTime;
  final StringOperationFilterInput? channelTradeNo;
  final DateTimeOperationFilterInput? checkoutTime;
  final StringOperationFilterInput? cashierRemark;
  final StringOperationFilterInput? billNumber;
  final StringOperationFilterInput? unmappedColumns;
  final StringOperationFilterInput? billCodes;
  final StringOperationFilterInput? batchId;
  final DateTimeOperationFilterInput? createTime;
  final LocalDateOperationFilterInput? bizDateOnCheckout;
  final StringOperationFilterInput? paymentMethodsLogJson;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'uId': 'uId',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'quantity': 'quantity',
    'comboName': 'comboName',
    'orderFromChannel': 'orderFromChannel',
    'orderTime': 'orderTime',
    'orderPerson': 'orderPerson',
    'recommender': 'recommender',
    'orderStatus': 'orderStatus',
    'orderRemark': 'orderRemark',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'discountRemark': 'discountRemark',
    'tradeType': 'tradeType',
    'paymentMethod': 'paymentMethod',
    'paymentStatus': 'paymentStatus',
    'paymentTime': 'paymentTime',
    'channelTradeNo': 'channelTradeNo',
    'checkoutTime': 'checkoutTime',
    'cashierRemark': 'cashierRemark',
    'billNumber': 'billNumber',
    'unmappedColumns': 'unmappedColumns',
    'billCodes': 'billCodes',
    'batchId': 'batchId',
    'createTime': 'createTime',
    'bizDateOnCheckout': 'bizDateOnCheckout',
    'paymentMethodsLogJson': 'paymentMethodsLogJson',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogFilterInput.fromJson(Map<String, dynamic> json) {
    return PaymentLogFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<PaymentLogFilterInput>(json['and'], 'PaymentLogFilterInput.and', (item, itemPath) => PaymentLogFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<PaymentLogFilterInput>(json['or'], 'PaymentLogFilterInput.or', (item, itemPath) => PaymentLogFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'PaymentLogFilterInput.id')),
      uId: json['uId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['uId'], 'PaymentLogFilterInput.uId')),
      storeUid: json['storeUid'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['storeUid'], 'PaymentLogFilterInput.storeUid')),
      storeName: json['storeName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['storeName'], 'PaymentLogFilterInput.storeName')),
      portfolioGroupId: json['portfolioGroupId'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['portfolioGroupId'], 'PaymentLogFilterInput.portfolioGroupId')),
      portfolioItemId: json['portfolioItemId'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['portfolioItemId'], 'PaymentLogFilterInput.portfolioItemId')),
      projectName: json['projectName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['projectName'], 'PaymentLogFilterInput.projectName')),
      groupName: json['groupName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['groupName'], 'PaymentLogFilterInput.groupName')),
      quantity: json['quantity'] == null ? null : IntOperationFilterInput.fromJson(tkwfDecodeMap(json['quantity'], 'PaymentLogFilterInput.quantity')),
      comboName: json['comboName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['comboName'], 'PaymentLogFilterInput.comboName')),
      orderFromChannel: json['orderFromChannel'] == null ? null : OrderChannelEnumOperationFilterInput.fromJson(tkwfDecodeMap(json['orderFromChannel'], 'PaymentLogFilterInput.orderFromChannel')),
      orderTime: json['orderTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['orderTime'], 'PaymentLogFilterInput.orderTime')),
      orderPerson: json['orderPerson'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['orderPerson'], 'PaymentLogFilterInput.orderPerson')),
      recommender: json['recommender'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['recommender'], 'PaymentLogFilterInput.recommender')),
      orderStatus: json['orderStatus'] == null ? null : OrderStatusTypeEnumOperationFilterInput.fromJson(tkwfDecodeMap(json['orderStatus'], 'PaymentLogFilterInput.orderStatus')),
      orderRemark: json['orderRemark'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['orderRemark'], 'PaymentLogFilterInput.orderRemark')),
      totalAmount: json['totalAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['totalAmount'], 'PaymentLogFilterInput.totalAmount')),
      discountAmount: json['discountAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['discountAmount'], 'PaymentLogFilterInput.discountAmount')),
      actualAmount: json['actualAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['actualAmount'], 'PaymentLogFilterInput.actualAmount')),
      discountRemark: json['discountRemark'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['discountRemark'], 'PaymentLogFilterInput.discountRemark')),
      tradeType: json['tradeType'] == null ? null : TradeTypeEnumOperationFilterInput.fromJson(tkwfDecodeMap(json['tradeType'], 'PaymentLogFilterInput.tradeType')),
      paymentMethod: json['paymentMethod'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['paymentMethod'], 'PaymentLogFilterInput.paymentMethod')),
      paymentStatus: json['paymentStatus'] == null ? null : PaymentStatusTypeEnumOperationFilterInput.fromJson(tkwfDecodeMap(json['paymentStatus'], 'PaymentLogFilterInput.paymentStatus')),
      paymentTime: json['paymentTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['paymentTime'], 'PaymentLogFilterInput.paymentTime')),
      channelTradeNo: json['channelTradeNo'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['channelTradeNo'], 'PaymentLogFilterInput.channelTradeNo')),
      checkoutTime: json['checkoutTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['checkoutTime'], 'PaymentLogFilterInput.checkoutTime')),
      cashierRemark: json['cashierRemark'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['cashierRemark'], 'PaymentLogFilterInput.cashierRemark')),
      billNumber: json['billNumber'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['billNumber'], 'PaymentLogFilterInput.billNumber')),
      unmappedColumns: json['unmappedColumns'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['unmappedColumns'], 'PaymentLogFilterInput.unmappedColumns')),
      billCodes: json['billCodes'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['billCodes'], 'PaymentLogFilterInput.billCodes')),
      batchId: json['batchId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['batchId'], 'PaymentLogFilterInput.batchId')),
      createTime: json['createTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['createTime'], 'PaymentLogFilterInput.createTime')),
      bizDateOnCheckout: json['bizDateOnCheckout'] == null ? null : LocalDateOperationFilterInput.fromJson(tkwfDecodeMap(json['bizDateOnCheckout'], 'PaymentLogFilterInput.bizDateOnCheckout')),
      paymentMethodsLogJson: json['paymentMethodsLogJson'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['paymentMethodsLogJson'], 'PaymentLogFilterInput.paymentMethodsLogJson')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'PaymentLogFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (uId != null) 'uId': uId!.toJson(),
      if (storeUid != null) 'storeUid': storeUid!.toJson(),
      if (storeName != null) 'storeName': storeName!.toJson(),
      if (portfolioGroupId != null) 'portfolioGroupId': portfolioGroupId!.toJson(),
      if (portfolioItemId != null) 'portfolioItemId': portfolioItemId!.toJson(),
      if (projectName != null) 'projectName': projectName!.toJson(),
      if (groupName != null) 'groupName': groupName!.toJson(),
      if (quantity != null) 'quantity': quantity!.toJson(),
      if (comboName != null) 'comboName': comboName!.toJson(),
      if (orderFromChannel != null) 'orderFromChannel': orderFromChannel!.toJson(),
      if (orderTime != null) 'orderTime': orderTime!.toJson(),
      if (orderPerson != null) 'orderPerson': orderPerson!.toJson(),
      if (recommender != null) 'recommender': recommender!.toJson(),
      if (orderStatus != null) 'orderStatus': orderStatus!.toJson(),
      if (orderRemark != null) 'orderRemark': orderRemark!.toJson(),
      if (totalAmount != null) 'totalAmount': totalAmount!.toJson(),
      if (discountAmount != null) 'discountAmount': discountAmount!.toJson(),
      if (actualAmount != null) 'actualAmount': actualAmount!.toJson(),
      if (discountRemark != null) 'discountRemark': discountRemark!.toJson(),
      if (tradeType != null) 'tradeType': tradeType!.toJson(),
      if (paymentMethod != null) 'paymentMethod': paymentMethod!.toJson(),
      if (paymentStatus != null) 'paymentStatus': paymentStatus!.toJson(),
      if (paymentTime != null) 'paymentTime': paymentTime!.toJson(),
      if (channelTradeNo != null) 'channelTradeNo': channelTradeNo!.toJson(),
      if (checkoutTime != null) 'checkoutTime': checkoutTime!.toJson(),
      if (cashierRemark != null) 'cashierRemark': cashierRemark!.toJson(),
      if (billNumber != null) 'billNumber': billNumber!.toJson(),
      if (unmappedColumns != null) 'unmappedColumns': unmappedColumns!.toJson(),
      if (billCodes != null) 'billCodes': billCodes!.toJson(),
      if (batchId != null) 'batchId': batchId!.toJson(),
      if (createTime != null) 'createTime': createTime!.toJson(),
      if (bizDateOnCheckout != null) 'bizDateOnCheckout': bizDateOnCheckout!.toJson(),
      if (paymentMethodsLogJson != null) 'paymentMethodsLogJson': paymentMethodsLogJson!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class PaymentLogFinance {
  const PaymentLogFinance({
    required this.id,
    required this.totalSalesAmount,
    required this.totalOrderCount,
    required this.isFromPersistentSource,
  });

  final int id;
  final String totalSalesAmount;
  final int totalOrderCount;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalSalesAmount': 'totalSalesAmount',
    'totalOrderCount': 'totalOrderCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogFinance.fromJson(Map<String, dynamic> json) {
    return PaymentLogFinance(
      id: tkwfDecodeInt(json['id'], 'PaymentLogFinance.id'),
      totalSalesAmount: tkwfDecodeDecimal(json['totalSalesAmount'], 'PaymentLogFinance.totalSalesAmount'),
      totalOrderCount: tkwfDecodeInt(json['totalOrderCount'], 'PaymentLogFinance.totalOrderCount'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PaymentLogFinance.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'totalSalesAmount': totalSalesAmount,
      'totalOrderCount': totalOrderCount,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class PaymentLogFinanceAggregate {
  const PaymentLogFinanceAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final PaymentLogFinanceSumFields? sum;
  final PaymentLogFinanceAvgFields? avg;
  final PaymentLogFinanceMinFields? min;
  final PaymentLogFinanceMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory PaymentLogFinanceAggregate.fromJson(Map<String, dynamic> json) {
    return PaymentLogFinanceAggregate(
      count: tkwfDecodeInt(json['count'], 'PaymentLogFinanceAggregate.count'),
      sum: json['sum'] == null ? null : PaymentLogFinanceSumFields.fromJson(tkwfDecodeMap(json['sum'], 'PaymentLogFinanceAggregate.sum')),
      avg: json['avg'] == null ? null : PaymentLogFinanceAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'PaymentLogFinanceAggregate.avg')),
      min: json['min'] == null ? null : PaymentLogFinanceMinFields.fromJson(tkwfDecodeMap(json['min'], 'PaymentLogFinanceAggregate.min')),
      max: json['max'] == null ? null : PaymentLogFinanceMaxFields.fromJson(tkwfDecodeMap(json['max'], 'PaymentLogFinanceAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class PaymentLogFinanceAvgFields {
  const PaymentLogFinanceAvgFields({
    this.id,
    this.totalSalesAmount,
    this.totalOrderCount,
  });

  final String? id;
  final String? totalSalesAmount;
  final String? totalOrderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalSalesAmount': 'totalSalesAmount',
    'totalOrderCount': 'totalOrderCount',
  };

  factory PaymentLogFinanceAvgFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogFinanceAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogFinanceAvgFields.id'),
      totalSalesAmount: json['totalSalesAmount'] == null ? null : tkwfDecodeDecimal(json['totalSalesAmount'], 'PaymentLogFinanceAvgFields.totalSalesAmount'),
      totalOrderCount: json['totalOrderCount'] == null ? null : tkwfDecodeDecimal(json['totalOrderCount'], 'PaymentLogFinanceAvgFields.totalOrderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalSalesAmount != null) 'totalSalesAmount': totalSalesAmount,
      if (totalOrderCount != null) 'totalOrderCount': totalOrderCount,
    };
  }
}

class PaymentLogFinanceConnection {
  const PaymentLogFinanceConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<PaymentLogFinanceEdge>? edges;
  final List<PaymentLogFinance?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory PaymentLogFinanceConnection.fromJson(Map<String, dynamic> json) {
    return PaymentLogFinanceConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'PaymentLogFinanceConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<PaymentLogFinanceEdge>(json['edges'], 'PaymentLogFinanceConnection.edges', (item, itemPath) => PaymentLogFinanceEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<PaymentLogFinance?>(json['nodes'], 'PaymentLogFinanceConnection.nodes', (item, itemPath) => item == null ? null : PaymentLogFinance.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'PaymentLogFinanceConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class PaymentLogFinanceDto {
  const PaymentLogFinanceDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.totalSalesAmount,
    required this.totalOrderCount,
  });

  final bool isFromPersistentSource;
  final int id;
  final String totalSalesAmount;
  final int totalOrderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'totalSalesAmount': 'totalSalesAmount',
    'totalOrderCount': 'totalOrderCount',
  };

  factory PaymentLogFinanceDto.fromJson(Map<String, dynamic> json) {
    return PaymentLogFinanceDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PaymentLogFinanceDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'PaymentLogFinanceDto.id'),
      totalSalesAmount: tkwfDecodeDecimal(json['totalSalesAmount'], 'PaymentLogFinanceDto.totalSalesAmount'),
      totalOrderCount: tkwfDecodeInt(json['totalOrderCount'], 'PaymentLogFinanceDto.totalOrderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'totalSalesAmount': totalSalesAmount,
      'totalOrderCount': totalOrderCount,
    };
  }
}

class PaymentLogFinanceEdge {
  const PaymentLogFinanceEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final PaymentLogFinance? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory PaymentLogFinanceEdge.fromJson(Map<String, dynamic> json) {
    return PaymentLogFinanceEdge(
      cursor: tkwfDecodeString(json['cursor'], 'PaymentLogFinanceEdge.cursor'),
      node: json['node'] == null ? null : PaymentLogFinance.fromJson(tkwfDecodeMap(json['node'], 'PaymentLogFinanceEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class PaymentLogFinanceFilterInput {
  const PaymentLogFinanceFilterInput({
    this.and,
    this.or,
    this.id,
    this.totalSalesAmount,
    this.totalOrderCount,
    this.isFromPersistentSource,
  });

  final List<PaymentLogFinanceFilterInput>? and;
  final List<PaymentLogFinanceFilterInput>? or;
  final LongOperationFilterInput? id;
  final DecimalOperationFilterInput? totalSalesAmount;
  final LongOperationFilterInput? totalOrderCount;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'totalSalesAmount': 'totalSalesAmount',
    'totalOrderCount': 'totalOrderCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogFinanceFilterInput.fromJson(Map<String, dynamic> json) {
    return PaymentLogFinanceFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<PaymentLogFinanceFilterInput>(json['and'], 'PaymentLogFinanceFilterInput.and', (item, itemPath) => PaymentLogFinanceFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<PaymentLogFinanceFilterInput>(json['or'], 'PaymentLogFinanceFilterInput.or', (item, itemPath) => PaymentLogFinanceFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'PaymentLogFinanceFilterInput.id')),
      totalSalesAmount: json['totalSalesAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['totalSalesAmount'], 'PaymentLogFinanceFilterInput.totalSalesAmount')),
      totalOrderCount: json['totalOrderCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['totalOrderCount'], 'PaymentLogFinanceFilterInput.totalOrderCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'PaymentLogFinanceFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (totalSalesAmount != null) 'totalSalesAmount': totalSalesAmount!.toJson(),
      if (totalOrderCount != null) 'totalOrderCount': totalOrderCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class PaymentLogFinanceMaxFields {
  const PaymentLogFinanceMaxFields({
    this.id,
    this.totalSalesAmount,
    this.totalOrderCount,
  });

  final String? id;
  final String? totalSalesAmount;
  final String? totalOrderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalSalesAmount': 'totalSalesAmount',
    'totalOrderCount': 'totalOrderCount',
  };

  factory PaymentLogFinanceMaxFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogFinanceMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogFinanceMaxFields.id'),
      totalSalesAmount: json['totalSalesAmount'] == null ? null : tkwfDecodeDecimal(json['totalSalesAmount'], 'PaymentLogFinanceMaxFields.totalSalesAmount'),
      totalOrderCount: json['totalOrderCount'] == null ? null : tkwfDecodeDecimal(json['totalOrderCount'], 'PaymentLogFinanceMaxFields.totalOrderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalSalesAmount != null) 'totalSalesAmount': totalSalesAmount,
      if (totalOrderCount != null) 'totalOrderCount': totalOrderCount,
    };
  }
}

class PaymentLogFinanceMinFields {
  const PaymentLogFinanceMinFields({
    this.id,
    this.totalSalesAmount,
    this.totalOrderCount,
  });

  final String? id;
  final String? totalSalesAmount;
  final String? totalOrderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalSalesAmount': 'totalSalesAmount',
    'totalOrderCount': 'totalOrderCount',
  };

  factory PaymentLogFinanceMinFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogFinanceMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogFinanceMinFields.id'),
      totalSalesAmount: json['totalSalesAmount'] == null ? null : tkwfDecodeDecimal(json['totalSalesAmount'], 'PaymentLogFinanceMinFields.totalSalesAmount'),
      totalOrderCount: json['totalOrderCount'] == null ? null : tkwfDecodeDecimal(json['totalOrderCount'], 'PaymentLogFinanceMinFields.totalOrderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalSalesAmount != null) 'totalSalesAmount': totalSalesAmount,
      if (totalOrderCount != null) 'totalOrderCount': totalOrderCount,
    };
  }
}

class PaymentLogFinanceSortInput {
  const PaymentLogFinanceSortInput({
    this.id,
    this.totalSalesAmount,
    this.totalOrderCount,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? totalSalesAmount;
  final SortEnumType? totalOrderCount;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalSalesAmount': 'totalSalesAmount',
    'totalOrderCount': 'totalOrderCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogFinanceSortInput.fromJson(Map<String, dynamic> json) {
    return PaymentLogFinanceSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'PaymentLogFinanceSortInput.id')),
      totalSalesAmount: json['totalSalesAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['totalSalesAmount'], 'PaymentLogFinanceSortInput.totalSalesAmount')),
      totalOrderCount: json['totalOrderCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['totalOrderCount'], 'PaymentLogFinanceSortInput.totalOrderCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'PaymentLogFinanceSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (totalSalesAmount != null) 'totalSalesAmount': totalSalesAmount!.toJson(),
      if (totalOrderCount != null) 'totalOrderCount': totalOrderCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class PaymentLogFinanceSumFields {
  const PaymentLogFinanceSumFields({
    this.id,
    this.totalSalesAmount,
    this.totalOrderCount,
  });

  final String? id;
  final String? totalSalesAmount;
  final String? totalOrderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalSalesAmount': 'totalSalesAmount',
    'totalOrderCount': 'totalOrderCount',
  };

  factory PaymentLogFinanceSumFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogFinanceSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogFinanceSumFields.id'),
      totalSalesAmount: json['totalSalesAmount'] == null ? null : tkwfDecodeDecimal(json['totalSalesAmount'], 'PaymentLogFinanceSumFields.totalSalesAmount'),
      totalOrderCount: json['totalOrderCount'] == null ? null : tkwfDecodeDecimal(json['totalOrderCount'], 'PaymentLogFinanceSumFields.totalOrderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalSalesAmount != null) 'totalSalesAmount': totalSalesAmount,
      if (totalOrderCount != null) 'totalOrderCount': totalOrderCount,
    };
  }
}

class PaymentLogInput {
  const PaymentLogInput({
    required this.id,
    required this.uId,
    required this.storeUid,
    required this.storeName,
    required this.portfolioGroupId,
    required this.portfolioItemId,
    required this.projectName,
    required this.groupName,
    required this.quantity,
    required this.comboName,
    required this.orderFromChannel,
    required this.orderTime,
    required this.orderPerson,
    required this.recommender,
    required this.orderStatus,
    this.orderRemark,
    required this.totalAmount,
    required this.discountAmount,
    required this.actualAmount,
    this.discountRemark,
    required this.tradeType,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.paymentTime,
    this.channelTradeNo,
    required this.checkoutTime,
    this.cashierRemark,
    required this.billNumber,
    this.unmappedColumns,
    required this.billCodes,
    required this.batchId,
    required this.createTime,
    required this.bizDateOnCheckout,
    this.paymentMethodsLog,
    this.paymentMethodsLogJson,
    this.portfolioGroup,
    this.portfolioItem,
    this.importBatch,
    this.storeInfo,
    required this.isFromPersistentSource,
  });

  final int id;
  final String uId;
  final String storeUid;
  final String storeName;
  final int portfolioGroupId;
  final int portfolioItemId;
  final String projectName;
  final String groupName;
  final int quantity;
  final String comboName;
  final OrderChannelEnum orderFromChannel;
  final DateTime orderTime;
  final String orderPerson;
  final String recommender;
  final OrderStatusTypeEnum orderStatus;
  final String? orderRemark;
  final String totalAmount;
  final String discountAmount;
  final String actualAmount;
  final String? discountRemark;
  final TradeTypeEnum tradeType;
  final String paymentMethod;
  final PaymentStatusTypeEnum paymentStatus;
  final DateTime paymentTime;
  final String? channelTradeNo;
  final DateTime checkoutTime;
  final String? cashierRemark;
  final String billNumber;
  final String? unmappedColumns;
  final String billCodes;
  final String batchId;
  final DateTime createTime;
  final String bizDateOnCheckout;
  final PaymentMethodsLogInput? paymentMethodsLog;
  final String? paymentMethodsLogJson;
  final PortfolioGroupInfoInput? portfolioGroup;
  final PortfolioItemInfoInput? portfolioItem;
  final ImportBatchInput? importBatch;
  final StoreInfoInput? storeInfo;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'quantity': 'quantity',
    'comboName': 'comboName',
    'orderFromChannel': 'orderFromChannel',
    'orderTime': 'orderTime',
    'orderPerson': 'orderPerson',
    'recommender': 'recommender',
    'orderStatus': 'orderStatus',
    'orderRemark': 'orderRemark',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'discountRemark': 'discountRemark',
    'tradeType': 'tradeType',
    'paymentMethod': 'paymentMethod',
    'paymentStatus': 'paymentStatus',
    'paymentTime': 'paymentTime',
    'channelTradeNo': 'channelTradeNo',
    'checkoutTime': 'checkoutTime',
    'cashierRemark': 'cashierRemark',
    'billNumber': 'billNumber',
    'unmappedColumns': 'unmappedColumns',
    'billCodes': 'billCodes',
    'batchId': 'batchId',
    'createTime': 'createTime',
    'bizDateOnCheckout': 'bizDateOnCheckout',
    'paymentMethodsLog': 'paymentMethodsLog',
    'paymentMethodsLogJson': 'paymentMethodsLogJson',
    'portfolioGroup': 'portfolioGroup',
    'portfolioItem': 'portfolioItem',
    'importBatch': 'importBatch',
    'storeInfo': 'storeInfo',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogInput.fromJson(Map<String, dynamic> json) {
    return PaymentLogInput(
      id: tkwfDecodeInt(json['id'], 'PaymentLogInput.id'),
      uId: tkwfDecodeString(json['uId'], 'PaymentLogInput.uId'),
      storeUid: tkwfDecodeString(json['storeUid'], 'PaymentLogInput.storeUid'),
      storeName: tkwfDecodeString(json['storeName'], 'PaymentLogInput.storeName'),
      portfolioGroupId: tkwfDecodeInt(json['portfolioGroupId'], 'PaymentLogInput.portfolioGroupId'),
      portfolioItemId: tkwfDecodeInt(json['portfolioItemId'], 'PaymentLogInput.portfolioItemId'),
      projectName: tkwfDecodeString(json['projectName'], 'PaymentLogInput.projectName'),
      groupName: tkwfDecodeString(json['groupName'], 'PaymentLogInput.groupName'),
      quantity: tkwfDecodeInt(json['quantity'], 'PaymentLogInput.quantity'),
      comboName: tkwfDecodeString(json['comboName'], 'PaymentLogInput.comboName'),
      orderFromChannel: OrderChannelEnum.fromWire(tkwfDecodeString(json['orderFromChannel'], 'PaymentLogInput.orderFromChannel')),
      orderTime: tkwfDecodeDateTime(json['orderTime'], 'PaymentLogInput.orderTime'),
      orderPerson: tkwfDecodeString(json['orderPerson'], 'PaymentLogInput.orderPerson'),
      recommender: tkwfDecodeString(json['recommender'], 'PaymentLogInput.recommender'),
      orderStatus: OrderStatusTypeEnum.fromWire(tkwfDecodeString(json['orderStatus'], 'PaymentLogInput.orderStatus')),
      orderRemark: json['orderRemark'] == null ? null : tkwfDecodeString(json['orderRemark'], 'PaymentLogInput.orderRemark'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogInput.totalAmount'),
      discountAmount: tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogInput.discountAmount'),
      actualAmount: tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogInput.actualAmount'),
      discountRemark: json['discountRemark'] == null ? null : tkwfDecodeString(json['discountRemark'], 'PaymentLogInput.discountRemark'),
      tradeType: TradeTypeEnum.fromWire(tkwfDecodeString(json['tradeType'], 'PaymentLogInput.tradeType')),
      paymentMethod: tkwfDecodeString(json['paymentMethod'], 'PaymentLogInput.paymentMethod'),
      paymentStatus: PaymentStatusTypeEnum.fromWire(tkwfDecodeString(json['paymentStatus'], 'PaymentLogInput.paymentStatus')),
      paymentTime: tkwfDecodeDateTime(json['paymentTime'], 'PaymentLogInput.paymentTime'),
      channelTradeNo: json['channelTradeNo'] == null ? null : tkwfDecodeString(json['channelTradeNo'], 'PaymentLogInput.channelTradeNo'),
      checkoutTime: tkwfDecodeDateTime(json['checkoutTime'], 'PaymentLogInput.checkoutTime'),
      cashierRemark: json['cashierRemark'] == null ? null : tkwfDecodeString(json['cashierRemark'], 'PaymentLogInput.cashierRemark'),
      billNumber: tkwfDecodeString(json['billNumber'], 'PaymentLogInput.billNumber'),
      unmappedColumns: json['unmappedColumns'] == null ? null : tkwfDecodeString(json['unmappedColumns'], 'PaymentLogInput.unmappedColumns'),
      billCodes: tkwfDecodeString(json['billCodes'], 'PaymentLogInput.billCodes'),
      batchId: tkwfDecodeString(json['batchId'], 'PaymentLogInput.batchId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'PaymentLogInput.createTime'),
      bizDateOnCheckout: tkwfDecodeString(json['bizDateOnCheckout'], 'PaymentLogInput.bizDateOnCheckout'),
      paymentMethodsLog: json['paymentMethodsLog'] == null ? null : PaymentMethodsLogInput.fromJson(tkwfDecodeMap(json['paymentMethodsLog'], 'PaymentLogInput.paymentMethodsLog')),
      paymentMethodsLogJson: json['paymentMethodsLogJson'] == null ? null : tkwfDecodeString(json['paymentMethodsLogJson'], 'PaymentLogInput.paymentMethodsLogJson'),
      portfolioGroup: json['portfolioGroup'] == null ? null : PortfolioGroupInfoInput.fromJson(tkwfDecodeMap(json['portfolioGroup'], 'PaymentLogInput.portfolioGroup')),
      portfolioItem: json['portfolioItem'] == null ? null : PortfolioItemInfoInput.fromJson(tkwfDecodeMap(json['portfolioItem'], 'PaymentLogInput.portfolioItem')),
      importBatch: json['importBatch'] == null ? null : ImportBatchInput.fromJson(tkwfDecodeMap(json['importBatch'], 'PaymentLogInput.importBatch')),
      storeInfo: json['storeInfo'] == null ? null : StoreInfoInput.fromJson(tkwfDecodeMap(json['storeInfo'], 'PaymentLogInput.storeInfo')),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PaymentLogInput.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'uId': uId,
      'storeUid': storeUid,
      'storeName': storeName,
      'portfolioGroupId': portfolioGroupId,
      'portfolioItemId': portfolioItemId,
      'projectName': projectName,
      'groupName': groupName,
      'quantity': quantity,
      'comboName': comboName,
      'orderFromChannel': orderFromChannel.toJson(),
      'orderTime': tkwfEncodeDateTime(orderTime),
      'orderPerson': orderPerson,
      'recommender': recommender,
      'orderStatus': orderStatus.toJson(),
      if (orderRemark != null) 'orderRemark': orderRemark,
      'totalAmount': totalAmount,
      'discountAmount': discountAmount,
      'actualAmount': actualAmount,
      if (discountRemark != null) 'discountRemark': discountRemark,
      'tradeType': tradeType.toJson(),
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus.toJson(),
      'paymentTime': tkwfEncodeDateTime(paymentTime),
      if (channelTradeNo != null) 'channelTradeNo': channelTradeNo,
      'checkoutTime': tkwfEncodeDateTime(checkoutTime),
      if (cashierRemark != null) 'cashierRemark': cashierRemark,
      'billNumber': billNumber,
      if (unmappedColumns != null) 'unmappedColumns': unmappedColumns,
      'billCodes': billCodes,
      'batchId': batchId,
      'createTime': tkwfEncodeDateTime(createTime),
      'bizDateOnCheckout': bizDateOnCheckout,
      if (paymentMethodsLog != null) 'paymentMethodsLog': paymentMethodsLog!.toJson(),
      if (paymentMethodsLogJson != null) 'paymentMethodsLogJson': paymentMethodsLogJson,
      if (portfolioGroup != null) 'portfolioGroup': portfolioGroup!.toJson(),
      if (portfolioItem != null) 'portfolioItem': portfolioItem!.toJson(),
      if (importBatch != null) 'importBatch': importBatch!.toJson(),
      if (storeInfo != null) 'storeInfo': storeInfo!.toJson(),
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class PaymentLogMaxFields {
  const PaymentLogMaxFields({
    this.id,
    this.portfolioGroupId,
    this.portfolioItemId,
    this.quantity,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
  });

  final String? id;
  final String? portfolioGroupId;
  final String? portfolioItemId;
  final String? quantity;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'quantity': 'quantity',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
  };

  factory PaymentLogMaxFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogMaxFields.id'),
      portfolioGroupId: json['portfolioGroupId'] == null ? null : tkwfDecodeDecimal(json['portfolioGroupId'], 'PaymentLogMaxFields.portfolioGroupId'),
      portfolioItemId: json['portfolioItemId'] == null ? null : tkwfDecodeDecimal(json['portfolioItemId'], 'PaymentLogMaxFields.portfolioItemId'),
      quantity: json['quantity'] == null ? null : tkwfDecodeDecimal(json['quantity'], 'PaymentLogMaxFields.quantity'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogMaxFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogMaxFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogMaxFields.actualAmount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (portfolioGroupId != null) 'portfolioGroupId': portfolioGroupId,
      if (portfolioItemId != null) 'portfolioItemId': portfolioItemId,
      if (quantity != null) 'quantity': quantity,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
    };
  }
}

class PaymentLogMinFields {
  const PaymentLogMinFields({
    this.id,
    this.portfolioGroupId,
    this.portfolioItemId,
    this.quantity,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
  });

  final String? id;
  final String? portfolioGroupId;
  final String? portfolioItemId;
  final String? quantity;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'quantity': 'quantity',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
  };

  factory PaymentLogMinFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogMinFields.id'),
      portfolioGroupId: json['portfolioGroupId'] == null ? null : tkwfDecodeDecimal(json['portfolioGroupId'], 'PaymentLogMinFields.portfolioGroupId'),
      portfolioItemId: json['portfolioItemId'] == null ? null : tkwfDecodeDecimal(json['portfolioItemId'], 'PaymentLogMinFields.portfolioItemId'),
      quantity: json['quantity'] == null ? null : tkwfDecodeDecimal(json['quantity'], 'PaymentLogMinFields.quantity'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogMinFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogMinFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogMinFields.actualAmount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (portfolioGroupId != null) 'portfolioGroupId': portfolioGroupId,
      if (portfolioItemId != null) 'portfolioItemId': portfolioItemId,
      if (quantity != null) 'quantity': quantity,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
    };
  }
}

class PaymentLogSortInput {
  const PaymentLogSortInput({
    this.id,
    this.uId,
    this.storeUid,
    this.storeName,
    this.portfolioGroupId,
    this.portfolioItemId,
    this.projectName,
    this.groupName,
    this.quantity,
    this.comboName,
    this.orderFromChannel,
    this.orderTime,
    this.orderPerson,
    this.recommender,
    this.orderStatus,
    this.orderRemark,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.discountRemark,
    this.tradeType,
    this.paymentMethod,
    this.paymentStatus,
    this.paymentTime,
    this.channelTradeNo,
    this.checkoutTime,
    this.cashierRemark,
    this.billNumber,
    this.unmappedColumns,
    this.billCodes,
    this.batchId,
    this.createTime,
    this.bizDateOnCheckout,
    this.paymentMethodsLogJson,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? uId;
  final SortEnumType? storeUid;
  final SortEnumType? storeName;
  final SortEnumType? portfolioGroupId;
  final SortEnumType? portfolioItemId;
  final SortEnumType? projectName;
  final SortEnumType? groupName;
  final SortEnumType? quantity;
  final SortEnumType? comboName;
  final SortEnumType? orderFromChannel;
  final SortEnumType? orderTime;
  final SortEnumType? orderPerson;
  final SortEnumType? recommender;
  final SortEnumType? orderStatus;
  final SortEnumType? orderRemark;
  final SortEnumType? totalAmount;
  final SortEnumType? discountAmount;
  final SortEnumType? actualAmount;
  final SortEnumType? discountRemark;
  final SortEnumType? tradeType;
  final SortEnumType? paymentMethod;
  final SortEnumType? paymentStatus;
  final SortEnumType? paymentTime;
  final SortEnumType? channelTradeNo;
  final SortEnumType? checkoutTime;
  final SortEnumType? cashierRemark;
  final SortEnumType? billNumber;
  final SortEnumType? unmappedColumns;
  final SortEnumType? billCodes;
  final SortEnumType? batchId;
  final SortEnumType? createTime;
  final SortEnumType? bizDateOnCheckout;
  final SortEnumType? paymentMethodsLogJson;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'quantity': 'quantity',
    'comboName': 'comboName',
    'orderFromChannel': 'orderFromChannel',
    'orderTime': 'orderTime',
    'orderPerson': 'orderPerson',
    'recommender': 'recommender',
    'orderStatus': 'orderStatus',
    'orderRemark': 'orderRemark',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'discountRemark': 'discountRemark',
    'tradeType': 'tradeType',
    'paymentMethod': 'paymentMethod',
    'paymentStatus': 'paymentStatus',
    'paymentTime': 'paymentTime',
    'channelTradeNo': 'channelTradeNo',
    'checkoutTime': 'checkoutTime',
    'cashierRemark': 'cashierRemark',
    'billNumber': 'billNumber',
    'unmappedColumns': 'unmappedColumns',
    'billCodes': 'billCodes',
    'batchId': 'batchId',
    'createTime': 'createTime',
    'bizDateOnCheckout': 'bizDateOnCheckout',
    'paymentMethodsLogJson': 'paymentMethodsLogJson',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogSortInput.fromJson(Map<String, dynamic> json) {
    return PaymentLogSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'PaymentLogSortInput.id')),
      uId: json['uId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['uId'], 'PaymentLogSortInput.uId')),
      storeUid: json['storeUid'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['storeUid'], 'PaymentLogSortInput.storeUid')),
      storeName: json['storeName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['storeName'], 'PaymentLogSortInput.storeName')),
      portfolioGroupId: json['portfolioGroupId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['portfolioGroupId'], 'PaymentLogSortInput.portfolioGroupId')),
      portfolioItemId: json['portfolioItemId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['portfolioItemId'], 'PaymentLogSortInput.portfolioItemId')),
      projectName: json['projectName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['projectName'], 'PaymentLogSortInput.projectName')),
      groupName: json['groupName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['groupName'], 'PaymentLogSortInput.groupName')),
      quantity: json['quantity'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['quantity'], 'PaymentLogSortInput.quantity')),
      comboName: json['comboName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['comboName'], 'PaymentLogSortInput.comboName')),
      orderFromChannel: json['orderFromChannel'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['orderFromChannel'], 'PaymentLogSortInput.orderFromChannel')),
      orderTime: json['orderTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['orderTime'], 'PaymentLogSortInput.orderTime')),
      orderPerson: json['orderPerson'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['orderPerson'], 'PaymentLogSortInput.orderPerson')),
      recommender: json['recommender'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['recommender'], 'PaymentLogSortInput.recommender')),
      orderStatus: json['orderStatus'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['orderStatus'], 'PaymentLogSortInput.orderStatus')),
      orderRemark: json['orderRemark'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['orderRemark'], 'PaymentLogSortInput.orderRemark')),
      totalAmount: json['totalAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['totalAmount'], 'PaymentLogSortInput.totalAmount')),
      discountAmount: json['discountAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['discountAmount'], 'PaymentLogSortInput.discountAmount')),
      actualAmount: json['actualAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['actualAmount'], 'PaymentLogSortInput.actualAmount')),
      discountRemark: json['discountRemark'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['discountRemark'], 'PaymentLogSortInput.discountRemark')),
      tradeType: json['tradeType'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['tradeType'], 'PaymentLogSortInput.tradeType')),
      paymentMethod: json['paymentMethod'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['paymentMethod'], 'PaymentLogSortInput.paymentMethod')),
      paymentStatus: json['paymentStatus'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['paymentStatus'], 'PaymentLogSortInput.paymentStatus')),
      paymentTime: json['paymentTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['paymentTime'], 'PaymentLogSortInput.paymentTime')),
      channelTradeNo: json['channelTradeNo'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['channelTradeNo'], 'PaymentLogSortInput.channelTradeNo')),
      checkoutTime: json['checkoutTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['checkoutTime'], 'PaymentLogSortInput.checkoutTime')),
      cashierRemark: json['cashierRemark'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['cashierRemark'], 'PaymentLogSortInput.cashierRemark')),
      billNumber: json['billNumber'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['billNumber'], 'PaymentLogSortInput.billNumber')),
      unmappedColumns: json['unmappedColumns'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['unmappedColumns'], 'PaymentLogSortInput.unmappedColumns')),
      billCodes: json['billCodes'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['billCodes'], 'PaymentLogSortInput.billCodes')),
      batchId: json['batchId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['batchId'], 'PaymentLogSortInput.batchId')),
      createTime: json['createTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['createTime'], 'PaymentLogSortInput.createTime')),
      bizDateOnCheckout: json['bizDateOnCheckout'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['bizDateOnCheckout'], 'PaymentLogSortInput.bizDateOnCheckout')),
      paymentMethodsLogJson: json['paymentMethodsLogJson'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['paymentMethodsLogJson'], 'PaymentLogSortInput.paymentMethodsLogJson')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'PaymentLogSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (uId != null) 'uId': uId!.toJson(),
      if (storeUid != null) 'storeUid': storeUid!.toJson(),
      if (storeName != null) 'storeName': storeName!.toJson(),
      if (portfolioGroupId != null) 'portfolioGroupId': portfolioGroupId!.toJson(),
      if (portfolioItemId != null) 'portfolioItemId': portfolioItemId!.toJson(),
      if (projectName != null) 'projectName': projectName!.toJson(),
      if (groupName != null) 'groupName': groupName!.toJson(),
      if (quantity != null) 'quantity': quantity!.toJson(),
      if (comboName != null) 'comboName': comboName!.toJson(),
      if (orderFromChannel != null) 'orderFromChannel': orderFromChannel!.toJson(),
      if (orderTime != null) 'orderTime': orderTime!.toJson(),
      if (orderPerson != null) 'orderPerson': orderPerson!.toJson(),
      if (recommender != null) 'recommender': recommender!.toJson(),
      if (orderStatus != null) 'orderStatus': orderStatus!.toJson(),
      if (orderRemark != null) 'orderRemark': orderRemark!.toJson(),
      if (totalAmount != null) 'totalAmount': totalAmount!.toJson(),
      if (discountAmount != null) 'discountAmount': discountAmount!.toJson(),
      if (actualAmount != null) 'actualAmount': actualAmount!.toJson(),
      if (discountRemark != null) 'discountRemark': discountRemark!.toJson(),
      if (tradeType != null) 'tradeType': tradeType!.toJson(),
      if (paymentMethod != null) 'paymentMethod': paymentMethod!.toJson(),
      if (paymentStatus != null) 'paymentStatus': paymentStatus!.toJson(),
      if (paymentTime != null) 'paymentTime': paymentTime!.toJson(),
      if (channelTradeNo != null) 'channelTradeNo': channelTradeNo!.toJson(),
      if (checkoutTime != null) 'checkoutTime': checkoutTime!.toJson(),
      if (cashierRemark != null) 'cashierRemark': cashierRemark!.toJson(),
      if (billNumber != null) 'billNumber': billNumber!.toJson(),
      if (unmappedColumns != null) 'unmappedColumns': unmappedColumns!.toJson(),
      if (billCodes != null) 'billCodes': billCodes!.toJson(),
      if (batchId != null) 'batchId': batchId!.toJson(),
      if (createTime != null) 'createTime': createTime!.toJson(),
      if (bizDateOnCheckout != null) 'bizDateOnCheckout': bizDateOnCheckout!.toJson(),
      if (paymentMethodsLogJson != null) 'paymentMethodsLogJson': paymentMethodsLogJson!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class PaymentLogStatView {
  const PaymentLogStatView({
    required this.id,
    required this.orderTime,
    required this.bizDate,
    required this.storeUid,
    required this.storeName,
    required this.paymentMethod,
    required this.projectName,
    required this.groupName,
    this.tags,
    required this.totalAmount,
    required this.discountAmount,
    required this.actualAmount,
    required this.paidActualAmount,
    required this.totalCount,
    required this.paidCount,
    required this.unpaidCount,
    required this.refundCount,
    required this.isFromPersistentSource,
  });

  final int id;
  final DateTime orderTime;
  final String bizDate;
  final String storeUid;
  final String storeName;
  final String paymentMethod;
  final String projectName;
  final String groupName;
  final String? tags;
  final String totalAmount;
  final String discountAmount;
  final String actualAmount;
  final String paidActualAmount;
  final int totalCount;
  final int paidCount;
  final int unpaidCount;
  final int refundCount;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'orderTime': 'orderTime',
    'bizDate': 'bizDate',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'paymentMethod': 'paymentMethod',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'tags': 'tags',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogStatView.fromJson(Map<String, dynamic> json) {
    return PaymentLogStatView(
      id: tkwfDecodeInt(json['id'], 'PaymentLogStatView.id'),
      orderTime: tkwfDecodeDateTime(json['orderTime'], 'PaymentLogStatView.orderTime'),
      bizDate: tkwfDecodeString(json['bizDate'], 'PaymentLogStatView.bizDate'),
      storeUid: tkwfDecodeString(json['storeUid'], 'PaymentLogStatView.storeUid'),
      storeName: tkwfDecodeString(json['storeName'], 'PaymentLogStatView.storeName'),
      paymentMethod: tkwfDecodeString(json['paymentMethod'], 'PaymentLogStatView.paymentMethod'),
      projectName: tkwfDecodeString(json['projectName'], 'PaymentLogStatView.projectName'),
      groupName: tkwfDecodeString(json['groupName'], 'PaymentLogStatView.groupName'),
      tags: json['tags'] == null ? null : tkwfDecodeString(json['tags'], 'PaymentLogStatView.tags'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogStatView.totalAmount'),
      discountAmount: tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogStatView.discountAmount'),
      actualAmount: tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogStatView.actualAmount'),
      paidActualAmount: tkwfDecodeDecimal(json['paidActualAmount'], 'PaymentLogStatView.paidActualAmount'),
      totalCount: tkwfDecodeInt(json['totalCount'], 'PaymentLogStatView.totalCount'),
      paidCount: tkwfDecodeInt(json['paidCount'], 'PaymentLogStatView.paidCount'),
      unpaidCount: tkwfDecodeInt(json['unpaidCount'], 'PaymentLogStatView.unpaidCount'),
      refundCount: tkwfDecodeInt(json['refundCount'], 'PaymentLogStatView.refundCount'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PaymentLogStatView.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'orderTime': tkwfEncodeDateTime(orderTime),
      'bizDate': bizDate,
      'storeUid': storeUid,
      'storeName': storeName,
      'paymentMethod': paymentMethod,
      'projectName': projectName,
      'groupName': groupName,
      if (tags != null) 'tags': tags,
      'totalAmount': totalAmount,
      'discountAmount': discountAmount,
      'actualAmount': actualAmount,
      'paidActualAmount': paidActualAmount,
      'totalCount': totalCount,
      'paidCount': paidCount,
      'unpaidCount': unpaidCount,
      'refundCount': refundCount,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class PaymentLogStatViewAggregate {
  const PaymentLogStatViewAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final PaymentLogStatViewSumFields? sum;
  final PaymentLogStatViewAvgFields? avg;
  final PaymentLogStatViewMinFields? min;
  final PaymentLogStatViewMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory PaymentLogStatViewAggregate.fromJson(Map<String, dynamic> json) {
    return PaymentLogStatViewAggregate(
      count: tkwfDecodeInt(json['count'], 'PaymentLogStatViewAggregate.count'),
      sum: json['sum'] == null ? null : PaymentLogStatViewSumFields.fromJson(tkwfDecodeMap(json['sum'], 'PaymentLogStatViewAggregate.sum')),
      avg: json['avg'] == null ? null : PaymentLogStatViewAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'PaymentLogStatViewAggregate.avg')),
      min: json['min'] == null ? null : PaymentLogStatViewMinFields.fromJson(tkwfDecodeMap(json['min'], 'PaymentLogStatViewAggregate.min')),
      max: json['max'] == null ? null : PaymentLogStatViewMaxFields.fromJson(tkwfDecodeMap(json['max'], 'PaymentLogStatViewAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class PaymentLogStatViewAvgFields {
  const PaymentLogStatViewAvgFields({
    this.id,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.paidActualAmount,
    this.totalCount,
    this.paidCount,
    this.unpaidCount,
    this.refundCount,
  });

  final String? id;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;
  final String? paidActualAmount;
  final String? totalCount;
  final String? paidCount;
  final String? unpaidCount;
  final String? refundCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
  };

  factory PaymentLogStatViewAvgFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogStatViewAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogStatViewAvgFields.id'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogStatViewAvgFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogStatViewAvgFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogStatViewAvgFields.actualAmount'),
      paidActualAmount: json['paidActualAmount'] == null ? null : tkwfDecodeDecimal(json['paidActualAmount'], 'PaymentLogStatViewAvgFields.paidActualAmount'),
      totalCount: json['totalCount'] == null ? null : tkwfDecodeDecimal(json['totalCount'], 'PaymentLogStatViewAvgFields.totalCount'),
      paidCount: json['paidCount'] == null ? null : tkwfDecodeDecimal(json['paidCount'], 'PaymentLogStatViewAvgFields.paidCount'),
      unpaidCount: json['unpaidCount'] == null ? null : tkwfDecodeDecimal(json['unpaidCount'], 'PaymentLogStatViewAvgFields.unpaidCount'),
      refundCount: json['refundCount'] == null ? null : tkwfDecodeDecimal(json['refundCount'], 'PaymentLogStatViewAvgFields.refundCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
      if (paidActualAmount != null) 'paidActualAmount': paidActualAmount,
      if (totalCount != null) 'totalCount': totalCount,
      if (paidCount != null) 'paidCount': paidCount,
      if (unpaidCount != null) 'unpaidCount': unpaidCount,
      if (refundCount != null) 'refundCount': refundCount,
    };
  }
}

class PaymentLogStatViewConnection {
  const PaymentLogStatViewConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<PaymentLogStatViewEdge>? edges;
  final List<PaymentLogStatView?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory PaymentLogStatViewConnection.fromJson(Map<String, dynamic> json) {
    return PaymentLogStatViewConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'PaymentLogStatViewConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<PaymentLogStatViewEdge>(json['edges'], 'PaymentLogStatViewConnection.edges', (item, itemPath) => PaymentLogStatViewEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<PaymentLogStatView?>(json['nodes'], 'PaymentLogStatViewConnection.nodes', (item, itemPath) => item == null ? null : PaymentLogStatView.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'PaymentLogStatViewConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class PaymentLogStatViewDto {
  const PaymentLogStatViewDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.orderTime,
    required this.bizDate,
    required this.storeUid,
    required this.storeName,
    required this.paymentMethod,
    required this.projectName,
    required this.groupName,
    this.tags,
    required this.totalAmount,
    required this.discountAmount,
    required this.actualAmount,
    required this.paidActualAmount,
    required this.totalCount,
    required this.paidCount,
    required this.unpaidCount,
    required this.refundCount,
  });

  final bool isFromPersistentSource;
  final int id;
  final DateTime orderTime;
  final String bizDate;
  final String storeUid;
  final String storeName;
  final String paymentMethod;
  final String projectName;
  final String groupName;
  final String? tags;
  final String totalAmount;
  final String discountAmount;
  final String actualAmount;
  final String paidActualAmount;
  final int totalCount;
  final int paidCount;
  final int unpaidCount;
  final int refundCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'orderTime': 'orderTime',
    'bizDate': 'bizDate',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'paymentMethod': 'paymentMethod',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'tags': 'tags',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
  };

  factory PaymentLogStatViewDto.fromJson(Map<String, dynamic> json) {
    return PaymentLogStatViewDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PaymentLogStatViewDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'PaymentLogStatViewDto.id'),
      orderTime: tkwfDecodeDateTime(json['orderTime'], 'PaymentLogStatViewDto.orderTime'),
      bizDate: tkwfDecodeString(json['bizDate'], 'PaymentLogStatViewDto.bizDate'),
      storeUid: tkwfDecodeString(json['storeUid'], 'PaymentLogStatViewDto.storeUid'),
      storeName: tkwfDecodeString(json['storeName'], 'PaymentLogStatViewDto.storeName'),
      paymentMethod: tkwfDecodeString(json['paymentMethod'], 'PaymentLogStatViewDto.paymentMethod'),
      projectName: tkwfDecodeString(json['projectName'], 'PaymentLogStatViewDto.projectName'),
      groupName: tkwfDecodeString(json['groupName'], 'PaymentLogStatViewDto.groupName'),
      tags: json['tags'] == null ? null : tkwfDecodeString(json['tags'], 'PaymentLogStatViewDto.tags'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogStatViewDto.totalAmount'),
      discountAmount: tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogStatViewDto.discountAmount'),
      actualAmount: tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogStatViewDto.actualAmount'),
      paidActualAmount: tkwfDecodeDecimal(json['paidActualAmount'], 'PaymentLogStatViewDto.paidActualAmount'),
      totalCount: tkwfDecodeInt(json['totalCount'], 'PaymentLogStatViewDto.totalCount'),
      paidCount: tkwfDecodeInt(json['paidCount'], 'PaymentLogStatViewDto.paidCount'),
      unpaidCount: tkwfDecodeInt(json['unpaidCount'], 'PaymentLogStatViewDto.unpaidCount'),
      refundCount: tkwfDecodeInt(json['refundCount'], 'PaymentLogStatViewDto.refundCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'orderTime': tkwfEncodeDateTime(orderTime),
      'bizDate': bizDate,
      'storeUid': storeUid,
      'storeName': storeName,
      'paymentMethod': paymentMethod,
      'projectName': projectName,
      'groupName': groupName,
      if (tags != null) 'tags': tags,
      'totalAmount': totalAmount,
      'discountAmount': discountAmount,
      'actualAmount': actualAmount,
      'paidActualAmount': paidActualAmount,
      'totalCount': totalCount,
      'paidCount': paidCount,
      'unpaidCount': unpaidCount,
      'refundCount': refundCount,
    };
  }
}

class PaymentLogStatViewEdge {
  const PaymentLogStatViewEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final PaymentLogStatView? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory PaymentLogStatViewEdge.fromJson(Map<String, dynamic> json) {
    return PaymentLogStatViewEdge(
      cursor: tkwfDecodeString(json['cursor'], 'PaymentLogStatViewEdge.cursor'),
      node: json['node'] == null ? null : PaymentLogStatView.fromJson(tkwfDecodeMap(json['node'], 'PaymentLogStatViewEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class PaymentLogStatViewFilterInput {
  const PaymentLogStatViewFilterInput({
    this.and,
    this.or,
    this.id,
    this.orderTime,
    this.bizDate,
    this.storeUid,
    this.storeName,
    this.paymentMethod,
    this.projectName,
    this.groupName,
    this.tags,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.paidActualAmount,
    this.totalCount,
    this.paidCount,
    this.unpaidCount,
    this.refundCount,
    this.isFromPersistentSource,
  });

  final List<PaymentLogStatViewFilterInput>? and;
  final List<PaymentLogStatViewFilterInput>? or;
  final LongOperationFilterInput? id;
  final DateTimeOperationFilterInput? orderTime;
  final LocalDateOperationFilterInput? bizDate;
  final StringOperationFilterInput? storeUid;
  final StringOperationFilterInput? storeName;
  final StringOperationFilterInput? paymentMethod;
  final StringOperationFilterInput? projectName;
  final StringOperationFilterInput? groupName;
  final StringOperationFilterInput? tags;
  final DecimalOperationFilterInput? totalAmount;
  final DecimalOperationFilterInput? discountAmount;
  final DecimalOperationFilterInput? actualAmount;
  final DecimalOperationFilterInput? paidActualAmount;
  final LongOperationFilterInput? totalCount;
  final LongOperationFilterInput? paidCount;
  final LongOperationFilterInput? unpaidCount;
  final LongOperationFilterInput? refundCount;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'orderTime': 'orderTime',
    'bizDate': 'bizDate',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'paymentMethod': 'paymentMethod',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'tags': 'tags',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogStatViewFilterInput.fromJson(Map<String, dynamic> json) {
    return PaymentLogStatViewFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<PaymentLogStatViewFilterInput>(json['and'], 'PaymentLogStatViewFilterInput.and', (item, itemPath) => PaymentLogStatViewFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<PaymentLogStatViewFilterInput>(json['or'], 'PaymentLogStatViewFilterInput.or', (item, itemPath) => PaymentLogStatViewFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'PaymentLogStatViewFilterInput.id')),
      orderTime: json['orderTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['orderTime'], 'PaymentLogStatViewFilterInput.orderTime')),
      bizDate: json['bizDate'] == null ? null : LocalDateOperationFilterInput.fromJson(tkwfDecodeMap(json['bizDate'], 'PaymentLogStatViewFilterInput.bizDate')),
      storeUid: json['storeUid'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['storeUid'], 'PaymentLogStatViewFilterInput.storeUid')),
      storeName: json['storeName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['storeName'], 'PaymentLogStatViewFilterInput.storeName')),
      paymentMethod: json['paymentMethod'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['paymentMethod'], 'PaymentLogStatViewFilterInput.paymentMethod')),
      projectName: json['projectName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['projectName'], 'PaymentLogStatViewFilterInput.projectName')),
      groupName: json['groupName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['groupName'], 'PaymentLogStatViewFilterInput.groupName')),
      tags: json['tags'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['tags'], 'PaymentLogStatViewFilterInput.tags')),
      totalAmount: json['totalAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['totalAmount'], 'PaymentLogStatViewFilterInput.totalAmount')),
      discountAmount: json['discountAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['discountAmount'], 'PaymentLogStatViewFilterInput.discountAmount')),
      actualAmount: json['actualAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['actualAmount'], 'PaymentLogStatViewFilterInput.actualAmount')),
      paidActualAmount: json['paidActualAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['paidActualAmount'], 'PaymentLogStatViewFilterInput.paidActualAmount')),
      totalCount: json['totalCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['totalCount'], 'PaymentLogStatViewFilterInput.totalCount')),
      paidCount: json['paidCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['paidCount'], 'PaymentLogStatViewFilterInput.paidCount')),
      unpaidCount: json['unpaidCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['unpaidCount'], 'PaymentLogStatViewFilterInput.unpaidCount')),
      refundCount: json['refundCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['refundCount'], 'PaymentLogStatViewFilterInput.refundCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'PaymentLogStatViewFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (orderTime != null) 'orderTime': orderTime!.toJson(),
      if (bizDate != null) 'bizDate': bizDate!.toJson(),
      if (storeUid != null) 'storeUid': storeUid!.toJson(),
      if (storeName != null) 'storeName': storeName!.toJson(),
      if (paymentMethod != null) 'paymentMethod': paymentMethod!.toJson(),
      if (projectName != null) 'projectName': projectName!.toJson(),
      if (groupName != null) 'groupName': groupName!.toJson(),
      if (tags != null) 'tags': tags!.toJson(),
      if (totalAmount != null) 'totalAmount': totalAmount!.toJson(),
      if (discountAmount != null) 'discountAmount': discountAmount!.toJson(),
      if (actualAmount != null) 'actualAmount': actualAmount!.toJson(),
      if (paidActualAmount != null) 'paidActualAmount': paidActualAmount!.toJson(),
      if (totalCount != null) 'totalCount': totalCount!.toJson(),
      if (paidCount != null) 'paidCount': paidCount!.toJson(),
      if (unpaidCount != null) 'unpaidCount': unpaidCount!.toJson(),
      if (refundCount != null) 'refundCount': refundCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class PaymentLogStatViewMaxFields {
  const PaymentLogStatViewMaxFields({
    this.id,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.paidActualAmount,
    this.totalCount,
    this.paidCount,
    this.unpaidCount,
    this.refundCount,
  });

  final String? id;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;
  final String? paidActualAmount;
  final String? totalCount;
  final String? paidCount;
  final String? unpaidCount;
  final String? refundCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
  };

  factory PaymentLogStatViewMaxFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogStatViewMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogStatViewMaxFields.id'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogStatViewMaxFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogStatViewMaxFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogStatViewMaxFields.actualAmount'),
      paidActualAmount: json['paidActualAmount'] == null ? null : tkwfDecodeDecimal(json['paidActualAmount'], 'PaymentLogStatViewMaxFields.paidActualAmount'),
      totalCount: json['totalCount'] == null ? null : tkwfDecodeDecimal(json['totalCount'], 'PaymentLogStatViewMaxFields.totalCount'),
      paidCount: json['paidCount'] == null ? null : tkwfDecodeDecimal(json['paidCount'], 'PaymentLogStatViewMaxFields.paidCount'),
      unpaidCount: json['unpaidCount'] == null ? null : tkwfDecodeDecimal(json['unpaidCount'], 'PaymentLogStatViewMaxFields.unpaidCount'),
      refundCount: json['refundCount'] == null ? null : tkwfDecodeDecimal(json['refundCount'], 'PaymentLogStatViewMaxFields.refundCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
      if (paidActualAmount != null) 'paidActualAmount': paidActualAmount,
      if (totalCount != null) 'totalCount': totalCount,
      if (paidCount != null) 'paidCount': paidCount,
      if (unpaidCount != null) 'unpaidCount': unpaidCount,
      if (refundCount != null) 'refundCount': refundCount,
    };
  }
}

class PaymentLogStatViewMinFields {
  const PaymentLogStatViewMinFields({
    this.id,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.paidActualAmount,
    this.totalCount,
    this.paidCount,
    this.unpaidCount,
    this.refundCount,
  });

  final String? id;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;
  final String? paidActualAmount;
  final String? totalCount;
  final String? paidCount;
  final String? unpaidCount;
  final String? refundCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
  };

  factory PaymentLogStatViewMinFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogStatViewMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogStatViewMinFields.id'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogStatViewMinFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogStatViewMinFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogStatViewMinFields.actualAmount'),
      paidActualAmount: json['paidActualAmount'] == null ? null : tkwfDecodeDecimal(json['paidActualAmount'], 'PaymentLogStatViewMinFields.paidActualAmount'),
      totalCount: json['totalCount'] == null ? null : tkwfDecodeDecimal(json['totalCount'], 'PaymentLogStatViewMinFields.totalCount'),
      paidCount: json['paidCount'] == null ? null : tkwfDecodeDecimal(json['paidCount'], 'PaymentLogStatViewMinFields.paidCount'),
      unpaidCount: json['unpaidCount'] == null ? null : tkwfDecodeDecimal(json['unpaidCount'], 'PaymentLogStatViewMinFields.unpaidCount'),
      refundCount: json['refundCount'] == null ? null : tkwfDecodeDecimal(json['refundCount'], 'PaymentLogStatViewMinFields.refundCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
      if (paidActualAmount != null) 'paidActualAmount': paidActualAmount,
      if (totalCount != null) 'totalCount': totalCount,
      if (paidCount != null) 'paidCount': paidCount,
      if (unpaidCount != null) 'unpaidCount': unpaidCount,
      if (refundCount != null) 'refundCount': refundCount,
    };
  }
}

class PaymentLogStatViewSortInput {
  const PaymentLogStatViewSortInput({
    this.id,
    this.orderTime,
    this.bizDate,
    this.storeUid,
    this.storeName,
    this.paymentMethod,
    this.projectName,
    this.groupName,
    this.tags,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.paidActualAmount,
    this.totalCount,
    this.paidCount,
    this.unpaidCount,
    this.refundCount,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? orderTime;
  final SortEnumType? bizDate;
  final SortEnumType? storeUid;
  final SortEnumType? storeName;
  final SortEnumType? paymentMethod;
  final SortEnumType? projectName;
  final SortEnumType? groupName;
  final SortEnumType? tags;
  final SortEnumType? totalAmount;
  final SortEnumType? discountAmount;
  final SortEnumType? actualAmount;
  final SortEnumType? paidActualAmount;
  final SortEnumType? totalCount;
  final SortEnumType? paidCount;
  final SortEnumType? unpaidCount;
  final SortEnumType? refundCount;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'orderTime': 'orderTime',
    'bizDate': 'bizDate',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'paymentMethod': 'paymentMethod',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'tags': 'tags',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogStatViewSortInput.fromJson(Map<String, dynamic> json) {
    return PaymentLogStatViewSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'PaymentLogStatViewSortInput.id')),
      orderTime: json['orderTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['orderTime'], 'PaymentLogStatViewSortInput.orderTime')),
      bizDate: json['bizDate'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['bizDate'], 'PaymentLogStatViewSortInput.bizDate')),
      storeUid: json['storeUid'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['storeUid'], 'PaymentLogStatViewSortInput.storeUid')),
      storeName: json['storeName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['storeName'], 'PaymentLogStatViewSortInput.storeName')),
      paymentMethod: json['paymentMethod'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['paymentMethod'], 'PaymentLogStatViewSortInput.paymentMethod')),
      projectName: json['projectName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['projectName'], 'PaymentLogStatViewSortInput.projectName')),
      groupName: json['groupName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['groupName'], 'PaymentLogStatViewSortInput.groupName')),
      tags: json['tags'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['tags'], 'PaymentLogStatViewSortInput.tags')),
      totalAmount: json['totalAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['totalAmount'], 'PaymentLogStatViewSortInput.totalAmount')),
      discountAmount: json['discountAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['discountAmount'], 'PaymentLogStatViewSortInput.discountAmount')),
      actualAmount: json['actualAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['actualAmount'], 'PaymentLogStatViewSortInput.actualAmount')),
      paidActualAmount: json['paidActualAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['paidActualAmount'], 'PaymentLogStatViewSortInput.paidActualAmount')),
      totalCount: json['totalCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['totalCount'], 'PaymentLogStatViewSortInput.totalCount')),
      paidCount: json['paidCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['paidCount'], 'PaymentLogStatViewSortInput.paidCount')),
      unpaidCount: json['unpaidCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['unpaidCount'], 'PaymentLogStatViewSortInput.unpaidCount')),
      refundCount: json['refundCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['refundCount'], 'PaymentLogStatViewSortInput.refundCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'PaymentLogStatViewSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (orderTime != null) 'orderTime': orderTime!.toJson(),
      if (bizDate != null) 'bizDate': bizDate!.toJson(),
      if (storeUid != null) 'storeUid': storeUid!.toJson(),
      if (storeName != null) 'storeName': storeName!.toJson(),
      if (paymentMethod != null) 'paymentMethod': paymentMethod!.toJson(),
      if (projectName != null) 'projectName': projectName!.toJson(),
      if (groupName != null) 'groupName': groupName!.toJson(),
      if (tags != null) 'tags': tags!.toJson(),
      if (totalAmount != null) 'totalAmount': totalAmount!.toJson(),
      if (discountAmount != null) 'discountAmount': discountAmount!.toJson(),
      if (actualAmount != null) 'actualAmount': actualAmount!.toJson(),
      if (paidActualAmount != null) 'paidActualAmount': paidActualAmount!.toJson(),
      if (totalCount != null) 'totalCount': totalCount!.toJson(),
      if (paidCount != null) 'paidCount': paidCount!.toJson(),
      if (unpaidCount != null) 'unpaidCount': unpaidCount!.toJson(),
      if (refundCount != null) 'refundCount': refundCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class PaymentLogStatViewSumFields {
  const PaymentLogStatViewSumFields({
    this.id,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.paidActualAmount,
    this.totalCount,
    this.paidCount,
    this.unpaidCount,
    this.refundCount,
  });

  final String? id;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;
  final String? paidActualAmount;
  final String? totalCount;
  final String? paidCount;
  final String? unpaidCount;
  final String? refundCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'paidActualAmount': 'paidActualAmount',
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
  };

  factory PaymentLogStatViewSumFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogStatViewSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogStatViewSumFields.id'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogStatViewSumFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogStatViewSumFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogStatViewSumFields.actualAmount'),
      paidActualAmount: json['paidActualAmount'] == null ? null : tkwfDecodeDecimal(json['paidActualAmount'], 'PaymentLogStatViewSumFields.paidActualAmount'),
      totalCount: json['totalCount'] == null ? null : tkwfDecodeDecimal(json['totalCount'], 'PaymentLogStatViewSumFields.totalCount'),
      paidCount: json['paidCount'] == null ? null : tkwfDecodeDecimal(json['paidCount'], 'PaymentLogStatViewSumFields.paidCount'),
      unpaidCount: json['unpaidCount'] == null ? null : tkwfDecodeDecimal(json['unpaidCount'], 'PaymentLogStatViewSumFields.unpaidCount'),
      refundCount: json['refundCount'] == null ? null : tkwfDecodeDecimal(json['refundCount'], 'PaymentLogStatViewSumFields.refundCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
      if (paidActualAmount != null) 'paidActualAmount': paidActualAmount,
      if (totalCount != null) 'totalCount': totalCount,
      if (paidCount != null) 'paidCount': paidCount,
      if (unpaidCount != null) 'unpaidCount': unpaidCount,
      if (refundCount != null) 'refundCount': refundCount,
    };
  }
}

class PaymentLogStatsDto {
  const PaymentLogStatsDto({
    required this.totalCount,
    required this.paidCount,
    required this.unpaidCount,
    required this.refundCount,
    required this.totalAmount,
    required this.totalDiscount,
    required this.totalActual,
  });

  final int totalCount;
  final int paidCount;
  final int unpaidCount;
  final int refundCount;
  final String totalAmount;
  final String totalDiscount;
  final String totalActual;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'totalCount': 'totalCount',
    'paidCount': 'paidCount',
    'unpaidCount': 'unpaidCount',
    'refundCount': 'refundCount',
    'totalAmount': 'totalAmount',
    'totalDiscount': 'totalDiscount',
    'totalActual': 'totalActual',
  };

  factory PaymentLogStatsDto.fromJson(Map<String, dynamic> json) {
    return PaymentLogStatsDto(
      totalCount: tkwfDecodeInt(json['totalCount'], 'PaymentLogStatsDto.totalCount'),
      paidCount: tkwfDecodeInt(json['paidCount'], 'PaymentLogStatsDto.paidCount'),
      unpaidCount: tkwfDecodeInt(json['unpaidCount'], 'PaymentLogStatsDto.unpaidCount'),
      refundCount: tkwfDecodeInt(json['refundCount'], 'PaymentLogStatsDto.refundCount'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogStatsDto.totalAmount'),
      totalDiscount: tkwfDecodeDecimal(json['totalDiscount'], 'PaymentLogStatsDto.totalDiscount'),
      totalActual: tkwfDecodeDecimal(json['totalActual'], 'PaymentLogStatsDto.totalActual'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'totalCount': totalCount,
      'paidCount': paidCount,
      'unpaidCount': unpaidCount,
      'refundCount': refundCount,
      'totalAmount': totalAmount,
      'totalDiscount': totalDiscount,
      'totalActual': totalActual,
    };
  }
}

class PaymentLogSumFields {
  const PaymentLogSumFields({
    this.id,
    this.portfolioGroupId,
    this.portfolioItemId,
    this.quantity,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
  });

  final String? id;
  final String? portfolioGroupId;
  final String? portfolioItemId;
  final String? quantity;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'quantity': 'quantity',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
  };

  factory PaymentLogSumFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogSumFields.id'),
      portfolioGroupId: json['portfolioGroupId'] == null ? null : tkwfDecodeDecimal(json['portfolioGroupId'], 'PaymentLogSumFields.portfolioGroupId'),
      portfolioItemId: json['portfolioItemId'] == null ? null : tkwfDecodeDecimal(json['portfolioItemId'], 'PaymentLogSumFields.portfolioItemId'),
      quantity: json['quantity'] == null ? null : tkwfDecodeDecimal(json['quantity'], 'PaymentLogSumFields.quantity'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogSumFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogSumFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogSumFields.actualAmount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (portfolioGroupId != null) 'portfolioGroupId': portfolioGroupId,
      if (portfolioItemId != null) 'portfolioItemId': portfolioItemId,
      if (quantity != null) 'quantity': quantity,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
    };
  }
}

class PaymentLogTemplateModel {
  const PaymentLogTemplateModel({
    required this.reportTitle,
    required this.allItems,
    required this.dailyMasters,
    required this.monthlySummary,
    required this.month,
    required this.reportName,
    required this.allGroups,
    required this.statistics,
  });

  final String reportTitle;
  final List<PortfolioItemInfo> allItems;
  final List<DailyMasterModel> dailyMasters;
  final PaymentDetailModel monthlySummary;
  final String month;
  final String reportName;
  final List<PortfolioGroupInfo> allGroups;
  final List<PaymentStatisticsModel> statistics;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'reportTitle': 'reportTitle',
    'allItems': 'allItems',
    'dailyMasters': 'dailyMasters',
    'monthlySummary': 'monthlySummary',
    'month': 'month',
    'reportName': 'reportName',
    'allGroups': 'allGroups',
    'statistics': 'statistics',
  };

  factory PaymentLogTemplateModel.fromJson(Map<String, dynamic> json) {
    return PaymentLogTemplateModel(
      reportTitle: tkwfDecodeString(json['reportTitle'], 'PaymentLogTemplateModel.reportTitle'),
      allItems: tkwfDecodeListOf<PortfolioItemInfo>(json['allItems'], 'PaymentLogTemplateModel.allItems', (item, itemPath) => PortfolioItemInfo.fromJson(tkwfDecodeMap(item, itemPath))),
      dailyMasters: tkwfDecodeListOf<DailyMasterModel>(json['dailyMasters'], 'PaymentLogTemplateModel.dailyMasters', (item, itemPath) => DailyMasterModel.fromJson(tkwfDecodeMap(item, itemPath))),
      monthlySummary: PaymentDetailModel.fromJson(tkwfDecodeMap(json['monthlySummary'], 'PaymentLogTemplateModel.monthlySummary')),
      month: tkwfDecodeString(json['month'], 'PaymentLogTemplateModel.month'),
      reportName: tkwfDecodeString(json['reportName'], 'PaymentLogTemplateModel.reportName'),
      allGroups: tkwfDecodeListOf<PortfolioGroupInfo>(json['allGroups'], 'PaymentLogTemplateModel.allGroups', (item, itemPath) => PortfolioGroupInfo.fromJson(tkwfDecodeMap(item, itemPath))),
      statistics: tkwfDecodeListOf<PaymentStatisticsModel>(json['statistics'], 'PaymentLogTemplateModel.statistics', (item, itemPath) => PaymentStatisticsModel.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'reportTitle': reportTitle,
      'allItems': allItems.map((e) => e.toJson()).toList(),
      'dailyMasters': dailyMasters.map((e) => e.toJson()).toList(),
      'monthlySummary': monthlySummary.toJson(),
      'month': month,
      'reportName': reportName,
      'allGroups': allGroups.map((e) => e.toJson()).toList(),
      'statistics': statistics.map((e) => e.toJson()).toList(),
    };
  }
}

class PaymentLogView {
  const PaymentLogView({
    required this.id,
    required this.storeUid,
    required this.storeName,
    required this.portfolioGroupId,
    required this.portfolioItemId,
    required this.projectName,
    required this.groupName,
    required this.quantity,
    required this.comboName,
    required this.paymentTime,
    required this.orderPerson,
    required this.totalAmount,
    required this.discountAmount,
    required this.actualAmount,
    this.orderRemark,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.billNumber,
    required this.billCodes,
    required this.batchId,
    required this.createTime,
    required this.bizDateOnCheckout,
    this.tags,
    required this.isFromPersistentSource,
  });

  final int id;
  final String storeUid;
  final String storeName;
  final int portfolioGroupId;
  final int portfolioItemId;
  final String projectName;
  final String groupName;
  final int quantity;
  final String comboName;
  final DateTime paymentTime;
  final String orderPerson;
  final String totalAmount;
  final String discountAmount;
  final String actualAmount;
  final String? orderRemark;
  final String paymentMethod;
  final PaymentStatusTypeEnum paymentStatus;
  final String billNumber;
  final String billCodes;
  final String batchId;
  final DateTime createTime;
  final String bizDateOnCheckout;
  final String? tags;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'quantity': 'quantity',
    'comboName': 'comboName',
    'paymentTime': 'paymentTime',
    'orderPerson': 'orderPerson',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'orderRemark': 'orderRemark',
    'paymentMethod': 'paymentMethod',
    'paymentStatus': 'paymentStatus',
    'billNumber': 'billNumber',
    'billCodes': 'billCodes',
    'batchId': 'batchId',
    'createTime': 'createTime',
    'bizDateOnCheckout': 'bizDateOnCheckout',
    'tags': 'tags',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogView.fromJson(Map<String, dynamic> json) {
    return PaymentLogView(
      id: tkwfDecodeInt(json['id'], 'PaymentLogView.id'),
      storeUid: tkwfDecodeString(json['storeUid'], 'PaymentLogView.storeUid'),
      storeName: tkwfDecodeString(json['storeName'], 'PaymentLogView.storeName'),
      portfolioGroupId: tkwfDecodeInt(json['portfolioGroupId'], 'PaymentLogView.portfolioGroupId'),
      portfolioItemId: tkwfDecodeInt(json['portfolioItemId'], 'PaymentLogView.portfolioItemId'),
      projectName: tkwfDecodeString(json['projectName'], 'PaymentLogView.projectName'),
      groupName: tkwfDecodeString(json['groupName'], 'PaymentLogView.groupName'),
      quantity: tkwfDecodeInt(json['quantity'], 'PaymentLogView.quantity'),
      comboName: tkwfDecodeString(json['comboName'], 'PaymentLogView.comboName'),
      paymentTime: tkwfDecodeDateTime(json['paymentTime'], 'PaymentLogView.paymentTime'),
      orderPerson: tkwfDecodeString(json['orderPerson'], 'PaymentLogView.orderPerson'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogView.totalAmount'),
      discountAmount: tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogView.discountAmount'),
      actualAmount: tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogView.actualAmount'),
      orderRemark: json['orderRemark'] == null ? null : tkwfDecodeString(json['orderRemark'], 'PaymentLogView.orderRemark'),
      paymentMethod: tkwfDecodeString(json['paymentMethod'], 'PaymentLogView.paymentMethod'),
      paymentStatus: PaymentStatusTypeEnum.fromWire(tkwfDecodeString(json['paymentStatus'], 'PaymentLogView.paymentStatus')),
      billNumber: tkwfDecodeString(json['billNumber'], 'PaymentLogView.billNumber'),
      billCodes: tkwfDecodeString(json['billCodes'], 'PaymentLogView.billCodes'),
      batchId: tkwfDecodeString(json['batchId'], 'PaymentLogView.batchId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'PaymentLogView.createTime'),
      bizDateOnCheckout: tkwfDecodeString(json['bizDateOnCheckout'], 'PaymentLogView.bizDateOnCheckout'),
      tags: json['tags'] == null ? null : tkwfDecodeString(json['tags'], 'PaymentLogView.tags'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PaymentLogView.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'storeUid': storeUid,
      'storeName': storeName,
      'portfolioGroupId': portfolioGroupId,
      'portfolioItemId': portfolioItemId,
      'projectName': projectName,
      'groupName': groupName,
      'quantity': quantity,
      'comboName': comboName,
      'paymentTime': tkwfEncodeDateTime(paymentTime),
      'orderPerson': orderPerson,
      'totalAmount': totalAmount,
      'discountAmount': discountAmount,
      'actualAmount': actualAmount,
      if (orderRemark != null) 'orderRemark': orderRemark,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus.toJson(),
      'billNumber': billNumber,
      'billCodes': billCodes,
      'batchId': batchId,
      'createTime': tkwfEncodeDateTime(createTime),
      'bizDateOnCheckout': bizDateOnCheckout,
      if (tags != null) 'tags': tags,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class PaymentLogViewAggregate {
  const PaymentLogViewAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final PaymentLogViewSumFields? sum;
  final PaymentLogViewAvgFields? avg;
  final PaymentLogViewMinFields? min;
  final PaymentLogViewMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory PaymentLogViewAggregate.fromJson(Map<String, dynamic> json) {
    return PaymentLogViewAggregate(
      count: tkwfDecodeInt(json['count'], 'PaymentLogViewAggregate.count'),
      sum: json['sum'] == null ? null : PaymentLogViewSumFields.fromJson(tkwfDecodeMap(json['sum'], 'PaymentLogViewAggregate.sum')),
      avg: json['avg'] == null ? null : PaymentLogViewAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'PaymentLogViewAggregate.avg')),
      min: json['min'] == null ? null : PaymentLogViewMinFields.fromJson(tkwfDecodeMap(json['min'], 'PaymentLogViewAggregate.min')),
      max: json['max'] == null ? null : PaymentLogViewMaxFields.fromJson(tkwfDecodeMap(json['max'], 'PaymentLogViewAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class PaymentLogViewAvgFields {
  const PaymentLogViewAvgFields({
    this.id,
    this.portfolioGroupId,
    this.portfolioItemId,
    this.quantity,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
  });

  final String? id;
  final String? portfolioGroupId;
  final String? portfolioItemId;
  final String? quantity;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'quantity': 'quantity',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
  };

  factory PaymentLogViewAvgFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogViewAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogViewAvgFields.id'),
      portfolioGroupId: json['portfolioGroupId'] == null ? null : tkwfDecodeDecimal(json['portfolioGroupId'], 'PaymentLogViewAvgFields.portfolioGroupId'),
      portfolioItemId: json['portfolioItemId'] == null ? null : tkwfDecodeDecimal(json['portfolioItemId'], 'PaymentLogViewAvgFields.portfolioItemId'),
      quantity: json['quantity'] == null ? null : tkwfDecodeDecimal(json['quantity'], 'PaymentLogViewAvgFields.quantity'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogViewAvgFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogViewAvgFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogViewAvgFields.actualAmount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (portfolioGroupId != null) 'portfolioGroupId': portfolioGroupId,
      if (portfolioItemId != null) 'portfolioItemId': portfolioItemId,
      if (quantity != null) 'quantity': quantity,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
    };
  }
}

class PaymentLogViewConnection {
  const PaymentLogViewConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<PaymentLogViewEdge>? edges;
  final List<PaymentLogView?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory PaymentLogViewConnection.fromJson(Map<String, dynamic> json) {
    return PaymentLogViewConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'PaymentLogViewConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<PaymentLogViewEdge>(json['edges'], 'PaymentLogViewConnection.edges', (item, itemPath) => PaymentLogViewEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<PaymentLogView?>(json['nodes'], 'PaymentLogViewConnection.nodes', (item, itemPath) => item == null ? null : PaymentLogView.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'PaymentLogViewConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class PaymentLogViewDto {
  const PaymentLogViewDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.storeUid,
    required this.storeName,
    required this.portfolioGroupId,
    required this.portfolioItemId,
    required this.projectName,
    required this.groupName,
    required this.quantity,
    required this.comboName,
    required this.paymentTime,
    required this.orderPerson,
    required this.totalAmount,
    required this.discountAmount,
    required this.actualAmount,
    this.orderRemark,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.billNumber,
    required this.billCodes,
    required this.batchId,
    required this.createTime,
    required this.bizDateOnCheckout,
    this.tags,
  });

  final bool isFromPersistentSource;
  final int id;
  final String storeUid;
  final String storeName;
  final int portfolioGroupId;
  final int portfolioItemId;
  final String projectName;
  final String groupName;
  final int quantity;
  final String comboName;
  final DateTime paymentTime;
  final String orderPerson;
  final String totalAmount;
  final String discountAmount;
  final String actualAmount;
  final String? orderRemark;
  final String paymentMethod;
  final PaymentStatusTypeEnum paymentStatus;
  final String billNumber;
  final String billCodes;
  final String batchId;
  final DateTime createTime;
  final String bizDateOnCheckout;
  final String? tags;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'quantity': 'quantity',
    'comboName': 'comboName',
    'paymentTime': 'paymentTime',
    'orderPerson': 'orderPerson',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'orderRemark': 'orderRemark',
    'paymentMethod': 'paymentMethod',
    'paymentStatus': 'paymentStatus',
    'billNumber': 'billNumber',
    'billCodes': 'billCodes',
    'batchId': 'batchId',
    'createTime': 'createTime',
    'bizDateOnCheckout': 'bizDateOnCheckout',
    'tags': 'tags',
  };

  factory PaymentLogViewDto.fromJson(Map<String, dynamic> json) {
    return PaymentLogViewDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PaymentLogViewDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'PaymentLogViewDto.id'),
      storeUid: tkwfDecodeString(json['storeUid'], 'PaymentLogViewDto.storeUid'),
      storeName: tkwfDecodeString(json['storeName'], 'PaymentLogViewDto.storeName'),
      portfolioGroupId: tkwfDecodeInt(json['portfolioGroupId'], 'PaymentLogViewDto.portfolioGroupId'),
      portfolioItemId: tkwfDecodeInt(json['portfolioItemId'], 'PaymentLogViewDto.portfolioItemId'),
      projectName: tkwfDecodeString(json['projectName'], 'PaymentLogViewDto.projectName'),
      groupName: tkwfDecodeString(json['groupName'], 'PaymentLogViewDto.groupName'),
      quantity: tkwfDecodeInt(json['quantity'], 'PaymentLogViewDto.quantity'),
      comboName: tkwfDecodeString(json['comboName'], 'PaymentLogViewDto.comboName'),
      paymentTime: tkwfDecodeDateTime(json['paymentTime'], 'PaymentLogViewDto.paymentTime'),
      orderPerson: tkwfDecodeString(json['orderPerson'], 'PaymentLogViewDto.orderPerson'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogViewDto.totalAmount'),
      discountAmount: tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogViewDto.discountAmount'),
      actualAmount: tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogViewDto.actualAmount'),
      orderRemark: json['orderRemark'] == null ? null : tkwfDecodeString(json['orderRemark'], 'PaymentLogViewDto.orderRemark'),
      paymentMethod: tkwfDecodeString(json['paymentMethod'], 'PaymentLogViewDto.paymentMethod'),
      paymentStatus: PaymentStatusTypeEnum.fromWire(tkwfDecodeString(json['paymentStatus'], 'PaymentLogViewDto.paymentStatus')),
      billNumber: tkwfDecodeString(json['billNumber'], 'PaymentLogViewDto.billNumber'),
      billCodes: tkwfDecodeString(json['billCodes'], 'PaymentLogViewDto.billCodes'),
      batchId: tkwfDecodeString(json['batchId'], 'PaymentLogViewDto.batchId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'PaymentLogViewDto.createTime'),
      bizDateOnCheckout: tkwfDecodeString(json['bizDateOnCheckout'], 'PaymentLogViewDto.bizDateOnCheckout'),
      tags: json['tags'] == null ? null : tkwfDecodeString(json['tags'], 'PaymentLogViewDto.tags'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'storeUid': storeUid,
      'storeName': storeName,
      'portfolioGroupId': portfolioGroupId,
      'portfolioItemId': portfolioItemId,
      'projectName': projectName,
      'groupName': groupName,
      'quantity': quantity,
      'comboName': comboName,
      'paymentTime': tkwfEncodeDateTime(paymentTime),
      'orderPerson': orderPerson,
      'totalAmount': totalAmount,
      'discountAmount': discountAmount,
      'actualAmount': actualAmount,
      if (orderRemark != null) 'orderRemark': orderRemark,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus.toJson(),
      'billNumber': billNumber,
      'billCodes': billCodes,
      'batchId': batchId,
      'createTime': tkwfEncodeDateTime(createTime),
      'bizDateOnCheckout': bizDateOnCheckout,
      if (tags != null) 'tags': tags,
    };
  }
}

class PaymentLogViewEdge {
  const PaymentLogViewEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final PaymentLogView? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory PaymentLogViewEdge.fromJson(Map<String, dynamic> json) {
    return PaymentLogViewEdge(
      cursor: tkwfDecodeString(json['cursor'], 'PaymentLogViewEdge.cursor'),
      node: json['node'] == null ? null : PaymentLogView.fromJson(tkwfDecodeMap(json['node'], 'PaymentLogViewEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class PaymentLogViewFilterInput {
  const PaymentLogViewFilterInput({
    this.and,
    this.or,
    this.id,
    this.storeUid,
    this.storeName,
    this.portfolioGroupId,
    this.portfolioItemId,
    this.projectName,
    this.groupName,
    this.quantity,
    this.comboName,
    this.paymentTime,
    this.orderPerson,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.orderRemark,
    this.paymentMethod,
    this.paymentStatus,
    this.billNumber,
    this.billCodes,
    this.batchId,
    this.createTime,
    this.bizDateOnCheckout,
    this.tags,
    this.isFromPersistentSource,
  });

  final List<PaymentLogViewFilterInput>? and;
  final List<PaymentLogViewFilterInput>? or;
  final LongOperationFilterInput? id;
  final StringOperationFilterInput? storeUid;
  final StringOperationFilterInput? storeName;
  final LongOperationFilterInput? portfolioGroupId;
  final LongOperationFilterInput? portfolioItemId;
  final StringOperationFilterInput? projectName;
  final StringOperationFilterInput? groupName;
  final IntOperationFilterInput? quantity;
  final StringOperationFilterInput? comboName;
  final DateTimeOperationFilterInput? paymentTime;
  final StringOperationFilterInput? orderPerson;
  final DecimalOperationFilterInput? totalAmount;
  final DecimalOperationFilterInput? discountAmount;
  final DecimalOperationFilterInput? actualAmount;
  final StringOperationFilterInput? orderRemark;
  final StringOperationFilterInput? paymentMethod;
  final PaymentStatusTypeEnumOperationFilterInput? paymentStatus;
  final StringOperationFilterInput? billNumber;
  final StringOperationFilterInput? billCodes;
  final StringOperationFilterInput? batchId;
  final DateTimeOperationFilterInput? createTime;
  final LocalDateOperationFilterInput? bizDateOnCheckout;
  final StringOperationFilterInput? tags;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'quantity': 'quantity',
    'comboName': 'comboName',
    'paymentTime': 'paymentTime',
    'orderPerson': 'orderPerson',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'orderRemark': 'orderRemark',
    'paymentMethod': 'paymentMethod',
    'paymentStatus': 'paymentStatus',
    'billNumber': 'billNumber',
    'billCodes': 'billCodes',
    'batchId': 'batchId',
    'createTime': 'createTime',
    'bizDateOnCheckout': 'bizDateOnCheckout',
    'tags': 'tags',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogViewFilterInput.fromJson(Map<String, dynamic> json) {
    return PaymentLogViewFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<PaymentLogViewFilterInput>(json['and'], 'PaymentLogViewFilterInput.and', (item, itemPath) => PaymentLogViewFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<PaymentLogViewFilterInput>(json['or'], 'PaymentLogViewFilterInput.or', (item, itemPath) => PaymentLogViewFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'PaymentLogViewFilterInput.id')),
      storeUid: json['storeUid'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['storeUid'], 'PaymentLogViewFilterInput.storeUid')),
      storeName: json['storeName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['storeName'], 'PaymentLogViewFilterInput.storeName')),
      portfolioGroupId: json['portfolioGroupId'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['portfolioGroupId'], 'PaymentLogViewFilterInput.portfolioGroupId')),
      portfolioItemId: json['portfolioItemId'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['portfolioItemId'], 'PaymentLogViewFilterInput.portfolioItemId')),
      projectName: json['projectName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['projectName'], 'PaymentLogViewFilterInput.projectName')),
      groupName: json['groupName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['groupName'], 'PaymentLogViewFilterInput.groupName')),
      quantity: json['quantity'] == null ? null : IntOperationFilterInput.fromJson(tkwfDecodeMap(json['quantity'], 'PaymentLogViewFilterInput.quantity')),
      comboName: json['comboName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['comboName'], 'PaymentLogViewFilterInput.comboName')),
      paymentTime: json['paymentTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['paymentTime'], 'PaymentLogViewFilterInput.paymentTime')),
      orderPerson: json['orderPerson'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['orderPerson'], 'PaymentLogViewFilterInput.orderPerson')),
      totalAmount: json['totalAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['totalAmount'], 'PaymentLogViewFilterInput.totalAmount')),
      discountAmount: json['discountAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['discountAmount'], 'PaymentLogViewFilterInput.discountAmount')),
      actualAmount: json['actualAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['actualAmount'], 'PaymentLogViewFilterInput.actualAmount')),
      orderRemark: json['orderRemark'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['orderRemark'], 'PaymentLogViewFilterInput.orderRemark')),
      paymentMethod: json['paymentMethod'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['paymentMethod'], 'PaymentLogViewFilterInput.paymentMethod')),
      paymentStatus: json['paymentStatus'] == null ? null : PaymentStatusTypeEnumOperationFilterInput.fromJson(tkwfDecodeMap(json['paymentStatus'], 'PaymentLogViewFilterInput.paymentStatus')),
      billNumber: json['billNumber'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['billNumber'], 'PaymentLogViewFilterInput.billNumber')),
      billCodes: json['billCodes'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['billCodes'], 'PaymentLogViewFilterInput.billCodes')),
      batchId: json['batchId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['batchId'], 'PaymentLogViewFilterInput.batchId')),
      createTime: json['createTime'] == null ? null : DateTimeOperationFilterInput.fromJson(tkwfDecodeMap(json['createTime'], 'PaymentLogViewFilterInput.createTime')),
      bizDateOnCheckout: json['bizDateOnCheckout'] == null ? null : LocalDateOperationFilterInput.fromJson(tkwfDecodeMap(json['bizDateOnCheckout'], 'PaymentLogViewFilterInput.bizDateOnCheckout')),
      tags: json['tags'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['tags'], 'PaymentLogViewFilterInput.tags')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'PaymentLogViewFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (storeUid != null) 'storeUid': storeUid!.toJson(),
      if (storeName != null) 'storeName': storeName!.toJson(),
      if (portfolioGroupId != null) 'portfolioGroupId': portfolioGroupId!.toJson(),
      if (portfolioItemId != null) 'portfolioItemId': portfolioItemId!.toJson(),
      if (projectName != null) 'projectName': projectName!.toJson(),
      if (groupName != null) 'groupName': groupName!.toJson(),
      if (quantity != null) 'quantity': quantity!.toJson(),
      if (comboName != null) 'comboName': comboName!.toJson(),
      if (paymentTime != null) 'paymentTime': paymentTime!.toJson(),
      if (orderPerson != null) 'orderPerson': orderPerson!.toJson(),
      if (totalAmount != null) 'totalAmount': totalAmount!.toJson(),
      if (discountAmount != null) 'discountAmount': discountAmount!.toJson(),
      if (actualAmount != null) 'actualAmount': actualAmount!.toJson(),
      if (orderRemark != null) 'orderRemark': orderRemark!.toJson(),
      if (paymentMethod != null) 'paymentMethod': paymentMethod!.toJson(),
      if (paymentStatus != null) 'paymentStatus': paymentStatus!.toJson(),
      if (billNumber != null) 'billNumber': billNumber!.toJson(),
      if (billCodes != null) 'billCodes': billCodes!.toJson(),
      if (batchId != null) 'batchId': batchId!.toJson(),
      if (createTime != null) 'createTime': createTime!.toJson(),
      if (bizDateOnCheckout != null) 'bizDateOnCheckout': bizDateOnCheckout!.toJson(),
      if (tags != null) 'tags': tags!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class PaymentLogViewMaxFields {
  const PaymentLogViewMaxFields({
    this.id,
    this.portfolioGroupId,
    this.portfolioItemId,
    this.quantity,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
  });

  final String? id;
  final String? portfolioGroupId;
  final String? portfolioItemId;
  final String? quantity;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'quantity': 'quantity',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
  };

  factory PaymentLogViewMaxFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogViewMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogViewMaxFields.id'),
      portfolioGroupId: json['portfolioGroupId'] == null ? null : tkwfDecodeDecimal(json['portfolioGroupId'], 'PaymentLogViewMaxFields.portfolioGroupId'),
      portfolioItemId: json['portfolioItemId'] == null ? null : tkwfDecodeDecimal(json['portfolioItemId'], 'PaymentLogViewMaxFields.portfolioItemId'),
      quantity: json['quantity'] == null ? null : tkwfDecodeDecimal(json['quantity'], 'PaymentLogViewMaxFields.quantity'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogViewMaxFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogViewMaxFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogViewMaxFields.actualAmount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (portfolioGroupId != null) 'portfolioGroupId': portfolioGroupId,
      if (portfolioItemId != null) 'portfolioItemId': portfolioItemId,
      if (quantity != null) 'quantity': quantity,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
    };
  }
}

class PaymentLogViewMinFields {
  const PaymentLogViewMinFields({
    this.id,
    this.portfolioGroupId,
    this.portfolioItemId,
    this.quantity,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
  });

  final String? id;
  final String? portfolioGroupId;
  final String? portfolioItemId;
  final String? quantity;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'quantity': 'quantity',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
  };

  factory PaymentLogViewMinFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogViewMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogViewMinFields.id'),
      portfolioGroupId: json['portfolioGroupId'] == null ? null : tkwfDecodeDecimal(json['portfolioGroupId'], 'PaymentLogViewMinFields.portfolioGroupId'),
      portfolioItemId: json['portfolioItemId'] == null ? null : tkwfDecodeDecimal(json['portfolioItemId'], 'PaymentLogViewMinFields.portfolioItemId'),
      quantity: json['quantity'] == null ? null : tkwfDecodeDecimal(json['quantity'], 'PaymentLogViewMinFields.quantity'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogViewMinFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogViewMinFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogViewMinFields.actualAmount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (portfolioGroupId != null) 'portfolioGroupId': portfolioGroupId,
      if (portfolioItemId != null) 'portfolioItemId': portfolioItemId,
      if (quantity != null) 'quantity': quantity,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
    };
  }
}

class PaymentLogViewSortInput {
  const PaymentLogViewSortInput({
    this.id,
    this.storeUid,
    this.storeName,
    this.portfolioGroupId,
    this.portfolioItemId,
    this.projectName,
    this.groupName,
    this.quantity,
    this.comboName,
    this.paymentTime,
    this.orderPerson,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
    this.orderRemark,
    this.paymentMethod,
    this.paymentStatus,
    this.billNumber,
    this.billCodes,
    this.batchId,
    this.createTime,
    this.bizDateOnCheckout,
    this.tags,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? storeUid;
  final SortEnumType? storeName;
  final SortEnumType? portfolioGroupId;
  final SortEnumType? portfolioItemId;
  final SortEnumType? projectName;
  final SortEnumType? groupName;
  final SortEnumType? quantity;
  final SortEnumType? comboName;
  final SortEnumType? paymentTime;
  final SortEnumType? orderPerson;
  final SortEnumType? totalAmount;
  final SortEnumType? discountAmount;
  final SortEnumType? actualAmount;
  final SortEnumType? orderRemark;
  final SortEnumType? paymentMethod;
  final SortEnumType? paymentStatus;
  final SortEnumType? billNumber;
  final SortEnumType? billCodes;
  final SortEnumType? batchId;
  final SortEnumType? createTime;
  final SortEnumType? bizDateOnCheckout;
  final SortEnumType? tags;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'projectName': 'projectName',
    'groupName': 'groupName',
    'quantity': 'quantity',
    'comboName': 'comboName',
    'paymentTime': 'paymentTime',
    'orderPerson': 'orderPerson',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
    'orderRemark': 'orderRemark',
    'paymentMethod': 'paymentMethod',
    'paymentStatus': 'paymentStatus',
    'billNumber': 'billNumber',
    'billCodes': 'billCodes',
    'batchId': 'batchId',
    'createTime': 'createTime',
    'bizDateOnCheckout': 'bizDateOnCheckout',
    'tags': 'tags',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PaymentLogViewSortInput.fromJson(Map<String, dynamic> json) {
    return PaymentLogViewSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'PaymentLogViewSortInput.id')),
      storeUid: json['storeUid'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['storeUid'], 'PaymentLogViewSortInput.storeUid')),
      storeName: json['storeName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['storeName'], 'PaymentLogViewSortInput.storeName')),
      portfolioGroupId: json['portfolioGroupId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['portfolioGroupId'], 'PaymentLogViewSortInput.portfolioGroupId')),
      portfolioItemId: json['portfolioItemId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['portfolioItemId'], 'PaymentLogViewSortInput.portfolioItemId')),
      projectName: json['projectName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['projectName'], 'PaymentLogViewSortInput.projectName')),
      groupName: json['groupName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['groupName'], 'PaymentLogViewSortInput.groupName')),
      quantity: json['quantity'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['quantity'], 'PaymentLogViewSortInput.quantity')),
      comboName: json['comboName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['comboName'], 'PaymentLogViewSortInput.comboName')),
      paymentTime: json['paymentTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['paymentTime'], 'PaymentLogViewSortInput.paymentTime')),
      orderPerson: json['orderPerson'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['orderPerson'], 'PaymentLogViewSortInput.orderPerson')),
      totalAmount: json['totalAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['totalAmount'], 'PaymentLogViewSortInput.totalAmount')),
      discountAmount: json['discountAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['discountAmount'], 'PaymentLogViewSortInput.discountAmount')),
      actualAmount: json['actualAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['actualAmount'], 'PaymentLogViewSortInput.actualAmount')),
      orderRemark: json['orderRemark'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['orderRemark'], 'PaymentLogViewSortInput.orderRemark')),
      paymentMethod: json['paymentMethod'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['paymentMethod'], 'PaymentLogViewSortInput.paymentMethod')),
      paymentStatus: json['paymentStatus'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['paymentStatus'], 'PaymentLogViewSortInput.paymentStatus')),
      billNumber: json['billNumber'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['billNumber'], 'PaymentLogViewSortInput.billNumber')),
      billCodes: json['billCodes'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['billCodes'], 'PaymentLogViewSortInput.billCodes')),
      batchId: json['batchId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['batchId'], 'PaymentLogViewSortInput.batchId')),
      createTime: json['createTime'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['createTime'], 'PaymentLogViewSortInput.createTime')),
      bizDateOnCheckout: json['bizDateOnCheckout'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['bizDateOnCheckout'], 'PaymentLogViewSortInput.bizDateOnCheckout')),
      tags: json['tags'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['tags'], 'PaymentLogViewSortInput.tags')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'PaymentLogViewSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (storeUid != null) 'storeUid': storeUid!.toJson(),
      if (storeName != null) 'storeName': storeName!.toJson(),
      if (portfolioGroupId != null) 'portfolioGroupId': portfolioGroupId!.toJson(),
      if (portfolioItemId != null) 'portfolioItemId': portfolioItemId!.toJson(),
      if (projectName != null) 'projectName': projectName!.toJson(),
      if (groupName != null) 'groupName': groupName!.toJson(),
      if (quantity != null) 'quantity': quantity!.toJson(),
      if (comboName != null) 'comboName': comboName!.toJson(),
      if (paymentTime != null) 'paymentTime': paymentTime!.toJson(),
      if (orderPerson != null) 'orderPerson': orderPerson!.toJson(),
      if (totalAmount != null) 'totalAmount': totalAmount!.toJson(),
      if (discountAmount != null) 'discountAmount': discountAmount!.toJson(),
      if (actualAmount != null) 'actualAmount': actualAmount!.toJson(),
      if (orderRemark != null) 'orderRemark': orderRemark!.toJson(),
      if (paymentMethod != null) 'paymentMethod': paymentMethod!.toJson(),
      if (paymentStatus != null) 'paymentStatus': paymentStatus!.toJson(),
      if (billNumber != null) 'billNumber': billNumber!.toJson(),
      if (billCodes != null) 'billCodes': billCodes!.toJson(),
      if (batchId != null) 'batchId': batchId!.toJson(),
      if (createTime != null) 'createTime': createTime!.toJson(),
      if (bizDateOnCheckout != null) 'bizDateOnCheckout': bizDateOnCheckout!.toJson(),
      if (tags != null) 'tags': tags!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class PaymentLogViewSumFields {
  const PaymentLogViewSumFields({
    this.id,
    this.portfolioGroupId,
    this.portfolioItemId,
    this.quantity,
    this.totalAmount,
    this.discountAmount,
    this.actualAmount,
  });

  final String? id;
  final String? portfolioGroupId;
  final String? portfolioItemId;
  final String? quantity;
  final String? totalAmount;
  final String? discountAmount;
  final String? actualAmount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'portfolioGroupId': 'portfolioGroupId',
    'portfolioItemId': 'portfolioItemId',
    'quantity': 'quantity',
    'totalAmount': 'totalAmount',
    'discountAmount': 'discountAmount',
    'actualAmount': 'actualAmount',
  };

  factory PaymentLogViewSumFields.fromJson(Map<String, dynamic> json) {
    return PaymentLogViewSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'PaymentLogViewSumFields.id'),
      portfolioGroupId: json['portfolioGroupId'] == null ? null : tkwfDecodeDecimal(json['portfolioGroupId'], 'PaymentLogViewSumFields.portfolioGroupId'),
      portfolioItemId: json['portfolioItemId'] == null ? null : tkwfDecodeDecimal(json['portfolioItemId'], 'PaymentLogViewSumFields.portfolioItemId'),
      quantity: json['quantity'] == null ? null : tkwfDecodeDecimal(json['quantity'], 'PaymentLogViewSumFields.quantity'),
      totalAmount: json['totalAmount'] == null ? null : tkwfDecodeDecimal(json['totalAmount'], 'PaymentLogViewSumFields.totalAmount'),
      discountAmount: json['discountAmount'] == null ? null : tkwfDecodeDecimal(json['discountAmount'], 'PaymentLogViewSumFields.discountAmount'),
      actualAmount: json['actualAmount'] == null ? null : tkwfDecodeDecimal(json['actualAmount'], 'PaymentLogViewSumFields.actualAmount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (portfolioGroupId != null) 'portfolioGroupId': portfolioGroupId,
      if (portfolioItemId != null) 'portfolioItemId': portfolioItemId,
      if (quantity != null) 'quantity': quantity,
      if (totalAmount != null) 'totalAmount': totalAmount,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (actualAmount != null) 'actualAmount': actualAmount,
    };
  }
}

class PaymentMethodDistDto {
  const PaymentMethodDistDto({
    required this.paymentMethod,
    required this.totalAmount,
    required this.count,
    required this.percentage,
  });

  final String paymentMethod;
  final String totalAmount;
  final int count;
  final double percentage;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'paymentMethod': 'paymentMethod',
    'totalAmount': 'totalAmount',
    'count': 'count',
    'percentage': 'percentage',
  };

  factory PaymentMethodDistDto.fromJson(Map<String, dynamic> json) {
    return PaymentMethodDistDto(
      paymentMethod: tkwfDecodeString(json['paymentMethod'], 'PaymentMethodDistDto.paymentMethod'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'PaymentMethodDistDto.totalAmount'),
      count: tkwfDecodeInt(json['count'], 'PaymentMethodDistDto.count'),
      percentage: tkwfDecodeDouble(json['percentage'], 'PaymentMethodDistDto.percentage'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'paymentMethod': paymentMethod,
      'totalAmount': totalAmount,
      'count': count,
      'percentage': percentage,
    };
  }
}

class PaymentMethodDistResponseDto {
  const PaymentMethodDistResponseDto({
    required this.items,
  });

  final List<PaymentMethodDistDto> items;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
  };

  factory PaymentMethodDistResponseDto.fromJson(Map<String, dynamic> json) {
    return PaymentMethodDistResponseDto(
      items: tkwfDecodeListOf<PaymentMethodDistDto>(json['items'], 'PaymentMethodDistResponseDto.items', (item, itemPath) => PaymentMethodDistDto.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
    };
  }
}

class PaymentMethodsLog {
  const PaymentMethodsLog({
    required this.paidByMeituan,
    required this.paidByDouyin,
    required this.paidByCash,
    required this.paidByPOS,
    required this.paidByCard,
    required this.paidByAlipay,
    required this.paidByOther,
    required this.paidByCoupon,
    required this.originalPaymentMethod,
    required this.priceBalanced,
    required this.marketingFee,
    required this.paidByCardName,
  });

  final String paidByMeituan;
  final String paidByDouyin;
  final String paidByCash;
  final String paidByPOS;
  final String paidByCard;
  final String paidByAlipay;
  final String paidByOther;
  final String paidByCoupon;
  final String originalPaymentMethod;
  final String priceBalanced;
  final String marketingFee;
  final String paidByCardName;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'paidByMeituan': 'paidByMeituan',
    'paidByDouyin': 'paidByDouyin',
    'paidByCash': 'paidByCash',
    'paidByPOS': 'paidByPOS',
    'paidByCard': 'paidByCard',
    'paidByAlipay': 'paidByAlipay',
    'paidByOther': 'paidByOther',
    'paidByCoupon': 'paidByCoupon',
    'originalPaymentMethod': 'originalPaymentMethod',
    'priceBalanced': 'priceBalanced',
    'marketingFee': 'marketingFee',
    'paidByCardName': 'paidByCardName',
  };

  factory PaymentMethodsLog.fromJson(Map<String, dynamic> json) {
    return PaymentMethodsLog(
      paidByMeituan: tkwfDecodeDecimal(json['paidByMeituan'], 'PaymentMethodsLog.paidByMeituan'),
      paidByDouyin: tkwfDecodeDecimal(json['paidByDouyin'], 'PaymentMethodsLog.paidByDouyin'),
      paidByCash: tkwfDecodeDecimal(json['paidByCash'], 'PaymentMethodsLog.paidByCash'),
      paidByPOS: tkwfDecodeDecimal(json['paidByPOS'], 'PaymentMethodsLog.paidByPOS'),
      paidByCard: tkwfDecodeDecimal(json['paidByCard'], 'PaymentMethodsLog.paidByCard'),
      paidByAlipay: tkwfDecodeDecimal(json['paidByAlipay'], 'PaymentMethodsLog.paidByAlipay'),
      paidByOther: tkwfDecodeDecimal(json['paidByOther'], 'PaymentMethodsLog.paidByOther'),
      paidByCoupon: tkwfDecodeDecimal(json['paidByCoupon'], 'PaymentMethodsLog.paidByCoupon'),
      originalPaymentMethod: tkwfDecodeString(json['originalPaymentMethod'], 'PaymentMethodsLog.originalPaymentMethod'),
      priceBalanced: tkwfDecodeDecimal(json['priceBalanced'], 'PaymentMethodsLog.priceBalanced'),
      marketingFee: tkwfDecodeDecimal(json['marketingFee'], 'PaymentMethodsLog.marketingFee'),
      paidByCardName: tkwfDecodeString(json['paidByCardName'], 'PaymentMethodsLog.paidByCardName'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'paidByMeituan': paidByMeituan,
      'paidByDouyin': paidByDouyin,
      'paidByCash': paidByCash,
      'paidByPOS': paidByPOS,
      'paidByCard': paidByCard,
      'paidByAlipay': paidByAlipay,
      'paidByOther': paidByOther,
      'paidByCoupon': paidByCoupon,
      'originalPaymentMethod': originalPaymentMethod,
      'priceBalanced': priceBalanced,
      'marketingFee': marketingFee,
      'paidByCardName': paidByCardName,
    };
  }
}

class PaymentMethodsLogInput {
  const PaymentMethodsLogInput({
    required this.paidByMeituan,
    required this.paidByDouyin,
    required this.paidByCash,
    required this.paidByPOS,
    required this.paidByCard,
    required this.paidByAlipay,
    required this.paidByOther,
    required this.paidByCoupon,
    required this.originalPaymentMethod,
    required this.priceBalanced,
    required this.marketingFee,
    required this.paidByCardName,
  });

  final String paidByMeituan;
  final String paidByDouyin;
  final String paidByCash;
  final String paidByPOS;
  final String paidByCard;
  final String paidByAlipay;
  final String paidByOther;
  final String paidByCoupon;
  final String originalPaymentMethod;
  final String priceBalanced;
  final String marketingFee;
  final String paidByCardName;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'paidByMeituan': 'paidByMeituan',
    'paidByDouyin': 'paidByDouyin',
    'paidByCash': 'paidByCash',
    'paidByPOS': 'paidByPOS',
    'paidByCard': 'paidByCard',
    'paidByAlipay': 'paidByAlipay',
    'paidByOther': 'paidByOther',
    'paidByCoupon': 'paidByCoupon',
    'originalPaymentMethod': 'originalPaymentMethod',
    'priceBalanced': 'priceBalanced',
    'marketingFee': 'marketingFee',
    'paidByCardName': 'paidByCardName',
  };

  factory PaymentMethodsLogInput.fromJson(Map<String, dynamic> json) {
    return PaymentMethodsLogInput(
      paidByMeituan: tkwfDecodeDecimal(json['paidByMeituan'], 'PaymentMethodsLogInput.paidByMeituan'),
      paidByDouyin: tkwfDecodeDecimal(json['paidByDouyin'], 'PaymentMethodsLogInput.paidByDouyin'),
      paidByCash: tkwfDecodeDecimal(json['paidByCash'], 'PaymentMethodsLogInput.paidByCash'),
      paidByPOS: tkwfDecodeDecimal(json['paidByPOS'], 'PaymentMethodsLogInput.paidByPOS'),
      paidByCard: tkwfDecodeDecimal(json['paidByCard'], 'PaymentMethodsLogInput.paidByCard'),
      paidByAlipay: tkwfDecodeDecimal(json['paidByAlipay'], 'PaymentMethodsLogInput.paidByAlipay'),
      paidByOther: tkwfDecodeDecimal(json['paidByOther'], 'PaymentMethodsLogInput.paidByOther'),
      paidByCoupon: tkwfDecodeDecimal(json['paidByCoupon'], 'PaymentMethodsLogInput.paidByCoupon'),
      originalPaymentMethod: tkwfDecodeString(json['originalPaymentMethod'], 'PaymentMethodsLogInput.originalPaymentMethod'),
      priceBalanced: tkwfDecodeDecimal(json['priceBalanced'], 'PaymentMethodsLogInput.priceBalanced'),
      marketingFee: tkwfDecodeDecimal(json['marketingFee'], 'PaymentMethodsLogInput.marketingFee'),
      paidByCardName: tkwfDecodeString(json['paidByCardName'], 'PaymentMethodsLogInput.paidByCardName'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'paidByMeituan': paidByMeituan,
      'paidByDouyin': paidByDouyin,
      'paidByCash': paidByCash,
      'paidByPOS': paidByPOS,
      'paidByCard': paidByCard,
      'paidByAlipay': paidByAlipay,
      'paidByOther': paidByOther,
      'paidByCoupon': paidByCoupon,
      'originalPaymentMethod': originalPaymentMethod,
      'priceBalanced': priceBalanced,
      'marketingFee': marketingFee,
      'paidByCardName': paidByCardName,
    };
  }
}

class PaymentStatisticsModel {
  const PaymentStatisticsModel({
    required this.dimension,
    required this.tagName,
    required this.totalAmount,
    required this.orderCount,
    required this.priority,
  });

  final String dimension;
  final String tagName;
  final String totalAmount;
  final int orderCount;
  final int priority;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'dimension': 'dimension',
    'tagName': 'tagName',
    'totalAmount': 'totalAmount',
    'orderCount': 'orderCount',
    'priority': 'priority',
  };

  factory PaymentStatisticsModel.fromJson(Map<String, dynamic> json) {
    return PaymentStatisticsModel(
      dimension: tkwfDecodeString(json['dimension'], 'PaymentStatisticsModel.dimension'),
      tagName: tkwfDecodeString(json['tagName'], 'PaymentStatisticsModel.tagName'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'PaymentStatisticsModel.totalAmount'),
      orderCount: tkwfDecodeInt(json['orderCount'], 'PaymentStatisticsModel.orderCount'),
      priority: tkwfDecodeInt(json['priority'], 'PaymentStatisticsModel.priority'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'dimension': dimension,
      'tagName': tagName,
      'totalAmount': totalAmount,
      'orderCount': orderCount,
      'priority': priority,
    };
  }
}

class PaymentStatusTypeEnumOperationFilterInput {
  const PaymentStatusTypeEnumOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
  });

  final PaymentStatusTypeEnum? eq;
  final PaymentStatusTypeEnum? neq;
  final List<PaymentStatusTypeEnum>? in_;
  final List<PaymentStatusTypeEnum>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
  };

  factory PaymentStatusTypeEnumOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return PaymentStatusTypeEnumOperationFilterInput(
      eq: json['eq'] == null ? null : PaymentStatusTypeEnum.fromWire(tkwfDecodeString(json['eq'], 'PaymentStatusTypeEnumOperationFilterInput.eq')),
      neq: json['neq'] == null ? null : PaymentStatusTypeEnum.fromWire(tkwfDecodeString(json['neq'], 'PaymentStatusTypeEnumOperationFilterInput.neq')),
      in_: json['in'] == null ? null : tkwfDecodeListOf<PaymentStatusTypeEnum>(json['in'], 'PaymentStatusTypeEnumOperationFilterInput.in', (item, itemPath) => PaymentStatusTypeEnum.fromWire(tkwfDecodeString(item, itemPath))),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<PaymentStatusTypeEnum>(json['nin'], 'PaymentStatusTypeEnumOperationFilterInput.nin', (item, itemPath) => PaymentStatusTypeEnum.fromWire(tkwfDecodeString(item, itemPath))),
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

class PaymentTrendDto {
  const PaymentTrendDto({
    required this.label,
    required this.totalAmount,
    required this.actualAmount,
    required this.count,
  });

  final String label;
  final String totalAmount;
  final String actualAmount;
  final int count;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'label': 'label',
    'totalAmount': 'totalAmount',
    'actualAmount': 'actualAmount',
    'count': 'count',
  };

  factory PaymentTrendDto.fromJson(Map<String, dynamic> json) {
    return PaymentTrendDto(
      label: tkwfDecodeString(json['label'], 'PaymentTrendDto.label'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'PaymentTrendDto.totalAmount'),
      actualAmount: tkwfDecodeDecimal(json['actualAmount'], 'PaymentTrendDto.actualAmount'),
      count: tkwfDecodeInt(json['count'], 'PaymentTrendDto.count'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'label': label,
      'totalAmount': totalAmount,
      'actualAmount': actualAmount,
      'count': count,
    };
  }
}

class PaymentTrendResponseDto {
  const PaymentTrendResponseDto({
    required this.items,
  });

  final List<PaymentTrendDto> items;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
  };

  factory PaymentTrendResponseDto.fromJson(Map<String, dynamic> json) {
    return PaymentTrendResponseDto(
      items: tkwfDecodeListOf<PaymentTrendDto>(json['items'], 'PaymentTrendResponseDto.items', (item, itemPath) => PaymentTrendDto.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
    };
  }
}

class PermissionGrantEntityDto {
  const PermissionGrantEntityDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.permissionName,
    required this.providerName,
    required this.providerKey,
    required this.isGranted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String permissionName;
  final String providerName;
  final String providerKey;
  final bool isGranted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'permissionName': 'permissionName',
    'providerName': 'providerName',
    'providerKey': 'providerKey',
    'isGranted': 'isGranted',
  };

  factory PermissionGrantEntityDto.fromJson(Map<String, dynamic> json) {
    return PermissionGrantEntityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PermissionGrantEntityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'PermissionGrantEntityDto.id'),
      permissionName: tkwfDecodeString(json['permissionName'], 'PermissionGrantEntityDto.permissionName'),
      providerName: tkwfDecodeString(json['providerName'], 'PermissionGrantEntityDto.providerName'),
      providerKey: tkwfDecodeString(json['providerKey'], 'PermissionGrantEntityDto.providerKey'),
      isGranted: tkwfDecodeBool(json['isGranted'], 'PermissionGrantEntityDto.isGranted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'permissionName': permissionName,
      'providerName': providerName,
      'providerKey': providerKey,
      'isGranted': isGranted,
    };
  }
}

class PortfolioGroupInfo {
  const PortfolioGroupInfo({
    required this.id,
    required this.name,
    required this.order,
    required this.backColor,
    required this.fontColor,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
    this.items,
    this.nameMappings,
    required this.isFromPersistentSource,
  });

  final int id;
  final String name;
  final int order;
  final String backColor;
  final String fontColor;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;
  final List<PortfolioItemInfo>? items;
  final List<PortfolioItemNameMapping>? nameMappings;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'name': 'name',
    'order': 'order',
    'backColor': 'backColor',
    'fontColor': 'fontColor',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'items': 'items',
    'nameMappings': 'nameMappings',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PortfolioGroupInfo.fromJson(Map<String, dynamic> json) {
    return PortfolioGroupInfo(
      id: tkwfDecodeInt(json['id'], 'PortfolioGroupInfo.id'),
      name: tkwfDecodeString(json['name'], 'PortfolioGroupInfo.name'),
      order: tkwfDecodeInt(json['order'], 'PortfolioGroupInfo.order'),
      backColor: tkwfDecodeString(json['backColor'], 'PortfolioGroupInfo.backColor'),
      fontColor: tkwfDecodeString(json['fontColor'], 'PortfolioGroupInfo.fontColor'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'PortfolioGroupInfo.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'PortfolioGroupInfo.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'PortfolioGroupInfo.isDeleted'),
      items: json['items'] == null ? null : tkwfDecodeListOf<PortfolioItemInfo>(json['items'], 'PortfolioGroupInfo.items', (item, itemPath) => PortfolioItemInfo.fromJson(tkwfDecodeMap(item, itemPath))),
      nameMappings: json['nameMappings'] == null ? null : tkwfDecodeListOf<PortfolioItemNameMapping>(json['nameMappings'], 'PortfolioGroupInfo.nameMappings', (item, itemPath) => PortfolioItemNameMapping.fromJson(tkwfDecodeMap(item, itemPath))),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PortfolioGroupInfo.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'order': order,
      'backColor': backColor,
      'fontColor': fontColor,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
      if (items != null) 'items': items!.map((e) => e.toJson()).toList(),
      if (nameMappings != null) 'nameMappings': nameMappings!.map((e) => e.toJson()).toList(),
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class PortfolioGroupInfoDto {
  const PortfolioGroupInfoDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.name,
    required this.order,
    required this.backColor,
    required this.fontColor,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String name;
  final int order;
  final String backColor;
  final String fontColor;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'name': 'name',
    'order': 'order',
    'backColor': 'backColor',
    'fontColor': 'fontColor',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory PortfolioGroupInfoDto.fromJson(Map<String, dynamic> json) {
    return PortfolioGroupInfoDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PortfolioGroupInfoDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'PortfolioGroupInfoDto.id'),
      name: tkwfDecodeString(json['name'], 'PortfolioGroupInfoDto.name'),
      order: tkwfDecodeInt(json['order'], 'PortfolioGroupInfoDto.order'),
      backColor: tkwfDecodeString(json['backColor'], 'PortfolioGroupInfoDto.backColor'),
      fontColor: tkwfDecodeString(json['fontColor'], 'PortfolioGroupInfoDto.fontColor'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'PortfolioGroupInfoDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'PortfolioGroupInfoDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'PortfolioGroupInfoDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'name': name,
      'order': order,
      'backColor': backColor,
      'fontColor': fontColor,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class PortfolioGroupInfoInput {
  const PortfolioGroupInfoInput({
    required this.id,
    required this.name,
    required this.order,
    required this.backColor,
    required this.fontColor,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
    this.items,
    this.nameMappings,
    required this.isFromPersistentSource,
  });

  final int id;
  final String name;
  final int order;
  final String backColor;
  final String fontColor;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;
  final List<PortfolioItemInfoInput>? items;
  final List<PortfolioItemNameMappingInput>? nameMappings;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'name': 'name',
    'order': 'order',
    'backColor': 'backColor',
    'fontColor': 'fontColor',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'items': 'items',
    'nameMappings': 'nameMappings',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PortfolioGroupInfoInput.fromJson(Map<String, dynamic> json) {
    return PortfolioGroupInfoInput(
      id: tkwfDecodeInt(json['id'], 'PortfolioGroupInfoInput.id'),
      name: tkwfDecodeString(json['name'], 'PortfolioGroupInfoInput.name'),
      order: tkwfDecodeInt(json['order'], 'PortfolioGroupInfoInput.order'),
      backColor: tkwfDecodeString(json['backColor'], 'PortfolioGroupInfoInput.backColor'),
      fontColor: tkwfDecodeString(json['fontColor'], 'PortfolioGroupInfoInput.fontColor'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'PortfolioGroupInfoInput.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'PortfolioGroupInfoInput.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'PortfolioGroupInfoInput.isDeleted'),
      items: json['items'] == null ? null : tkwfDecodeListOf<PortfolioItemInfoInput>(json['items'], 'PortfolioGroupInfoInput.items', (item, itemPath) => PortfolioItemInfoInput.fromJson(tkwfDecodeMap(item, itemPath))),
      nameMappings: json['nameMappings'] == null ? null : tkwfDecodeListOf<PortfolioItemNameMappingInput>(json['nameMappings'], 'PortfolioGroupInfoInput.nameMappings', (item, itemPath) => PortfolioItemNameMappingInput.fromJson(tkwfDecodeMap(item, itemPath))),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PortfolioGroupInfoInput.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'order': order,
      'backColor': backColor,
      'fontColor': fontColor,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
      if (items != null) 'items': items!.map((e) => e.toJson()).toList(),
      if (nameMappings != null) 'nameMappings': nameMappings!.map((e) => e.toJson()).toList(),
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class PortfolioItemInfo {
  const PortfolioItemInfo({
    required this.id,
    required this.name,
    required this.groupId,
    required this.createTime,
    this.createBy,
    required this.updateTime,
    this.updateBy,
    required this.order,
    required this.isService,
    required this.createdTime,
    this.createdBy,
    required this.updatedTime,
    this.updatedBy,
    required this.isDeleted,
    required this.tags,
    this.group,
    this.nameMappings,
    this.paymentLogs,
    required this.tagHits,
    required this.isFromPersistentSource,
  });

  final int id;
  final String name;
  final int groupId;
  final DateTime createTime;
  final String? createBy;
  final DateTime updateTime;
  final String? updateBy;
  final int order;
  final bool isService;
  final DateTime createdTime;
  final String? createdBy;
  final DateTime updatedTime;
  final String? updatedBy;
  final bool isDeleted;
  final String tags;
  final PortfolioGroupInfo? group;
  final List<PortfolioItemNameMapping>? nameMappings;
  final List<PaymentLog>? paymentLogs;
  final List<TagHit> tagHits;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'name': 'name',
    'groupId': 'groupId',
    'createTime': 'createTime',
    'createBy': 'createBy',
    'updateTime': 'updateTime',
    'updateBy': 'updateBy',
    'order': 'order',
    'isService': 'isService',
    'createdTime': 'createdTime',
    'createdBy': 'createdBy',
    'updatedTime': 'updatedTime',
    'updatedBy': 'updatedBy',
    'isDeleted': 'isDeleted',
    'tags': 'tags',
    'group': 'group',
    'nameMappings': 'nameMappings',
    'paymentLogs': 'paymentLogs',
    'tagHits': 'tagHits',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PortfolioItemInfo.fromJson(Map<String, dynamic> json) {
    return PortfolioItemInfo(
      id: tkwfDecodeInt(json['id'], 'PortfolioItemInfo.id'),
      name: tkwfDecodeString(json['name'], 'PortfolioItemInfo.name'),
      groupId: tkwfDecodeInt(json['groupId'], 'PortfolioItemInfo.groupId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'PortfolioItemInfo.createTime'),
      createBy: json['createBy'] == null ? null : tkwfDecodeString(json['createBy'], 'PortfolioItemInfo.createBy'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'PortfolioItemInfo.updateTime'),
      updateBy: json['updateBy'] == null ? null : tkwfDecodeString(json['updateBy'], 'PortfolioItemInfo.updateBy'),
      order: tkwfDecodeInt(json['order'], 'PortfolioItemInfo.order'),
      isService: tkwfDecodeBool(json['isService'], 'PortfolioItemInfo.isService'),
      createdTime: tkwfDecodeDateTime(json['createdTime'], 'PortfolioItemInfo.createdTime'),
      createdBy: json['createdBy'] == null ? null : tkwfDecodeString(json['createdBy'], 'PortfolioItemInfo.createdBy'),
      updatedTime: tkwfDecodeDateTime(json['updatedTime'], 'PortfolioItemInfo.updatedTime'),
      updatedBy: json['updatedBy'] == null ? null : tkwfDecodeString(json['updatedBy'], 'PortfolioItemInfo.updatedBy'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'PortfolioItemInfo.isDeleted'),
      tags: tkwfDecodeString(json['tags'], 'PortfolioItemInfo.tags'),
      group: json['group'] == null ? null : PortfolioGroupInfo.fromJson(tkwfDecodeMap(json['group'], 'PortfolioItemInfo.group')),
      nameMappings: json['nameMappings'] == null ? null : tkwfDecodeListOf<PortfolioItemNameMapping>(json['nameMappings'], 'PortfolioItemInfo.nameMappings', (item, itemPath) => PortfolioItemNameMapping.fromJson(tkwfDecodeMap(item, itemPath))),
      paymentLogs: json['paymentLogs'] == null ? null : tkwfDecodeListOf<PaymentLog>(json['paymentLogs'], 'PortfolioItemInfo.paymentLogs', (item, itemPath) => PaymentLog.fromJson(tkwfDecodeMap(item, itemPath))),
      tagHits: tkwfDecodeListOf<TagHit>(json['tagHits'], 'PortfolioItemInfo.tagHits', (item, itemPath) => TagHit.fromJson(tkwfDecodeMap(item, itemPath))),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PortfolioItemInfo.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'groupId': groupId,
      'createTime': tkwfEncodeDateTime(createTime),
      if (createBy != null) 'createBy': createBy,
      'updateTime': tkwfEncodeDateTime(updateTime),
      if (updateBy != null) 'updateBy': updateBy,
      'order': order,
      'isService': isService,
      'createdTime': tkwfEncodeDateTime(createdTime),
      if (createdBy != null) 'createdBy': createdBy,
      'updatedTime': tkwfEncodeDateTime(updatedTime),
      if (updatedBy != null) 'updatedBy': updatedBy,
      'isDeleted': isDeleted,
      'tags': tags,
      if (group != null) 'group': group!.toJson(),
      if (nameMappings != null) 'nameMappings': nameMappings!.map((e) => e.toJson()).toList(),
      if (paymentLogs != null) 'paymentLogs': paymentLogs!.map((e) => e.toJson()).toList(),
      'tagHits': tagHits.map((e) => e.toJson()).toList(),
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class PortfolioItemInfoDto {
  const PortfolioItemInfoDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.name,
    required this.groupId,
    required this.createTime,
    this.createBy,
    required this.updateTime,
    this.updateBy,
    required this.order,
    required this.isService,
    required this.createdTime,
    this.createdBy,
    required this.updatedTime,
    this.updatedBy,
    required this.isDeleted,
    required this.tags,
  });

  final bool isFromPersistentSource;
  final int id;
  final String name;
  final int groupId;
  final DateTime createTime;
  final String? createBy;
  final DateTime updateTime;
  final String? updateBy;
  final int order;
  final bool isService;
  final DateTime createdTime;
  final String? createdBy;
  final DateTime updatedTime;
  final String? updatedBy;
  final bool isDeleted;
  final String tags;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'name': 'name',
    'groupId': 'groupId',
    'createTime': 'createTime',
    'createBy': 'createBy',
    'updateTime': 'updateTime',
    'updateBy': 'updateBy',
    'order': 'order',
    'isService': 'isService',
    'createdTime': 'createdTime',
    'createdBy': 'createdBy',
    'updatedTime': 'updatedTime',
    'updatedBy': 'updatedBy',
    'isDeleted': 'isDeleted',
    'tags': 'tags',
  };

  factory PortfolioItemInfoDto.fromJson(Map<String, dynamic> json) {
    return PortfolioItemInfoDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PortfolioItemInfoDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'PortfolioItemInfoDto.id'),
      name: tkwfDecodeString(json['name'], 'PortfolioItemInfoDto.name'),
      groupId: tkwfDecodeInt(json['groupId'], 'PortfolioItemInfoDto.groupId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'PortfolioItemInfoDto.createTime'),
      createBy: json['createBy'] == null ? null : tkwfDecodeString(json['createBy'], 'PortfolioItemInfoDto.createBy'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'PortfolioItemInfoDto.updateTime'),
      updateBy: json['updateBy'] == null ? null : tkwfDecodeString(json['updateBy'], 'PortfolioItemInfoDto.updateBy'),
      order: tkwfDecodeInt(json['order'], 'PortfolioItemInfoDto.order'),
      isService: tkwfDecodeBool(json['isService'], 'PortfolioItemInfoDto.isService'),
      createdTime: tkwfDecodeDateTime(json['createdTime'], 'PortfolioItemInfoDto.createdTime'),
      createdBy: json['createdBy'] == null ? null : tkwfDecodeString(json['createdBy'], 'PortfolioItemInfoDto.createdBy'),
      updatedTime: tkwfDecodeDateTime(json['updatedTime'], 'PortfolioItemInfoDto.updatedTime'),
      updatedBy: json['updatedBy'] == null ? null : tkwfDecodeString(json['updatedBy'], 'PortfolioItemInfoDto.updatedBy'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'PortfolioItemInfoDto.isDeleted'),
      tags: tkwfDecodeString(json['tags'], 'PortfolioItemInfoDto.tags'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'name': name,
      'groupId': groupId,
      'createTime': tkwfEncodeDateTime(createTime),
      if (createBy != null) 'createBy': createBy,
      'updateTime': tkwfEncodeDateTime(updateTime),
      if (updateBy != null) 'updateBy': updateBy,
      'order': order,
      'isService': isService,
      'createdTime': tkwfEncodeDateTime(createdTime),
      if (createdBy != null) 'createdBy': createdBy,
      'updatedTime': tkwfEncodeDateTime(updatedTime),
      if (updatedBy != null) 'updatedBy': updatedBy,
      'isDeleted': isDeleted,
      'tags': tags,
    };
  }
}

class PortfolioItemInfoInput {
  const PortfolioItemInfoInput({
    required this.id,
    required this.name,
    required this.groupId,
    required this.createTime,
    this.createBy,
    required this.updateTime,
    this.updateBy,
    required this.order,
    required this.isService,
    required this.createdTime,
    this.createdBy,
    required this.updatedTime,
    this.updatedBy,
    required this.isDeleted,
    required this.tags,
    this.group,
    this.nameMappings,
    this.paymentLogs,
    required this.isFromPersistentSource,
  });

  final int id;
  final String name;
  final int groupId;
  final DateTime createTime;
  final String? createBy;
  final DateTime updateTime;
  final String? updateBy;
  final int order;
  final bool isService;
  final DateTime createdTime;
  final String? createdBy;
  final DateTime updatedTime;
  final String? updatedBy;
  final bool isDeleted;
  final String tags;
  final PortfolioGroupInfoInput? group;
  final List<PortfolioItemNameMappingInput>? nameMappings;
  final List<PaymentLogInput>? paymentLogs;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'name': 'name',
    'groupId': 'groupId',
    'createTime': 'createTime',
    'createBy': 'createBy',
    'updateTime': 'updateTime',
    'updateBy': 'updateBy',
    'order': 'order',
    'isService': 'isService',
    'createdTime': 'createdTime',
    'createdBy': 'createdBy',
    'updatedTime': 'updatedTime',
    'updatedBy': 'updatedBy',
    'isDeleted': 'isDeleted',
    'tags': 'tags',
    'group': 'group',
    'nameMappings': 'nameMappings',
    'paymentLogs': 'paymentLogs',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PortfolioItemInfoInput.fromJson(Map<String, dynamic> json) {
    return PortfolioItemInfoInput(
      id: tkwfDecodeInt(json['id'], 'PortfolioItemInfoInput.id'),
      name: tkwfDecodeString(json['name'], 'PortfolioItemInfoInput.name'),
      groupId: tkwfDecodeInt(json['groupId'], 'PortfolioItemInfoInput.groupId'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'PortfolioItemInfoInput.createTime'),
      createBy: json['createBy'] == null ? null : tkwfDecodeString(json['createBy'], 'PortfolioItemInfoInput.createBy'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'PortfolioItemInfoInput.updateTime'),
      updateBy: json['updateBy'] == null ? null : tkwfDecodeString(json['updateBy'], 'PortfolioItemInfoInput.updateBy'),
      order: tkwfDecodeInt(json['order'], 'PortfolioItemInfoInput.order'),
      isService: tkwfDecodeBool(json['isService'], 'PortfolioItemInfoInput.isService'),
      createdTime: tkwfDecodeDateTime(json['createdTime'], 'PortfolioItemInfoInput.createdTime'),
      createdBy: json['createdBy'] == null ? null : tkwfDecodeString(json['createdBy'], 'PortfolioItemInfoInput.createdBy'),
      updatedTime: tkwfDecodeDateTime(json['updatedTime'], 'PortfolioItemInfoInput.updatedTime'),
      updatedBy: json['updatedBy'] == null ? null : tkwfDecodeString(json['updatedBy'], 'PortfolioItemInfoInput.updatedBy'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'PortfolioItemInfoInput.isDeleted'),
      tags: tkwfDecodeString(json['tags'], 'PortfolioItemInfoInput.tags'),
      group: json['group'] == null ? null : PortfolioGroupInfoInput.fromJson(tkwfDecodeMap(json['group'], 'PortfolioItemInfoInput.group')),
      nameMappings: json['nameMappings'] == null ? null : tkwfDecodeListOf<PortfolioItemNameMappingInput>(json['nameMappings'], 'PortfolioItemInfoInput.nameMappings', (item, itemPath) => PortfolioItemNameMappingInput.fromJson(tkwfDecodeMap(item, itemPath))),
      paymentLogs: json['paymentLogs'] == null ? null : tkwfDecodeListOf<PaymentLogInput>(json['paymentLogs'], 'PortfolioItemInfoInput.paymentLogs', (item, itemPath) => PaymentLogInput.fromJson(tkwfDecodeMap(item, itemPath))),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PortfolioItemInfoInput.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'groupId': groupId,
      'createTime': tkwfEncodeDateTime(createTime),
      if (createBy != null) 'createBy': createBy,
      'updateTime': tkwfEncodeDateTime(updateTime),
      if (updateBy != null) 'updateBy': updateBy,
      'order': order,
      'isService': isService,
      'createdTime': tkwfEncodeDateTime(createdTime),
      if (createdBy != null) 'createdBy': createdBy,
      'updatedTime': tkwfEncodeDateTime(updatedTime),
      if (updatedBy != null) 'updatedBy': updatedBy,
      'isDeleted': isDeleted,
      'tags': tags,
      if (group != null) 'group': group!.toJson(),
      if (nameMappings != null) 'nameMappings': nameMappings!.map((e) => e.toJson()).toList(),
      if (paymentLogs != null) 'paymentLogs': paymentLogs!.map((e) => e.toJson()).toList(),
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class PortfolioItemNameMapping {
  const PortfolioItemNameMapping({
    required this.id,
    required this.portfolioItemId,
    required this.mappingType,
    required this.mappingName,
    required this.matchPriority,
    required this.isDefault,
    required this.isInvalid,
    required this.invalidTime,
    required this.createdByUser,
    required this.createUserUid,
    required this.createTime,
    this.portfolioGroup,
    this.portfolioItem,
    required this.isFromPersistentSource,
  });

  final int id;
  final int portfolioItemId;
  final String mappingType;
  final String mappingName;
  final int matchPriority;
  final bool isDefault;
  final bool isInvalid;
  final DateTime invalidTime;
  final bool createdByUser;
  final String createUserUid;
  final DateTime createTime;
  final PortfolioGroupInfo? portfolioGroup;
  final PortfolioItemInfo? portfolioItem;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'portfolioItemId': 'portfolioItemId',
    'mappingType': 'mappingType',
    'mappingName': 'mappingName',
    'matchPriority': 'matchPriority',
    'isDefault': 'isDefault',
    'isInvalid': 'isInvalid',
    'invalidTime': 'invalidTime',
    'createdByUser': 'createdByUser',
    'createUserUid': 'createUserUid',
    'createTime': 'createTime',
    'portfolioGroup': 'portfolioGroup',
    'portfolioItem': 'portfolioItem',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PortfolioItemNameMapping.fromJson(Map<String, dynamic> json) {
    return PortfolioItemNameMapping(
      id: tkwfDecodeInt(json['id'], 'PortfolioItemNameMapping.id'),
      portfolioItemId: tkwfDecodeInt(json['portfolioItemId'], 'PortfolioItemNameMapping.portfolioItemId'),
      mappingType: tkwfDecodeString(json['mappingType'], 'PortfolioItemNameMapping.mappingType'),
      mappingName: tkwfDecodeString(json['mappingName'], 'PortfolioItemNameMapping.mappingName'),
      matchPriority: tkwfDecodeInt(json['matchPriority'], 'PortfolioItemNameMapping.matchPriority'),
      isDefault: tkwfDecodeBool(json['isDefault'], 'PortfolioItemNameMapping.isDefault'),
      isInvalid: tkwfDecodeBool(json['isInvalid'], 'PortfolioItemNameMapping.isInvalid'),
      invalidTime: tkwfDecodeDateTime(json['invalidTime'], 'PortfolioItemNameMapping.invalidTime'),
      createdByUser: tkwfDecodeBool(json['createdByUser'], 'PortfolioItemNameMapping.createdByUser'),
      createUserUid: tkwfDecodeString(json['createUserUid'], 'PortfolioItemNameMapping.createUserUid'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'PortfolioItemNameMapping.createTime'),
      portfolioGroup: json['portfolioGroup'] == null ? null : PortfolioGroupInfo.fromJson(tkwfDecodeMap(json['portfolioGroup'], 'PortfolioItemNameMapping.portfolioGroup')),
      portfolioItem: json['portfolioItem'] == null ? null : PortfolioItemInfo.fromJson(tkwfDecodeMap(json['portfolioItem'], 'PortfolioItemNameMapping.portfolioItem')),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PortfolioItemNameMapping.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'portfolioItemId': portfolioItemId,
      'mappingType': mappingType,
      'mappingName': mappingName,
      'matchPriority': matchPriority,
      'isDefault': isDefault,
      'isInvalid': isInvalid,
      'invalidTime': tkwfEncodeDateTime(invalidTime),
      'createdByUser': createdByUser,
      'createUserUid': createUserUid,
      'createTime': tkwfEncodeDateTime(createTime),
      if (portfolioGroup != null) 'portfolioGroup': portfolioGroup!.toJson(),
      if (portfolioItem != null) 'portfolioItem': portfolioItem!.toJson(),
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class PortfolioItemNameMappingDto {
  const PortfolioItemNameMappingDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.portfolioItemId,
    required this.mappingType,
    required this.mappingName,
    required this.matchPriority,
    required this.isDefault,
    required this.isInvalid,
    required this.invalidTime,
    required this.createdByUser,
    required this.createUserUid,
    required this.createTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final int portfolioItemId;
  final String mappingType;
  final String mappingName;
  final int matchPriority;
  final bool isDefault;
  final bool isInvalid;
  final DateTime invalidTime;
  final bool createdByUser;
  final String createUserUid;
  final DateTime createTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'portfolioItemId': 'portfolioItemId',
    'mappingType': 'mappingType',
    'mappingName': 'mappingName',
    'matchPriority': 'matchPriority',
    'isDefault': 'isDefault',
    'isInvalid': 'isInvalid',
    'invalidTime': 'invalidTime',
    'createdByUser': 'createdByUser',
    'createUserUid': 'createUserUid',
    'createTime': 'createTime',
  };

  factory PortfolioItemNameMappingDto.fromJson(Map<String, dynamic> json) {
    return PortfolioItemNameMappingDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PortfolioItemNameMappingDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'PortfolioItemNameMappingDto.id'),
      portfolioItemId: tkwfDecodeInt(json['portfolioItemId'], 'PortfolioItemNameMappingDto.portfolioItemId'),
      mappingType: tkwfDecodeString(json['mappingType'], 'PortfolioItemNameMappingDto.mappingType'),
      mappingName: tkwfDecodeString(json['mappingName'], 'PortfolioItemNameMappingDto.mappingName'),
      matchPriority: tkwfDecodeInt(json['matchPriority'], 'PortfolioItemNameMappingDto.matchPriority'),
      isDefault: tkwfDecodeBool(json['isDefault'], 'PortfolioItemNameMappingDto.isDefault'),
      isInvalid: tkwfDecodeBool(json['isInvalid'], 'PortfolioItemNameMappingDto.isInvalid'),
      invalidTime: tkwfDecodeDateTime(json['invalidTime'], 'PortfolioItemNameMappingDto.invalidTime'),
      createdByUser: tkwfDecodeBool(json['createdByUser'], 'PortfolioItemNameMappingDto.createdByUser'),
      createUserUid: tkwfDecodeString(json['createUserUid'], 'PortfolioItemNameMappingDto.createUserUid'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'PortfolioItemNameMappingDto.createTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'portfolioItemId': portfolioItemId,
      'mappingType': mappingType,
      'mappingName': mappingName,
      'matchPriority': matchPriority,
      'isDefault': isDefault,
      'isInvalid': isInvalid,
      'invalidTime': tkwfEncodeDateTime(invalidTime),
      'createdByUser': createdByUser,
      'createUserUid': createUserUid,
      'createTime': tkwfEncodeDateTime(createTime),
    };
  }
}

class PortfolioItemNameMappingInput {
  const PortfolioItemNameMappingInput({
    required this.id,
    required this.portfolioItemId,
    required this.mappingType,
    required this.mappingName,
    required this.matchPriority,
    required this.isDefault,
    required this.isInvalid,
    required this.invalidTime,
    required this.createdByUser,
    required this.createUserUid,
    required this.createTime,
    this.portfolioGroup,
    this.portfolioItem,
    required this.isFromPersistentSource,
  });

  final int id;
  final int portfolioItemId;
  final String mappingType;
  final String mappingName;
  final int matchPriority;
  final bool isDefault;
  final bool isInvalid;
  final DateTime invalidTime;
  final bool createdByUser;
  final String createUserUid;
  final DateTime createTime;
  final PortfolioGroupInfoInput? portfolioGroup;
  final PortfolioItemInfoInput? portfolioItem;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'portfolioItemId': 'portfolioItemId',
    'mappingType': 'mappingType',
    'mappingName': 'mappingName',
    'matchPriority': 'matchPriority',
    'isDefault': 'isDefault',
    'isInvalid': 'isInvalid',
    'invalidTime': 'invalidTime',
    'createdByUser': 'createdByUser',
    'createUserUid': 'createUserUid',
    'createTime': 'createTime',
    'portfolioGroup': 'portfolioGroup',
    'portfolioItem': 'portfolioItem',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory PortfolioItemNameMappingInput.fromJson(Map<String, dynamic> json) {
    return PortfolioItemNameMappingInput(
      id: tkwfDecodeInt(json['id'], 'PortfolioItemNameMappingInput.id'),
      portfolioItemId: tkwfDecodeInt(json['portfolioItemId'], 'PortfolioItemNameMappingInput.portfolioItemId'),
      mappingType: tkwfDecodeString(json['mappingType'], 'PortfolioItemNameMappingInput.mappingType'),
      mappingName: tkwfDecodeString(json['mappingName'], 'PortfolioItemNameMappingInput.mappingName'),
      matchPriority: tkwfDecodeInt(json['matchPriority'], 'PortfolioItemNameMappingInput.matchPriority'),
      isDefault: tkwfDecodeBool(json['isDefault'], 'PortfolioItemNameMappingInput.isDefault'),
      isInvalid: tkwfDecodeBool(json['isInvalid'], 'PortfolioItemNameMappingInput.isInvalid'),
      invalidTime: tkwfDecodeDateTime(json['invalidTime'], 'PortfolioItemNameMappingInput.invalidTime'),
      createdByUser: tkwfDecodeBool(json['createdByUser'], 'PortfolioItemNameMappingInput.createdByUser'),
      createUserUid: tkwfDecodeString(json['createUserUid'], 'PortfolioItemNameMappingInput.createUserUid'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'PortfolioItemNameMappingInput.createTime'),
      portfolioGroup: json['portfolioGroup'] == null ? null : PortfolioGroupInfoInput.fromJson(tkwfDecodeMap(json['portfolioGroup'], 'PortfolioItemNameMappingInput.portfolioGroup')),
      portfolioItem: json['portfolioItem'] == null ? null : PortfolioItemInfoInput.fromJson(tkwfDecodeMap(json['portfolioItem'], 'PortfolioItemNameMappingInput.portfolioItem')),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'PortfolioItemNameMappingInput.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'portfolioItemId': portfolioItemId,
      'mappingType': mappingType,
      'mappingName': mappingName,
      'matchPriority': matchPriority,
      'isDefault': isDefault,
      'isInvalid': isInvalid,
      'invalidTime': tkwfEncodeDateTime(invalidTime),
      'createdByUser': createdByUser,
      'createUserUid': createUserUid,
      'createTime': tkwfEncodeDateTime(createTime),
      if (portfolioGroup != null) 'portfolioGroup': portfolioGroup!.toJson(),
      if (portfolioItem != null) 'portfolioItem': portfolioItem!.toJson(),
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class PublishMenuRequestInput {
  const PublishMenuRequestInput({
    required this.menuJson,
  });

  final String menuJson;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'menuJson': 'menuJson',
  };

  factory PublishMenuRequestInput.fromJson(Map<String, dynamic> json) {
    return PublishMenuRequestInput(
      menuJson: tkwfDecodeString(json['menuJson'], 'PublishMenuRequestInput.menuJson'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'menuJson': menuJson,
    };
  }
}

class RechargeRequestDtoInput {
  const RechargeRequestDtoInput({
    required this.requestId,
    required this.memberUId,
    this.balanceActivityId,
    required this.rechargeAmount,
    required this.paymentMethod,
  });

  final String requestId;
  final String memberUId;
  final int? balanceActivityId;
  final String rechargeAmount;
  final BalancePaymentMethodEnum paymentMethod;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'requestId': 'requestId',
    'memberUId': 'memberUId',
    'balanceActivityId': 'balanceActivityId',
    'rechargeAmount': 'rechargeAmount',
    'paymentMethod': 'paymentMethod',
  };

  factory RechargeRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return RechargeRequestDtoInput(
      requestId: tkwfDecodeString(json['requestId'], 'RechargeRequestDtoInput.requestId'),
      memberUId: tkwfDecodeString(json['memberUId'], 'RechargeRequestDtoInput.memberUId'),
      balanceActivityId: json['balanceActivityId'] == null ? null : tkwfDecodeInt(json['balanceActivityId'], 'RechargeRequestDtoInput.balanceActivityId'),
      rechargeAmount: tkwfDecodeDecimal(json['rechargeAmount'], 'RechargeRequestDtoInput.rechargeAmount'),
      paymentMethod: BalancePaymentMethodEnum.fromWire(tkwfDecodeString(json['paymentMethod'], 'RechargeRequestDtoInput.paymentMethod')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'requestId': requestId,
      'memberUId': memberUId,
      if (balanceActivityId != null) 'balanceActivityId': balanceActivityId,
      'rechargeAmount': rechargeAmount,
      'paymentMethod': paymentMethod.toJson(),
    };
  }
}

class RechargeResponseDto {
  const RechargeResponseDto({
    required this.success,
    this.errorMessage,
    required this.rechargeRecordId,
    required this.bonusAmount,
    required this.totalAmount,
    required this.balanceAfter,
  });

  final bool success;
  final String? errorMessage;
  final int rechargeRecordId;
  final String bonusAmount;
  final String totalAmount;
  final String balanceAfter;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'success': 'success',
    'errorMessage': 'errorMessage',
    'rechargeRecordId': 'rechargeRecordId',
    'bonusAmount': 'bonusAmount',
    'totalAmount': 'totalAmount',
    'balanceAfter': 'balanceAfter',
  };

  factory RechargeResponseDto.fromJson(Map<String, dynamic> json) {
    return RechargeResponseDto(
      success: tkwfDecodeBool(json['success'], 'RechargeResponseDto.success'),
      errorMessage: json['errorMessage'] == null ? null : tkwfDecodeString(json['errorMessage'], 'RechargeResponseDto.errorMessage'),
      rechargeRecordId: tkwfDecodeInt(json['rechargeRecordId'], 'RechargeResponseDto.rechargeRecordId'),
      bonusAmount: tkwfDecodeDecimal(json['bonusAmount'], 'RechargeResponseDto.bonusAmount'),
      totalAmount: tkwfDecodeDecimal(json['totalAmount'], 'RechargeResponseDto.totalAmount'),
      balanceAfter: tkwfDecodeDecimal(json['balanceAfter'], 'RechargeResponseDto.balanceAfter'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'success': success,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'rechargeRecordId': rechargeRecordId,
      'bonusAmount': bonusAmount,
      'totalAmount': totalAmount,
      'balanceAfter': balanceAfter,
    };
  }
}

class ReconRecordListResponseDto {
  const ReconRecordListResponseDto({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.total,
  });

  final List<CouponReconRecordDto> items;
  final int page;
  final int pageSize;
  final int total;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'page': 'page',
    'pageSize': 'pageSize',
    'total': 'total',
  };

  factory ReconRecordListResponseDto.fromJson(Map<String, dynamic> json) {
    return ReconRecordListResponseDto(
      items: tkwfDecodeListOf<CouponReconRecordDto>(json['items'], 'ReconRecordListResponseDto.items', (item, itemPath) => CouponReconRecordDto.fromJson(tkwfDecodeMap(item, itemPath))),
      page: tkwfDecodeInt(json['page'], 'ReconRecordListResponseDto.page'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'ReconRecordListResponseDto.pageSize'),
      total: tkwfDecodeInt(json['total'], 'ReconRecordListResponseDto.total'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'page': page,
      'pageSize': pageSize,
      'total': total,
    };
  }
}

class RedemptionDto {
  const RedemptionDto({
    required this.redemptionCode,
    this.qrCodeExpiresAt,
  });

  final String redemptionCode;
  final DateTime? qrCodeExpiresAt;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'redemptionCode': 'redemptionCode',
    'qrCodeExpiresAt': 'qrCodeExpiresAt',
  };

  factory RedemptionDto.fromJson(Map<String, dynamic> json) {
    return RedemptionDto(
      redemptionCode: tkwfDecodeString(json['redemptionCode'], 'RedemptionDto.redemptionCode'),
      qrCodeExpiresAt: json['qrCodeExpiresAt'] == null ? null : tkwfDecodeDateTime(json['qrCodeExpiresAt'], 'RedemptionDto.qrCodeExpiresAt'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'redemptionCode': redemptionCode,
      if (qrCodeExpiresAt != null) 'qrCodeExpiresAt': tkwfEncodeDateTime(qrCodeExpiresAt!),
    };
  }
}

class RefreshRequestInput {
  const RefreshRequestInput({
    required this.refreshToken,
    this.refreshTokenSnakeCase,
  });

  final String refreshToken;
  final String? refreshTokenSnakeCase;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'refreshToken': 'refreshToken',
    'refreshTokenSnakeCase': 'refreshTokenSnakeCase',
  };

  factory RefreshRequestInput.fromJson(Map<String, dynamic> json) {
    return RefreshRequestInput(
      refreshToken: tkwfDecodeString(json['refreshToken'], 'RefreshRequestInput.refreshToken'),
      refreshTokenSnakeCase: json['refreshTokenSnakeCase'] == null ? null : tkwfDecodeString(json['refreshTokenSnakeCase'], 'RefreshRequestInput.refreshTokenSnakeCase'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'refreshToken': refreshToken,
      if (refreshTokenSnakeCase != null) 'refreshTokenSnakeCase': refreshTokenSnakeCase,
    };
  }
}

class RegisterResult {
  const RegisterResult({
    required this.success,
    this.message,
  });

  final bool success;
  final String? message;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'success': 'success',
    'message': 'message',
  };

  factory RegisterResult.fromJson(Map<String, dynamic> json) {
    return RegisterResult(
      success: tkwfDecodeBool(json['success'], 'RegisterResult.success'),
      message: json['message'] == null ? null : tkwfDecodeString(json['message'], 'RegisterResult.message'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'success': success,
      if (message != null) 'message': message,
    };
  }
}

class RegisterSecureInput {
  const RegisterSecureInput({
    required this.userName,
    required this.clientHash,
    required this.salt,
  });

  final String userName;
  final String clientHash;
  final String salt;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'userName': 'userName',
    'clientHash': 'clientHash',
    'salt': 'salt',
  };

  factory RegisterSecureInput.fromJson(Map<String, dynamic> json) {
    return RegisterSecureInput(
      userName: tkwfDecodeString(json['userName'], 'RegisterSecureInput.userName'),
      clientHash: tkwfDecodeString(json['clientHash'], 'RegisterSecureInput.clientHash'),
      salt: tkwfDecodeString(json['salt'], 'RegisterSecureInput.salt'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'userName': userName,
      'clientHash': clientHash,
      'salt': salt,
    };
  }
}

class ReplyRuleEntity {
  const ReplyRuleEntity({
    required this.isFromPersistentSource,
    required this.id,
    required this.channelId,
    required this.sceneType,
    this.triggerKey,
    required this.matchMode,
    this.materialId,
    this.replyText,
    required this.isEnabled,
    required this.sortOrder,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String channelId;
  final int sceneType;
  final String? triggerKey;
  final int matchMode;
  final int? materialId;
  final String? replyText;
  final bool isEnabled;
  final int sortOrder;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'channelId': 'channelId',
    'sceneType': 'sceneType',
    'triggerKey': 'triggerKey',
    'matchMode': 'matchMode',
    'materialId': 'materialId',
    'replyText': 'replyText',
    'isEnabled': 'isEnabled',
    'sortOrder': 'sortOrder',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory ReplyRuleEntity.fromJson(Map<String, dynamic> json) {
    return ReplyRuleEntity(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ReplyRuleEntity.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'ReplyRuleEntity.id'),
      channelId: tkwfDecodeString(json['channelId'], 'ReplyRuleEntity.channelId'),
      sceneType: tkwfDecodeInt(json['sceneType'], 'ReplyRuleEntity.sceneType'),
      triggerKey: json['triggerKey'] == null ? null : tkwfDecodeString(json['triggerKey'], 'ReplyRuleEntity.triggerKey'),
      matchMode: tkwfDecodeInt(json['matchMode'], 'ReplyRuleEntity.matchMode'),
      materialId: json['materialId'] == null ? null : tkwfDecodeInt(json['materialId'], 'ReplyRuleEntity.materialId'),
      replyText: json['replyText'] == null ? null : tkwfDecodeString(json['replyText'], 'ReplyRuleEntity.replyText'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'ReplyRuleEntity.isEnabled'),
      sortOrder: tkwfDecodeInt(json['sortOrder'], 'ReplyRuleEntity.sortOrder'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'ReplyRuleEntity.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'ReplyRuleEntity.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'channelId': channelId,
      'sceneType': sceneType,
      if (triggerKey != null) 'triggerKey': triggerKey,
      'matchMode': matchMode,
      if (materialId != null) 'materialId': materialId,
      if (replyText != null) 'replyText': replyText,
      'isEnabled': isEnabled,
      'sortOrder': sortOrder,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class ReplyRuleEntityDto {
  const ReplyRuleEntityDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.channelId,
    required this.sceneType,
    this.triggerKey,
    required this.matchMode,
    this.materialId,
    this.replyText,
    required this.isEnabled,
    required this.sortOrder,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String channelId;
  final int sceneType;
  final String? triggerKey;
  final int matchMode;
  final int? materialId;
  final String? replyText;
  final bool isEnabled;
  final int sortOrder;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'channelId': 'channelId',
    'sceneType': 'sceneType',
    'triggerKey': 'triggerKey',
    'matchMode': 'matchMode',
    'materialId': 'materialId',
    'replyText': 'replyText',
    'isEnabled': 'isEnabled',
    'sortOrder': 'sortOrder',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory ReplyRuleEntityDto.fromJson(Map<String, dynamic> json) {
    return ReplyRuleEntityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ReplyRuleEntityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'ReplyRuleEntityDto.id'),
      channelId: tkwfDecodeString(json['channelId'], 'ReplyRuleEntityDto.channelId'),
      sceneType: tkwfDecodeInt(json['sceneType'], 'ReplyRuleEntityDto.sceneType'),
      triggerKey: json['triggerKey'] == null ? null : tkwfDecodeString(json['triggerKey'], 'ReplyRuleEntityDto.triggerKey'),
      matchMode: tkwfDecodeInt(json['matchMode'], 'ReplyRuleEntityDto.matchMode'),
      materialId: json['materialId'] == null ? null : tkwfDecodeInt(json['materialId'], 'ReplyRuleEntityDto.materialId'),
      replyText: json['replyText'] == null ? null : tkwfDecodeString(json['replyText'], 'ReplyRuleEntityDto.replyText'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'ReplyRuleEntityDto.isEnabled'),
      sortOrder: tkwfDecodeInt(json['sortOrder'], 'ReplyRuleEntityDto.sortOrder'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'ReplyRuleEntityDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'ReplyRuleEntityDto.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'channelId': channelId,
      'sceneType': sceneType,
      if (triggerKey != null) 'triggerKey': triggerKey,
      'matchMode': matchMode,
      if (materialId != null) 'materialId': materialId,
      if (replyText != null) 'replyText': replyText,
      'isEnabled': isEnabled,
      'sortOrder': sortOrder,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class ReplyRuleEntityInput {
  const ReplyRuleEntityInput({
    required this.isFromPersistentSource,
    required this.id,
    required this.channelId,
    required this.sceneType,
    this.triggerKey,
    required this.matchMode,
    this.materialId,
    this.replyText,
    required this.isEnabled,
    required this.sortOrder,
    required this.createTime,
    required this.updateTime,
  });

  final bool isFromPersistentSource;
  final int id;
  final String channelId;
  final int sceneType;
  final String? triggerKey;
  final int matchMode;
  final int? materialId;
  final String? replyText;
  final bool isEnabled;
  final int sortOrder;
  final DateTime createTime;
  final DateTime updateTime;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'channelId': 'channelId',
    'sceneType': 'sceneType',
    'triggerKey': 'triggerKey',
    'matchMode': 'matchMode',
    'materialId': 'materialId',
    'replyText': 'replyText',
    'isEnabled': 'isEnabled',
    'sortOrder': 'sortOrder',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
  };

  factory ReplyRuleEntityInput.fromJson(Map<String, dynamic> json) {
    return ReplyRuleEntityInput(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ReplyRuleEntityInput.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'ReplyRuleEntityInput.id'),
      channelId: tkwfDecodeString(json['channelId'], 'ReplyRuleEntityInput.channelId'),
      sceneType: tkwfDecodeInt(json['sceneType'], 'ReplyRuleEntityInput.sceneType'),
      triggerKey: json['triggerKey'] == null ? null : tkwfDecodeString(json['triggerKey'], 'ReplyRuleEntityInput.triggerKey'),
      matchMode: tkwfDecodeInt(json['matchMode'], 'ReplyRuleEntityInput.matchMode'),
      materialId: json['materialId'] == null ? null : tkwfDecodeInt(json['materialId'], 'ReplyRuleEntityInput.materialId'),
      replyText: json['replyText'] == null ? null : tkwfDecodeString(json['replyText'], 'ReplyRuleEntityInput.replyText'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'ReplyRuleEntityInput.isEnabled'),
      sortOrder: tkwfDecodeInt(json['sortOrder'], 'ReplyRuleEntityInput.sortOrder'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'ReplyRuleEntityInput.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'ReplyRuleEntityInput.updateTime'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'channelId': channelId,
      'sceneType': sceneType,
      if (triggerKey != null) 'triggerKey': triggerKey,
      'matchMode': matchMode,
      if (materialId != null) 'materialId': materialId,
      if (replyText != null) 'replyText': replyText,
      'isEnabled': isEnabled,
      'sortOrder': sortOrder,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
    };
  }
}

class ReplyTextOpsConfigEntityDto {
  const ReplyTextOpsConfigEntityDto({
    required this.isFromPersistentSource,
    required this.id,
    this.disabledChannelReplyTemplate,
    this.defaultReplyText,
    required this.version,
    required this.updatedAt,
    this.updatedBy,
  });

  final bool isFromPersistentSource;
  final int id;
  final String? disabledChannelReplyTemplate;
  final String? defaultReplyText;
  final int version;
  final DateTime updatedAt;
  final String? updatedBy;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'disabledChannelReplyTemplate': 'disabledChannelReplyTemplate',
    'defaultReplyText': 'defaultReplyText',
    'version': 'version',
    'updatedAt': 'updatedAt',
    'updatedBy': 'updatedBy',
  };

  factory ReplyTextOpsConfigEntityDto.fromJson(Map<String, dynamic> json) {
    return ReplyTextOpsConfigEntityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ReplyTextOpsConfigEntityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'ReplyTextOpsConfigEntityDto.id'),
      disabledChannelReplyTemplate: json['disabledChannelReplyTemplate'] == null ? null : tkwfDecodeString(json['disabledChannelReplyTemplate'], 'ReplyTextOpsConfigEntityDto.disabledChannelReplyTemplate'),
      defaultReplyText: json['defaultReplyText'] == null ? null : tkwfDecodeString(json['defaultReplyText'], 'ReplyTextOpsConfigEntityDto.defaultReplyText'),
      version: tkwfDecodeInt(json['version'], 'ReplyTextOpsConfigEntityDto.version'),
      updatedAt: tkwfDecodeDateTime(json['updatedAt'], 'ReplyTextOpsConfigEntityDto.updatedAt'),
      updatedBy: json['updatedBy'] == null ? null : tkwfDecodeString(json['updatedBy'], 'ReplyTextOpsConfigEntityDto.updatedBy'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      if (disabledChannelReplyTemplate != null) 'disabledChannelReplyTemplate': disabledChannelReplyTemplate,
      if (defaultReplyText != null) 'defaultReplyText': defaultReplyText,
      'version': version,
      'updatedAt': tkwfEncodeDateTime(updatedAt),
      if (updatedBy != null) 'updatedBy': updatedBy,
    };
  }
}

class RewardDto {
  const RewardDto({
    required this.type_,
    required this.value,
    required this.name,
  });

  final String type_;
  final String value;
  final String name;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'type_': 'type',
    'value': 'value',
    'name': 'name',
  };

  factory RewardDto.fromJson(Map<String, dynamic> json) {
    return RewardDto(
      type_: tkwfDecodeString(json['type'], 'RewardDto.type'),
      value: tkwfDecodeDecimal(json['value'], 'RewardDto.value'),
      name: tkwfDecodeString(json['name'], 'RewardDto.name'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'type': type_,
      'value': value,
      'name': name,
    };
  }
}

class RollbackMenuRequestInput {
  const RollbackMenuRequestInput({
    required this.versionId,
  });

  final int versionId;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'versionId': 'versionId',
  };

  factory RollbackMenuRequestInput.fromJson(Map<String, dynamic> json) {
    return RollbackMenuRequestInput(
      versionId: tkwfDecodeInt(json['versionId'], 'RollbackMenuRequestInput.versionId'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'versionId': versionId,
    };
  }
}

class SaveChannelRequestInput {
  const SaveChannelRequestInput({
    this.id,
    required this.channelId,
    required this.appId,
    this.displayName,
    this.remark,
    required this.isEnabled,
    this.channelType,
    this.appSecret,
    this.token,
    this.encodingAesKey,
    this.channelForm,
    this.verification,
    this.alias,
  });

  final int? id;
  final String channelId;
  final String appId;
  final String? displayName;
  final String? remark;
  final bool isEnabled;
  final String? channelType;
  final String? appSecret;
  final String? token;
  final String? encodingAesKey;
  final String? channelForm;
  final String? verification;
  final String? alias;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'channelId': 'channelId',
    'appId': 'appId',
    'displayName': 'displayName',
    'remark': 'remark',
    'isEnabled': 'isEnabled',
    'channelType': 'channelType',
    'appSecret': 'appSecret',
    'token': 'token',
    'encodingAesKey': 'encodingAesKey',
    'channelForm': 'channelForm',
    'verification': 'verification',
    'alias': 'alias',
  };

  factory SaveChannelRequestInput.fromJson(Map<String, dynamic> json) {
    return SaveChannelRequestInput(
      id: json['id'] == null ? null : tkwfDecodeInt(json['id'], 'SaveChannelRequestInput.id'),
      channelId: tkwfDecodeString(json['channelId'], 'SaveChannelRequestInput.channelId'),
      appId: tkwfDecodeString(json['appId'], 'SaveChannelRequestInput.appId'),
      displayName: json['displayName'] == null ? null : tkwfDecodeString(json['displayName'], 'SaveChannelRequestInput.displayName'),
      remark: json['remark'] == null ? null : tkwfDecodeString(json['remark'], 'SaveChannelRequestInput.remark'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'SaveChannelRequestInput.isEnabled'),
      channelType: json['channelType'] == null ? null : tkwfDecodeString(json['channelType'], 'SaveChannelRequestInput.channelType'),
      appSecret: json['appSecret'] == null ? null : tkwfDecodeString(json['appSecret'], 'SaveChannelRequestInput.appSecret'),
      token: json['token'] == null ? null : tkwfDecodeString(json['token'], 'SaveChannelRequestInput.token'),
      encodingAesKey: json['encodingAesKey'] == null ? null : tkwfDecodeString(json['encodingAesKey'], 'SaveChannelRequestInput.encodingAesKey'),
      channelForm: json['channelForm'] == null ? null : tkwfDecodeString(json['channelForm'], 'SaveChannelRequestInput.channelForm'),
      verification: json['verification'] == null ? null : tkwfDecodeString(json['verification'], 'SaveChannelRequestInput.verification'),
      alias: json['alias'] == null ? null : tkwfDecodeString(json['alias'], 'SaveChannelRequestInput.alias'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      'channelId': channelId,
      'appId': appId,
      if (displayName != null) 'displayName': displayName,
      if (remark != null) 'remark': remark,
      'isEnabled': isEnabled,
      if (channelType != null) 'channelType': channelType,
      if (appSecret != null) 'appSecret': appSecret,
      if (token != null) 'token': token,
      if (encodingAesKey != null) 'encodingAesKey': encodingAesKey,
      if (channelForm != null) 'channelForm': channelForm,
      if (verification != null) 'verification': verification,
      if (alias != null) 'alias': alias,
    };
  }
}

class SaveEndpointRequestInput {
  const SaveEndpointRequestInput({
    this.id,
    required this.channelId,
    required this.name,
    required this.baseUrl,
    this.path,
    required this.httpMethod,
    required this.timeoutSeconds,
    required this.isEnabled,
    required this.authType,
    this.authTokenPlain,
    this.retryCount,
    this.remark,
  });

  final int? id;
  final String channelId;
  final String name;
  final String baseUrl;
  final String? path;
  final String httpMethod;
  final int timeoutSeconds;
  final bool isEnabled;
  final int authType;
  final String? authTokenPlain;
  final int? retryCount;
  final String? remark;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'channelId': 'channelId',
    'name': 'name',
    'baseUrl': 'baseUrl',
    'path': 'path',
    'httpMethod': 'httpMethod',
    'timeoutSeconds': 'timeoutSeconds',
    'isEnabled': 'isEnabled',
    'authType': 'authType',
    'authTokenPlain': 'authTokenPlain',
    'retryCount': 'retryCount',
    'remark': 'remark',
  };

  factory SaveEndpointRequestInput.fromJson(Map<String, dynamic> json) {
    return SaveEndpointRequestInput(
      id: json['id'] == null ? null : tkwfDecodeInt(json['id'], 'SaveEndpointRequestInput.id'),
      channelId: tkwfDecodeString(json['channelId'], 'SaveEndpointRequestInput.channelId'),
      name: tkwfDecodeString(json['name'], 'SaveEndpointRequestInput.name'),
      baseUrl: tkwfDecodeString(json['baseUrl'], 'SaveEndpointRequestInput.baseUrl'),
      path: json['path'] == null ? null : tkwfDecodeString(json['path'], 'SaveEndpointRequestInput.path'),
      httpMethod: tkwfDecodeString(json['httpMethod'], 'SaveEndpointRequestInput.httpMethod'),
      timeoutSeconds: tkwfDecodeInt(json['timeoutSeconds'], 'SaveEndpointRequestInput.timeoutSeconds'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'SaveEndpointRequestInput.isEnabled'),
      authType: tkwfDecodeInt(json['authType'], 'SaveEndpointRequestInput.authType'),
      authTokenPlain: json['authTokenPlain'] == null ? null : tkwfDecodeString(json['authTokenPlain'], 'SaveEndpointRequestInput.authTokenPlain'),
      retryCount: json['retryCount'] == null ? null : tkwfDecodeInt(json['retryCount'], 'SaveEndpointRequestInput.retryCount'),
      remark: json['remark'] == null ? null : tkwfDecodeString(json['remark'], 'SaveEndpointRequestInput.remark'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      'channelId': channelId,
      'name': name,
      'baseUrl': baseUrl,
      if (path != null) 'path': path,
      'httpMethod': httpMethod,
      'timeoutSeconds': timeoutSeconds,
      'isEnabled': isEnabled,
      'authType': authType,
      if (authTokenPlain != null) 'authTokenPlain': authTokenPlain,
      if (retryCount != null) 'retryCount': retryCount,
      if (remark != null) 'remark': remark,
    };
  }
}

class SaveLotteryPrizeRequestDtoInput {
  const SaveLotteryPrizeRequestDtoInput({
    required this.prizeType,
    required this.prizeName,
    required this.prizeValue,
    this.prizeIcon,
    required this.probability,
    required this.sortOrder,
    required this.isJackpot,
    this.totalQuantity,
  });

  final LotteryPrizeTypeEnum prizeType;
  final String prizeName;
  final String prizeValue;
  final String? prizeIcon;
  final String probability;
  final int sortOrder;
  final bool isJackpot;
  final int? totalQuantity;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'prizeType': 'prizeType',
    'prizeName': 'prizeName',
    'prizeValue': 'prizeValue',
    'prizeIcon': 'prizeIcon',
    'probability': 'probability',
    'sortOrder': 'sortOrder',
    'isJackpot': 'isJackpot',
    'totalQuantity': 'totalQuantity',
  };

  factory SaveLotteryPrizeRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return SaveLotteryPrizeRequestDtoInput(
      prizeType: LotteryPrizeTypeEnum.fromWire(tkwfDecodeString(json['prizeType'], 'SaveLotteryPrizeRequestDtoInput.prizeType')),
      prizeName: tkwfDecodeString(json['prizeName'], 'SaveLotteryPrizeRequestDtoInput.prizeName'),
      prizeValue: tkwfDecodeDecimal(json['prizeValue'], 'SaveLotteryPrizeRequestDtoInput.prizeValue'),
      prizeIcon: json['prizeIcon'] == null ? null : tkwfDecodeString(json['prizeIcon'], 'SaveLotteryPrizeRequestDtoInput.prizeIcon'),
      probability: tkwfDecodeDecimal(json['probability'], 'SaveLotteryPrizeRequestDtoInput.probability'),
      sortOrder: tkwfDecodeInt(json['sortOrder'], 'SaveLotteryPrizeRequestDtoInput.sortOrder'),
      isJackpot: tkwfDecodeBool(json['isJackpot'], 'SaveLotteryPrizeRequestDtoInput.isJackpot'),
      totalQuantity: json['totalQuantity'] == null ? null : tkwfDecodeInt(json['totalQuantity'], 'SaveLotteryPrizeRequestDtoInput.totalQuantity'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'prizeType': prizeType.toJson(),
      'prizeName': prizeName,
      'prizeValue': prizeValue,
      if (prizeIcon != null) 'prizeIcon': prizeIcon,
      'probability': probability,
      'sortOrder': sortOrder,
      'isJackpot': isJackpot,
      if (totalQuantity != null) 'totalQuantity': totalQuantity,
    };
  }
}

class SaveOpsConfigArticleReplyRequestInput {
  const SaveOpsConfigArticleReplyRequestInput({
    this.urlTemplate,
    this.expectedVersion,
  });

  final String? urlTemplate;
  final int? expectedVersion;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'urlTemplate': 'urlTemplate',
    'expectedVersion': 'expectedVersion',
  };

  factory SaveOpsConfigArticleReplyRequestInput.fromJson(Map<String, dynamic> json) {
    return SaveOpsConfigArticleReplyRequestInput(
      urlTemplate: json['urlTemplate'] == null ? null : tkwfDecodeString(json['urlTemplate'], 'SaveOpsConfigArticleReplyRequestInput.urlTemplate'),
      expectedVersion: json['expectedVersion'] == null ? null : tkwfDecodeInt(json['expectedVersion'], 'SaveOpsConfigArticleReplyRequestInput.expectedVersion'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (urlTemplate != null) 'urlTemplate': urlTemplate,
      if (expectedVersion != null) 'expectedVersion': expectedVersion,
    };
  }
}

class SaveOpsConfigDegradeRequestInput {
  const SaveOpsConfigDegradeRequestInput({
    this.unknownChannelReplyEnabled,
    this.expectedVersion,
  });

  final bool? unknownChannelReplyEnabled;
  final int? expectedVersion;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'unknownChannelReplyEnabled': 'unknownChannelReplyEnabled',
    'expectedVersion': 'expectedVersion',
  };

  factory SaveOpsConfigDegradeRequestInput.fromJson(Map<String, dynamic> json) {
    return SaveOpsConfigDegradeRequestInput(
      unknownChannelReplyEnabled: json['unknownChannelReplyEnabled'] == null ? null : tkwfDecodeBool(json['unknownChannelReplyEnabled'], 'SaveOpsConfigDegradeRequestInput.unknownChannelReplyEnabled'),
      expectedVersion: json['expectedVersion'] == null ? null : tkwfDecodeInt(json['expectedVersion'], 'SaveOpsConfigDegradeRequestInput.expectedVersion'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (unknownChannelReplyEnabled != null) 'unknownChannelReplyEnabled': unknownChannelReplyEnabled,
      if (expectedVersion != null) 'expectedVersion': expectedVersion,
    };
  }
}

class SaveOpsConfigReplyTextRequestInput {
  const SaveOpsConfigReplyTextRequestInput({
    this.disabledChannelReplyTemplate,
    this.defaultReplyText,
    this.expectedVersion,
  });

  final String? disabledChannelReplyTemplate;
  final String? defaultReplyText;
  final int? expectedVersion;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'disabledChannelReplyTemplate': 'disabledChannelReplyTemplate',
    'defaultReplyText': 'defaultReplyText',
    'expectedVersion': 'expectedVersion',
  };

  factory SaveOpsConfigReplyTextRequestInput.fromJson(Map<String, dynamic> json) {
    return SaveOpsConfigReplyTextRequestInput(
      disabledChannelReplyTemplate: json['disabledChannelReplyTemplate'] == null ? null : tkwfDecodeString(json['disabledChannelReplyTemplate'], 'SaveOpsConfigReplyTextRequestInput.disabledChannelReplyTemplate'),
      defaultReplyText: json['defaultReplyText'] == null ? null : tkwfDecodeString(json['defaultReplyText'], 'SaveOpsConfigReplyTextRequestInput.defaultReplyText'),
      expectedVersion: json['expectedVersion'] == null ? null : tkwfDecodeInt(json['expectedVersion'], 'SaveOpsConfigReplyTextRequestInput.expectedVersion'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (disabledChannelReplyTemplate != null) 'disabledChannelReplyTemplate': disabledChannelReplyTemplate,
      if (defaultReplyText != null) 'defaultReplyText': defaultReplyText,
      if (expectedVersion != null) 'expectedVersion': expectedVersion,
    };
  }
}

class SaveOpsConfigTicketRequestInput {
  const SaveOpsConfigTicketRequestInput({
    this.mode,
    this.ttlSeconds,
    this.expectedVersion,
  });

  final String? mode;
  final int? ttlSeconds;
  final int? expectedVersion;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'mode': 'mode',
    'ttlSeconds': 'ttlSeconds',
    'expectedVersion': 'expectedVersion',
  };

  factory SaveOpsConfigTicketRequestInput.fromJson(Map<String, dynamic> json) {
    return SaveOpsConfigTicketRequestInput(
      mode: json['mode'] == null ? null : tkwfDecodeString(json['mode'], 'SaveOpsConfigTicketRequestInput.mode'),
      ttlSeconds: json['ttlSeconds'] == null ? null : tkwfDecodeInt(json['ttlSeconds'], 'SaveOpsConfigTicketRequestInput.ttlSeconds'),
      expectedVersion: json['expectedVersion'] == null ? null : tkwfDecodeInt(json['expectedVersion'], 'SaveOpsConfigTicketRequestInput.expectedVersion'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (mode != null) 'mode': mode,
      if (ttlSeconds != null) 'ttlSeconds': ttlSeconds,
      if (expectedVersion != null) 'expectedVersion': expectedVersion,
    };
  }
}

class SaveOpsConfigWeakIdentityRequestInput {
  const SaveOpsConfigWeakIdentityRequestInput({
    this.enabled,
    this.inactiveDays,
    this.action,
    this.recoveryWindowDays,
    this.excludeBound,
    this.expectedVersion,
  });

  final bool? enabled;
  final int? inactiveDays;
  final String? action;
  final int? recoveryWindowDays;
  final bool? excludeBound;
  final int? expectedVersion;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'enabled': 'enabled',
    'inactiveDays': 'inactiveDays',
    'action': 'action',
    'recoveryWindowDays': 'recoveryWindowDays',
    'excludeBound': 'excludeBound',
    'expectedVersion': 'expectedVersion',
  };

  factory SaveOpsConfigWeakIdentityRequestInput.fromJson(Map<String, dynamic> json) {
    return SaveOpsConfigWeakIdentityRequestInput(
      enabled: json['enabled'] == null ? null : tkwfDecodeBool(json['enabled'], 'SaveOpsConfigWeakIdentityRequestInput.enabled'),
      inactiveDays: json['inactiveDays'] == null ? null : tkwfDecodeInt(json['inactiveDays'], 'SaveOpsConfigWeakIdentityRequestInput.inactiveDays'),
      action: json['action'] == null ? null : tkwfDecodeString(json['action'], 'SaveOpsConfigWeakIdentityRequestInput.action'),
      recoveryWindowDays: json['recoveryWindowDays'] == null ? null : tkwfDecodeInt(json['recoveryWindowDays'], 'SaveOpsConfigWeakIdentityRequestInput.recoveryWindowDays'),
      excludeBound: json['excludeBound'] == null ? null : tkwfDecodeBool(json['excludeBound'], 'SaveOpsConfigWeakIdentityRequestInput.excludeBound'),
      expectedVersion: json['expectedVersion'] == null ? null : tkwfDecodeInt(json['expectedVersion'], 'SaveOpsConfigWeakIdentityRequestInput.expectedVersion'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (enabled != null) 'enabled': enabled,
      if (inactiveDays != null) 'inactiveDays': inactiveDays,
      if (action != null) 'action': action,
      if (recoveryWindowDays != null) 'recoveryWindowDays': recoveryWindowDays,
      if (excludeBound != null) 'excludeBound': excludeBound,
      if (expectedVersion != null) 'expectedVersion': expectedVersion,
    };
  }
}

class ShareActivityDto {
  const ShareActivityDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.merchantUId,
    required this.activityId,
    required this.shareTitle,
    this.shareDescription,
    this.shareIcon,
    required this.shareLink,
    required this.rewardDescription,
    required this.inviteRewardPoints,
    this.dailyShareLimit,
    required this.isEnabled,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String merchantUId;
  final int activityId;
  final String shareTitle;
  final String? shareDescription;
  final String? shareIcon;
  final String shareLink;
  final String rewardDescription;
  final String inviteRewardPoints;
  final int? dailyShareLimit;
  final bool isEnabled;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'activityId': 'activityId',
    'shareTitle': 'shareTitle',
    'shareDescription': 'shareDescription',
    'shareIcon': 'shareIcon',
    'shareLink': 'shareLink',
    'rewardDescription': 'rewardDescription',
    'inviteRewardPoints': 'inviteRewardPoints',
    'dailyShareLimit': 'dailyShareLimit',
    'isEnabled': 'isEnabled',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory ShareActivityDto.fromJson(Map<String, dynamic> json) {
    return ShareActivityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ShareActivityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'ShareActivityDto.id'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'ShareActivityDto.merchantUId'),
      activityId: tkwfDecodeInt(json['activityId'], 'ShareActivityDto.activityId'),
      shareTitle: tkwfDecodeString(json['shareTitle'], 'ShareActivityDto.shareTitle'),
      shareDescription: json['shareDescription'] == null ? null : tkwfDecodeString(json['shareDescription'], 'ShareActivityDto.shareDescription'),
      shareIcon: json['shareIcon'] == null ? null : tkwfDecodeString(json['shareIcon'], 'ShareActivityDto.shareIcon'),
      shareLink: tkwfDecodeString(json['shareLink'], 'ShareActivityDto.shareLink'),
      rewardDescription: tkwfDecodeString(json['rewardDescription'], 'ShareActivityDto.rewardDescription'),
      inviteRewardPoints: tkwfDecodeDecimal(json['inviteRewardPoints'], 'ShareActivityDto.inviteRewardPoints'),
      dailyShareLimit: json['dailyShareLimit'] == null ? null : tkwfDecodeInt(json['dailyShareLimit'], 'ShareActivityDto.dailyShareLimit'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'ShareActivityDto.isEnabled'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'ShareActivityDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'ShareActivityDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'ShareActivityDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'merchantUId': merchantUId,
      'activityId': activityId,
      'shareTitle': shareTitle,
      if (shareDescription != null) 'shareDescription': shareDescription,
      if (shareIcon != null) 'shareIcon': shareIcon,
      'shareLink': shareLink,
      'rewardDescription': rewardDescription,
      'inviteRewardPoints': inviteRewardPoints,
      if (dailyShareLimit != null) 'dailyShareLimit': dailyShareLimit,
      'isEnabled': isEnabled,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class ShareActivityListResponseDto {
  const ShareActivityListResponseDto({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.total,
  });

  final List<ShareActivityDto> items;
  final int page;
  final int pageSize;
  final int total;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'page': 'page',
    'pageSize': 'pageSize',
    'total': 'total',
  };

  factory ShareActivityListResponseDto.fromJson(Map<String, dynamic> json) {
    return ShareActivityListResponseDto(
      items: tkwfDecodeListOf<ShareActivityDto>(json['items'], 'ShareActivityListResponseDto.items', (item, itemPath) => ShareActivityDto.fromJson(tkwfDecodeMap(item, itemPath))),
      page: tkwfDecodeInt(json['page'], 'ShareActivityListResponseDto.page'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'ShareActivityListResponseDto.pageSize'),
      total: tkwfDecodeInt(json['total'], 'ShareActivityListResponseDto.total'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'page': page,
      'pageSize': pageSize,
      'total': total,
    };
  }
}

class ShareActivityStatsResponseDto {
  const ShareActivityStatsResponseDto({
    required this.shareCount,
    required this.inviteCount,
    required this.registeredCount,
  });

  final int shareCount;
  final int inviteCount;
  final int registeredCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'shareCount': 'shareCount',
    'inviteCount': 'inviteCount',
    'registeredCount': 'registeredCount',
  };

  factory ShareActivityStatsResponseDto.fromJson(Map<String, dynamic> json) {
    return ShareActivityStatsResponseDto(
      shareCount: tkwfDecodeInt(json['shareCount'], 'ShareActivityStatsResponseDto.shareCount'),
      inviteCount: tkwfDecodeInt(json['inviteCount'], 'ShareActivityStatsResponseDto.inviteCount'),
      registeredCount: tkwfDecodeInt(json['registeredCount'], 'ShareActivityStatsResponseDto.registeredCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'shareCount': shareCount,
      'inviteCount': inviteCount,
      'registeredCount': registeredCount,
    };
  }
}

class ShareInviteRanking {
  const ShareInviteRanking({
    required this.isFromPersistentSource,
    required this.id,
    required this.shareActivityId,
    required this.inviterMemberUId,
    required this.inviteCount,
    required this.rank,
  });

  final bool isFromPersistentSource;
  final int id;
  final int shareActivityId;
  final String inviterMemberUId;
  final int inviteCount;
  final int rank;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'shareActivityId': 'shareActivityId',
    'inviterMemberUId': 'inviterMemberUId',
    'inviteCount': 'inviteCount',
    'rank': 'rank',
  };

  factory ShareInviteRanking.fromJson(Map<String, dynamic> json) {
    return ShareInviteRanking(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ShareInviteRanking.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'ShareInviteRanking.id'),
      shareActivityId: tkwfDecodeInt(json['shareActivityId'], 'ShareInviteRanking.shareActivityId'),
      inviterMemberUId: tkwfDecodeString(json['inviterMemberUId'], 'ShareInviteRanking.inviterMemberUId'),
      inviteCount: tkwfDecodeInt(json['inviteCount'], 'ShareInviteRanking.inviteCount'),
      rank: tkwfDecodeInt(json['rank'], 'ShareInviteRanking.rank'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'shareActivityId': shareActivityId,
      'inviterMemberUId': inviterMemberUId,
      'inviteCount': inviteCount,
      'rank': rank,
    };
  }
}

class ShareInviteRankingAggregate {
  const ShareInviteRankingAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final ShareInviteRankingSumFields? sum;
  final ShareInviteRankingAvgFields? avg;
  final ShareInviteRankingMinFields? min;
  final ShareInviteRankingMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory ShareInviteRankingAggregate.fromJson(Map<String, dynamic> json) {
    return ShareInviteRankingAggregate(
      count: tkwfDecodeInt(json['count'], 'ShareInviteRankingAggregate.count'),
      sum: json['sum'] == null ? null : ShareInviteRankingSumFields.fromJson(tkwfDecodeMap(json['sum'], 'ShareInviteRankingAggregate.sum')),
      avg: json['avg'] == null ? null : ShareInviteRankingAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'ShareInviteRankingAggregate.avg')),
      min: json['min'] == null ? null : ShareInviteRankingMinFields.fromJson(tkwfDecodeMap(json['min'], 'ShareInviteRankingAggregate.min')),
      max: json['max'] == null ? null : ShareInviteRankingMaxFields.fromJson(tkwfDecodeMap(json['max'], 'ShareInviteRankingAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class ShareInviteRankingAvgFields {
  const ShareInviteRankingAvgFields({
    this.id,
    this.shareActivityId,
    this.inviteCount,
    this.rank,
  });

  final String? id;
  final String? shareActivityId;
  final String? inviteCount;
  final String? rank;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'shareActivityId': 'shareActivityId',
    'inviteCount': 'inviteCount',
    'rank': 'rank',
  };

  factory ShareInviteRankingAvgFields.fromJson(Map<String, dynamic> json) {
    return ShareInviteRankingAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'ShareInviteRankingAvgFields.id'),
      shareActivityId: json['shareActivityId'] == null ? null : tkwfDecodeDecimal(json['shareActivityId'], 'ShareInviteRankingAvgFields.shareActivityId'),
      inviteCount: json['inviteCount'] == null ? null : tkwfDecodeDecimal(json['inviteCount'], 'ShareInviteRankingAvgFields.inviteCount'),
      rank: json['rank'] == null ? null : tkwfDecodeDecimal(json['rank'], 'ShareInviteRankingAvgFields.rank'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (shareActivityId != null) 'shareActivityId': shareActivityId,
      if (inviteCount != null) 'inviteCount': inviteCount,
      if (rank != null) 'rank': rank,
    };
  }
}

class ShareInviteRankingConnection {
  const ShareInviteRankingConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<ShareInviteRankingEdge>? edges;
  final List<ShareInviteRanking?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory ShareInviteRankingConnection.fromJson(Map<String, dynamic> json) {
    return ShareInviteRankingConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'ShareInviteRankingConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<ShareInviteRankingEdge>(json['edges'], 'ShareInviteRankingConnection.edges', (item, itemPath) => ShareInviteRankingEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<ShareInviteRanking?>(json['nodes'], 'ShareInviteRankingConnection.nodes', (item, itemPath) => item == null ? null : ShareInviteRanking.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'ShareInviteRankingConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class ShareInviteRankingDto {
  const ShareInviteRankingDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.shareActivityId,
    required this.inviterMemberUId,
    required this.inviteCount,
    required this.rank,
  });

  final bool isFromPersistentSource;
  final int id;
  final int shareActivityId;
  final String inviterMemberUId;
  final int inviteCount;
  final int rank;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'shareActivityId': 'shareActivityId',
    'inviterMemberUId': 'inviterMemberUId',
    'inviteCount': 'inviteCount',
    'rank': 'rank',
  };

  factory ShareInviteRankingDto.fromJson(Map<String, dynamic> json) {
    return ShareInviteRankingDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ShareInviteRankingDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'ShareInviteRankingDto.id'),
      shareActivityId: tkwfDecodeInt(json['shareActivityId'], 'ShareInviteRankingDto.shareActivityId'),
      inviterMemberUId: tkwfDecodeString(json['inviterMemberUId'], 'ShareInviteRankingDto.inviterMemberUId'),
      inviteCount: tkwfDecodeInt(json['inviteCount'], 'ShareInviteRankingDto.inviteCount'),
      rank: tkwfDecodeInt(json['rank'], 'ShareInviteRankingDto.rank'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'shareActivityId': shareActivityId,
      'inviterMemberUId': inviterMemberUId,
      'inviteCount': inviteCount,
      'rank': rank,
    };
  }
}

class ShareInviteRankingEdge {
  const ShareInviteRankingEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final ShareInviteRanking? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory ShareInviteRankingEdge.fromJson(Map<String, dynamic> json) {
    return ShareInviteRankingEdge(
      cursor: tkwfDecodeString(json['cursor'], 'ShareInviteRankingEdge.cursor'),
      node: json['node'] == null ? null : ShareInviteRanking.fromJson(tkwfDecodeMap(json['node'], 'ShareInviteRankingEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class ShareInviteRankingFilterInput {
  const ShareInviteRankingFilterInput({
    this.and,
    this.or,
    this.isFromPersistentSource,
    this.id,
    this.shareActivityId,
    this.inviterMemberUId,
    this.inviteCount,
    this.rank,
  });

  final List<ShareInviteRankingFilterInput>? and;
  final List<ShareInviteRankingFilterInput>? or;
  final BooleanOperationFilterInput? isFromPersistentSource;
  final LongOperationFilterInput? id;
  final LongOperationFilterInput? shareActivityId;
  final StringOperationFilterInput? inviterMemberUId;
  final LongOperationFilterInput? inviteCount;
  final LongOperationFilterInput? rank;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'shareActivityId': 'shareActivityId',
    'inviterMemberUId': 'inviterMemberUId',
    'inviteCount': 'inviteCount',
    'rank': 'rank',
  };

  factory ShareInviteRankingFilterInput.fromJson(Map<String, dynamic> json) {
    return ShareInviteRankingFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<ShareInviteRankingFilterInput>(json['and'], 'ShareInviteRankingFilterInput.and', (item, itemPath) => ShareInviteRankingFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<ShareInviteRankingFilterInput>(json['or'], 'ShareInviteRankingFilterInput.or', (item, itemPath) => ShareInviteRankingFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'ShareInviteRankingFilterInput.isFromPersistentSource')),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'ShareInviteRankingFilterInput.id')),
      shareActivityId: json['shareActivityId'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['shareActivityId'], 'ShareInviteRankingFilterInput.shareActivityId')),
      inviterMemberUId: json['inviterMemberUId'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['inviterMemberUId'], 'ShareInviteRankingFilterInput.inviterMemberUId')),
      inviteCount: json['inviteCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['inviteCount'], 'ShareInviteRankingFilterInput.inviteCount')),
      rank: json['rank'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['rank'], 'ShareInviteRankingFilterInput.rank')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
      if (id != null) 'id': id!.toJson(),
      if (shareActivityId != null) 'shareActivityId': shareActivityId!.toJson(),
      if (inviterMemberUId != null) 'inviterMemberUId': inviterMemberUId!.toJson(),
      if (inviteCount != null) 'inviteCount': inviteCount!.toJson(),
      if (rank != null) 'rank': rank!.toJson(),
    };
  }
}

class ShareInviteRankingMaxFields {
  const ShareInviteRankingMaxFields({
    this.id,
    this.shareActivityId,
    this.inviteCount,
    this.rank,
  });

  final String? id;
  final String? shareActivityId;
  final String? inviteCount;
  final String? rank;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'shareActivityId': 'shareActivityId',
    'inviteCount': 'inviteCount',
    'rank': 'rank',
  };

  factory ShareInviteRankingMaxFields.fromJson(Map<String, dynamic> json) {
    return ShareInviteRankingMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'ShareInviteRankingMaxFields.id'),
      shareActivityId: json['shareActivityId'] == null ? null : tkwfDecodeDecimal(json['shareActivityId'], 'ShareInviteRankingMaxFields.shareActivityId'),
      inviteCount: json['inviteCount'] == null ? null : tkwfDecodeDecimal(json['inviteCount'], 'ShareInviteRankingMaxFields.inviteCount'),
      rank: json['rank'] == null ? null : tkwfDecodeDecimal(json['rank'], 'ShareInviteRankingMaxFields.rank'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (shareActivityId != null) 'shareActivityId': shareActivityId,
      if (inviteCount != null) 'inviteCount': inviteCount,
      if (rank != null) 'rank': rank,
    };
  }
}

class ShareInviteRankingMinFields {
  const ShareInviteRankingMinFields({
    this.id,
    this.shareActivityId,
    this.inviteCount,
    this.rank,
  });

  final String? id;
  final String? shareActivityId;
  final String? inviteCount;
  final String? rank;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'shareActivityId': 'shareActivityId',
    'inviteCount': 'inviteCount',
    'rank': 'rank',
  };

  factory ShareInviteRankingMinFields.fromJson(Map<String, dynamic> json) {
    return ShareInviteRankingMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'ShareInviteRankingMinFields.id'),
      shareActivityId: json['shareActivityId'] == null ? null : tkwfDecodeDecimal(json['shareActivityId'], 'ShareInviteRankingMinFields.shareActivityId'),
      inviteCount: json['inviteCount'] == null ? null : tkwfDecodeDecimal(json['inviteCount'], 'ShareInviteRankingMinFields.inviteCount'),
      rank: json['rank'] == null ? null : tkwfDecodeDecimal(json['rank'], 'ShareInviteRankingMinFields.rank'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (shareActivityId != null) 'shareActivityId': shareActivityId,
      if (inviteCount != null) 'inviteCount': inviteCount,
      if (rank != null) 'rank': rank,
    };
  }
}

class ShareInviteRankingSortInput {
  const ShareInviteRankingSortInput({
    this.isFromPersistentSource,
    this.id,
    this.shareActivityId,
    this.inviterMemberUId,
    this.inviteCount,
    this.rank,
  });

  final SortEnumType? isFromPersistentSource;
  final SortEnumType? id;
  final SortEnumType? shareActivityId;
  final SortEnumType? inviterMemberUId;
  final SortEnumType? inviteCount;
  final SortEnumType? rank;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'shareActivityId': 'shareActivityId',
    'inviterMemberUId': 'inviterMemberUId',
    'inviteCount': 'inviteCount',
    'rank': 'rank',
  };

  factory ShareInviteRankingSortInput.fromJson(Map<String, dynamic> json) {
    return ShareInviteRankingSortInput(
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'ShareInviteRankingSortInput.isFromPersistentSource')),
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'ShareInviteRankingSortInput.id')),
      shareActivityId: json['shareActivityId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['shareActivityId'], 'ShareInviteRankingSortInput.shareActivityId')),
      inviterMemberUId: json['inviterMemberUId'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['inviterMemberUId'], 'ShareInviteRankingSortInput.inviterMemberUId')),
      inviteCount: json['inviteCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['inviteCount'], 'ShareInviteRankingSortInput.inviteCount')),
      rank: json['rank'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['rank'], 'ShareInviteRankingSortInput.rank')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
      if (id != null) 'id': id!.toJson(),
      if (shareActivityId != null) 'shareActivityId': shareActivityId!.toJson(),
      if (inviterMemberUId != null) 'inviterMemberUId': inviterMemberUId!.toJson(),
      if (inviteCount != null) 'inviteCount': inviteCount!.toJson(),
      if (rank != null) 'rank': rank!.toJson(),
    };
  }
}

class ShareInviteRankingSumFields {
  const ShareInviteRankingSumFields({
    this.id,
    this.shareActivityId,
    this.inviteCount,
    this.rank,
  });

  final String? id;
  final String? shareActivityId;
  final String? inviteCount;
  final String? rank;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'shareActivityId': 'shareActivityId',
    'inviteCount': 'inviteCount',
    'rank': 'rank',
  };

  factory ShareInviteRankingSumFields.fromJson(Map<String, dynamic> json) {
    return ShareInviteRankingSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'ShareInviteRankingSumFields.id'),
      shareActivityId: json['shareActivityId'] == null ? null : tkwfDecodeDecimal(json['shareActivityId'], 'ShareInviteRankingSumFields.shareActivityId'),
      inviteCount: json['inviteCount'] == null ? null : tkwfDecodeDecimal(json['inviteCount'], 'ShareInviteRankingSumFields.inviteCount'),
      rank: json['rank'] == null ? null : tkwfDecodeDecimal(json['rank'], 'ShareInviteRankingSumFields.rank'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (shareActivityId != null) 'shareActivityId': shareActivityId,
      if (inviteCount != null) 'inviteCount': inviteCount,
      if (rank != null) 'rank': rank,
    };
  }
}

class ShareInviteRecordDto {
  const ShareInviteRecordDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.merchantUId,
    required this.inviterMemberUId,
    this.inviteeMemberUId,
    required this.shareActivityId,
    this.inviteePhone,
    required this.inviteStatus,
    required this.invitedAt,
    this.registeredAt,
    required this.rewardGranted,
    this.rewardGrantedAt,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String merchantUId;
  final String inviterMemberUId;
  final String? inviteeMemberUId;
  final int shareActivityId;
  final String? inviteePhone;
  final InviteStatusEnum inviteStatus;
  final DateTime invitedAt;
  final DateTime? registeredAt;
  final bool rewardGranted;
  final DateTime? rewardGrantedAt;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'merchantUId': 'merchantUId',
    'inviterMemberUId': 'inviterMemberUId',
    'inviteeMemberUId': 'inviteeMemberUId',
    'shareActivityId': 'shareActivityId',
    'inviteePhone': 'inviteePhone',
    'inviteStatus': 'inviteStatus',
    'invitedAt': 'invitedAt',
    'registeredAt': 'registeredAt',
    'rewardGranted': 'rewardGranted',
    'rewardGrantedAt': 'rewardGrantedAt',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory ShareInviteRecordDto.fromJson(Map<String, dynamic> json) {
    return ShareInviteRecordDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'ShareInviteRecordDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'ShareInviteRecordDto.id'),
      merchantUId: tkwfDecodeString(json['merchantUId'], 'ShareInviteRecordDto.merchantUId'),
      inviterMemberUId: tkwfDecodeString(json['inviterMemberUId'], 'ShareInviteRecordDto.inviterMemberUId'),
      inviteeMemberUId: json['inviteeMemberUId'] == null ? null : tkwfDecodeString(json['inviteeMemberUId'], 'ShareInviteRecordDto.inviteeMemberUId'),
      shareActivityId: tkwfDecodeInt(json['shareActivityId'], 'ShareInviteRecordDto.shareActivityId'),
      inviteePhone: json['inviteePhone'] == null ? null : tkwfDecodeString(json['inviteePhone'], 'ShareInviteRecordDto.inviteePhone'),
      inviteStatus: InviteStatusEnum.fromWire(tkwfDecodeString(json['inviteStatus'], 'ShareInviteRecordDto.inviteStatus')),
      invitedAt: tkwfDecodeDateTime(json['invitedAt'], 'ShareInviteRecordDto.invitedAt'),
      registeredAt: json['registeredAt'] == null ? null : tkwfDecodeDateTime(json['registeredAt'], 'ShareInviteRecordDto.registeredAt'),
      rewardGranted: tkwfDecodeBool(json['rewardGranted'], 'ShareInviteRecordDto.rewardGranted'),
      rewardGrantedAt: json['rewardGrantedAt'] == null ? null : tkwfDecodeDateTime(json['rewardGrantedAt'], 'ShareInviteRecordDto.rewardGrantedAt'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'ShareInviteRecordDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'ShareInviteRecordDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'ShareInviteRecordDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'merchantUId': merchantUId,
      'inviterMemberUId': inviterMemberUId,
      if (inviteeMemberUId != null) 'inviteeMemberUId': inviteeMemberUId,
      'shareActivityId': shareActivityId,
      if (inviteePhone != null) 'inviteePhone': inviteePhone,
      'inviteStatus': inviteStatus.toJson(),
      'invitedAt': tkwfEncodeDateTime(invitedAt),
      if (registeredAt != null) 'registeredAt': tkwfEncodeDateTime(registeredAt!),
      'rewardGranted': rewardGranted,
      if (rewardGrantedAt != null) 'rewardGrantedAt': tkwfEncodeDateTime(rewardGrantedAt!),
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class SmsVerifyRequestInput {
  const SmsVerifyRequestInput({
    required this.phone,
    required this.code,
    required this.scene,
  });

  final String phone;
  final String code;
  final String scene;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'phone': 'phone',
    'code': 'code',
    'scene': 'scene',
  };

  factory SmsVerifyRequestInput.fromJson(Map<String, dynamic> json) {
    return SmsVerifyRequestInput(
      phone: tkwfDecodeString(json['phone'], 'SmsVerifyRequestInput.phone'),
      code: tkwfDecodeString(json['code'], 'SmsVerifyRequestInput.code'),
      scene: tkwfDecodeString(json['scene'], 'SmsVerifyRequestInput.scene'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'phone': phone,
      'code': code,
      'scene': scene,
    };
  }
}

class SmsVerifyResponse {
  const SmsVerifyResponse({
    required this.verified,
  });

  final bool verified;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'verified': 'verified',
  };

  factory SmsVerifyResponse.fromJson(Map<String, dynamic> json) {
    return SmsVerifyResponse(
      verified: tkwfDecodeBool(json['verified'], 'SmsVerifyResponse.verified'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'verified': verified,
    };
  }
}

class StoreCount {
  const StoreCount({
    required this.id,
    required this.totalStoreCount,
    required this.isFromPersistentSource,
  });

  final int id;
  final int totalStoreCount;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalStoreCount': 'totalStoreCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory StoreCount.fromJson(Map<String, dynamic> json) {
    return StoreCount(
      id: tkwfDecodeInt(json['id'], 'StoreCount.id'),
      totalStoreCount: tkwfDecodeInt(json['totalStoreCount'], 'StoreCount.totalStoreCount'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'StoreCount.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'totalStoreCount': totalStoreCount,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class StoreCountAggregate {
  const StoreCountAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final StoreCountSumFields? sum;
  final StoreCountAvgFields? avg;
  final StoreCountMinFields? min;
  final StoreCountMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory StoreCountAggregate.fromJson(Map<String, dynamic> json) {
    return StoreCountAggregate(
      count: tkwfDecodeInt(json['count'], 'StoreCountAggregate.count'),
      sum: json['sum'] == null ? null : StoreCountSumFields.fromJson(tkwfDecodeMap(json['sum'], 'StoreCountAggregate.sum')),
      avg: json['avg'] == null ? null : StoreCountAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'StoreCountAggregate.avg')),
      min: json['min'] == null ? null : StoreCountMinFields.fromJson(tkwfDecodeMap(json['min'], 'StoreCountAggregate.min')),
      max: json['max'] == null ? null : StoreCountMaxFields.fromJson(tkwfDecodeMap(json['max'], 'StoreCountAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class StoreCountAvgFields {
  const StoreCountAvgFields({
    this.id,
    this.totalStoreCount,
  });

  final String? id;
  final String? totalStoreCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalStoreCount': 'totalStoreCount',
  };

  factory StoreCountAvgFields.fromJson(Map<String, dynamic> json) {
    return StoreCountAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'StoreCountAvgFields.id'),
      totalStoreCount: json['totalStoreCount'] == null ? null : tkwfDecodeDecimal(json['totalStoreCount'], 'StoreCountAvgFields.totalStoreCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalStoreCount != null) 'totalStoreCount': totalStoreCount,
    };
  }
}

class StoreCountConnection {
  const StoreCountConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<StoreCountEdge>? edges;
  final List<StoreCount?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory StoreCountConnection.fromJson(Map<String, dynamic> json) {
    return StoreCountConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'StoreCountConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<StoreCountEdge>(json['edges'], 'StoreCountConnection.edges', (item, itemPath) => StoreCountEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<StoreCount?>(json['nodes'], 'StoreCountConnection.nodes', (item, itemPath) => item == null ? null : StoreCount.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'StoreCountConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class StoreCountDto {
  const StoreCountDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.totalStoreCount,
  });

  final bool isFromPersistentSource;
  final int id;
  final int totalStoreCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'totalStoreCount': 'totalStoreCount',
  };

  factory StoreCountDto.fromJson(Map<String, dynamic> json) {
    return StoreCountDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'StoreCountDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'StoreCountDto.id'),
      totalStoreCount: tkwfDecodeInt(json['totalStoreCount'], 'StoreCountDto.totalStoreCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'totalStoreCount': totalStoreCount,
    };
  }
}

class StoreCountEdge {
  const StoreCountEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final StoreCount? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory StoreCountEdge.fromJson(Map<String, dynamic> json) {
    return StoreCountEdge(
      cursor: tkwfDecodeString(json['cursor'], 'StoreCountEdge.cursor'),
      node: json['node'] == null ? null : StoreCount.fromJson(tkwfDecodeMap(json['node'], 'StoreCountEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class StoreCountFilterInput {
  const StoreCountFilterInput({
    this.and,
    this.or,
    this.id,
    this.totalStoreCount,
    this.isFromPersistentSource,
  });

  final List<StoreCountFilterInput>? and;
  final List<StoreCountFilterInput>? or;
  final LongOperationFilterInput? id;
  final LongOperationFilterInput? totalStoreCount;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'totalStoreCount': 'totalStoreCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory StoreCountFilterInput.fromJson(Map<String, dynamic> json) {
    return StoreCountFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<StoreCountFilterInput>(json['and'], 'StoreCountFilterInput.and', (item, itemPath) => StoreCountFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<StoreCountFilterInput>(json['or'], 'StoreCountFilterInput.or', (item, itemPath) => StoreCountFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'StoreCountFilterInput.id')),
      totalStoreCount: json['totalStoreCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['totalStoreCount'], 'StoreCountFilterInput.totalStoreCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'StoreCountFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (totalStoreCount != null) 'totalStoreCount': totalStoreCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class StoreCountMaxFields {
  const StoreCountMaxFields({
    this.id,
    this.totalStoreCount,
  });

  final String? id;
  final String? totalStoreCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalStoreCount': 'totalStoreCount',
  };

  factory StoreCountMaxFields.fromJson(Map<String, dynamic> json) {
    return StoreCountMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'StoreCountMaxFields.id'),
      totalStoreCount: json['totalStoreCount'] == null ? null : tkwfDecodeDecimal(json['totalStoreCount'], 'StoreCountMaxFields.totalStoreCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalStoreCount != null) 'totalStoreCount': totalStoreCount,
    };
  }
}

class StoreCountMinFields {
  const StoreCountMinFields({
    this.id,
    this.totalStoreCount,
  });

  final String? id;
  final String? totalStoreCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalStoreCount': 'totalStoreCount',
  };

  factory StoreCountMinFields.fromJson(Map<String, dynamic> json) {
    return StoreCountMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'StoreCountMinFields.id'),
      totalStoreCount: json['totalStoreCount'] == null ? null : tkwfDecodeDecimal(json['totalStoreCount'], 'StoreCountMinFields.totalStoreCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalStoreCount != null) 'totalStoreCount': totalStoreCount,
    };
  }
}

class StoreCountSortInput {
  const StoreCountSortInput({
    this.id,
    this.totalStoreCount,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? totalStoreCount;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalStoreCount': 'totalStoreCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory StoreCountSortInput.fromJson(Map<String, dynamic> json) {
    return StoreCountSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'StoreCountSortInput.id')),
      totalStoreCount: json['totalStoreCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['totalStoreCount'], 'StoreCountSortInput.totalStoreCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'StoreCountSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (totalStoreCount != null) 'totalStoreCount': totalStoreCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class StoreCountSumFields {
  const StoreCountSumFields({
    this.id,
    this.totalStoreCount,
  });

  final String? id;
  final String? totalStoreCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'totalStoreCount': 'totalStoreCount',
  };

  factory StoreCountSumFields.fromJson(Map<String, dynamic> json) {
    return StoreCountSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'StoreCountSumFields.id'),
      totalStoreCount: json['totalStoreCount'] == null ? null : tkwfDecodeDecimal(json['totalStoreCount'], 'StoreCountSumFields.totalStoreCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (totalStoreCount != null) 'totalStoreCount': totalStoreCount,
    };
  }
}

class StoreInfo {
  const StoreInfo({
    required this.id,
    required this.uId,
    required this.name,
    required this.isMainStore,
    required this.contactName,
    required this.contactPhone,
    required this.businessTime,
    required this.crossNightHour,
    required this.address,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
    required this.isFromPersistentSource,
  });

  final int id;
  final String uId;
  final String name;
  final bool isMainStore;
  final String contactName;
  final String contactPhone;
  final String businessTime;
  final int crossNightHour;
  final String address;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'name': 'name',
    'isMainStore': 'isMainStore',
    'contactName': 'contactName',
    'contactPhone': 'contactPhone',
    'businessTime': 'businessTime',
    'crossNightHour': 'crossNightHour',
    'address': 'address',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory StoreInfo.fromJson(Map<String, dynamic> json) {
    return StoreInfo(
      id: tkwfDecodeInt(json['id'], 'StoreInfo.id'),
      uId: tkwfDecodeString(json['uId'], 'StoreInfo.uId'),
      name: tkwfDecodeString(json['name'], 'StoreInfo.name'),
      isMainStore: tkwfDecodeBool(json['isMainStore'], 'StoreInfo.isMainStore'),
      contactName: tkwfDecodeString(json['contactName'], 'StoreInfo.contactName'),
      contactPhone: tkwfDecodeString(json['contactPhone'], 'StoreInfo.contactPhone'),
      businessTime: tkwfDecodeString(json['businessTime'], 'StoreInfo.businessTime'),
      crossNightHour: tkwfDecodeInt(json['crossNightHour'], 'StoreInfo.crossNightHour'),
      address: tkwfDecodeString(json['address'], 'StoreInfo.address'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'StoreInfo.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'StoreInfo.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'StoreInfo.isDeleted'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'StoreInfo.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'uId': uId,
      'name': name,
      'isMainStore': isMainStore,
      'contactName': contactName,
      'contactPhone': contactPhone,
      'businessTime': businessTime,
      'crossNightHour': crossNightHour,
      'address': address,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class StoreInfoDto {
  const StoreInfoDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.uId,
    required this.name,
    required this.isMainStore,
    required this.contactName,
    required this.contactPhone,
    required this.businessTime,
    required this.crossNightHour,
    required this.address,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
  });

  final bool isFromPersistentSource;
  final int id;
  final String uId;
  final String name;
  final bool isMainStore;
  final String contactName;
  final String contactPhone;
  final String businessTime;
  final int crossNightHour;
  final String address;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'uId': 'uId',
    'name': 'name',
    'isMainStore': 'isMainStore',
    'contactName': 'contactName',
    'contactPhone': 'contactPhone',
    'businessTime': 'businessTime',
    'crossNightHour': 'crossNightHour',
    'address': 'address',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
  };

  factory StoreInfoDto.fromJson(Map<String, dynamic> json) {
    return StoreInfoDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'StoreInfoDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'StoreInfoDto.id'),
      uId: tkwfDecodeString(json['uId'], 'StoreInfoDto.uId'),
      name: tkwfDecodeString(json['name'], 'StoreInfoDto.name'),
      isMainStore: tkwfDecodeBool(json['isMainStore'], 'StoreInfoDto.isMainStore'),
      contactName: tkwfDecodeString(json['contactName'], 'StoreInfoDto.contactName'),
      contactPhone: tkwfDecodeString(json['contactPhone'], 'StoreInfoDto.contactPhone'),
      businessTime: tkwfDecodeString(json['businessTime'], 'StoreInfoDto.businessTime'),
      crossNightHour: tkwfDecodeInt(json['crossNightHour'], 'StoreInfoDto.crossNightHour'),
      address: tkwfDecodeString(json['address'], 'StoreInfoDto.address'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'StoreInfoDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'StoreInfoDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'StoreInfoDto.isDeleted'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'uId': uId,
      'name': name,
      'isMainStore': isMainStore,
      'contactName': contactName,
      'contactPhone': contactPhone,
      'businessTime': businessTime,
      'crossNightHour': crossNightHour,
      'address': address,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
    };
  }
}

class StoreInfoInput {
  const StoreInfoInput({
    required this.id,
    required this.uId,
    required this.name,
    required this.isMainStore,
    required this.contactName,
    required this.contactPhone,
    required this.businessTime,
    required this.crossNightHour,
    required this.address,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
    required this.isFromPersistentSource,
  });

  final int id;
  final String uId;
  final String name;
  final bool isMainStore;
  final String contactName;
  final String contactPhone;
  final String businessTime;
  final int crossNightHour;
  final String address;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'uId': 'uId',
    'name': 'name',
    'isMainStore': 'isMainStore',
    'contactName': 'contactName',
    'contactPhone': 'contactPhone',
    'businessTime': 'businessTime',
    'crossNightHour': 'crossNightHour',
    'address': 'address',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory StoreInfoInput.fromJson(Map<String, dynamic> json) {
    return StoreInfoInput(
      id: tkwfDecodeInt(json['id'], 'StoreInfoInput.id'),
      uId: tkwfDecodeString(json['uId'], 'StoreInfoInput.uId'),
      name: tkwfDecodeString(json['name'], 'StoreInfoInput.name'),
      isMainStore: tkwfDecodeBool(json['isMainStore'], 'StoreInfoInput.isMainStore'),
      contactName: tkwfDecodeString(json['contactName'], 'StoreInfoInput.contactName'),
      contactPhone: tkwfDecodeString(json['contactPhone'], 'StoreInfoInput.contactPhone'),
      businessTime: tkwfDecodeString(json['businessTime'], 'StoreInfoInput.businessTime'),
      crossNightHour: tkwfDecodeInt(json['crossNightHour'], 'StoreInfoInput.crossNightHour'),
      address: tkwfDecodeString(json['address'], 'StoreInfoInput.address'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'StoreInfoInput.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'StoreInfoInput.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'StoreInfoInput.isDeleted'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'StoreInfoInput.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'uId': uId,
      'name': name,
      'isMainStore': isMainStore,
      'contactName': contactName,
      'contactPhone': contactPhone,
      'businessTime': businessTime,
      'crossNightHour': crossNightHour,
      'address': address,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class StoreListResponseDto {
  const StoreListResponseDto({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.total,
  });

  final List<StoreInfoDto> items;
  final int page;
  final int pageSize;
  final int total;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'items': 'items',
    'page': 'page',
    'pageSize': 'pageSize',
    'total': 'total',
  };

  factory StoreListResponseDto.fromJson(Map<String, dynamic> json) {
    return StoreListResponseDto(
      items: tkwfDecodeListOf<StoreInfoDto>(json['items'], 'StoreListResponseDto.items', (item, itemPath) => StoreInfoDto.fromJson(tkwfDecodeMap(item, itemPath))),
      page: tkwfDecodeInt(json['page'], 'StoreListResponseDto.page'),
      pageSize: tkwfDecodeInt(json['pageSize'], 'StoreListResponseDto.pageSize'),
      total: tkwfDecodeInt(json['total'], 'StoreListResponseDto.total'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'items': items.map((e) => e.toJson()).toList(),
      'page': page,
      'pageSize': pageSize,
      'total': total,
    };
  }
}

class StoreOperationRankingDto {
  const StoreOperationRankingDto({
    required this.rank,
    required this.storeName,
    required this.salesAmount,
    required this.orderCount,
    required this.avgOrderValue,
  });

  final int rank;
  final String storeName;
  final String salesAmount;
  final int orderCount;
  final String avgOrderValue;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'rank': 'rank',
    'storeName': 'storeName',
    'salesAmount': 'salesAmount',
    'orderCount': 'orderCount',
    'avgOrderValue': 'avgOrderValue',
  };

  factory StoreOperationRankingDto.fromJson(Map<String, dynamic> json) {
    return StoreOperationRankingDto(
      rank: tkwfDecodeInt(json['rank'], 'StoreOperationRankingDto.rank'),
      storeName: tkwfDecodeString(json['storeName'], 'StoreOperationRankingDto.storeName'),
      salesAmount: tkwfDecodeDecimal(json['salesAmount'], 'StoreOperationRankingDto.salesAmount'),
      orderCount: tkwfDecodeInt(json['orderCount'], 'StoreOperationRankingDto.orderCount'),
      avgOrderValue: tkwfDecodeDecimal(json['avgOrderValue'], 'StoreOperationRankingDto.avgOrderValue'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'rank': rank,
      'storeName': storeName,
      'salesAmount': salesAmount,
      'orderCount': orderCount,
      'avgOrderValue': avgOrderValue,
    };
  }
}

class StoreRankingView {
  const StoreRankingView({
    required this.id,
    required this.bizDate,
    required this.storeUid,
    required this.storeName,
    required this.salesAmount,
    required this.orderCount,
    required this.isFromPersistentSource,
  });

  final int id;
  final String bizDate;
  final String storeUid;
  final String storeName;
  final String salesAmount;
  final int orderCount;
  final bool isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'bizDate': 'bizDate',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'salesAmount': 'salesAmount',
    'orderCount': 'orderCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory StoreRankingView.fromJson(Map<String, dynamic> json) {
    return StoreRankingView(
      id: tkwfDecodeInt(json['id'], 'StoreRankingView.id'),
      bizDate: tkwfDecodeString(json['bizDate'], 'StoreRankingView.bizDate'),
      storeUid: tkwfDecodeString(json['storeUid'], 'StoreRankingView.storeUid'),
      storeName: tkwfDecodeString(json['storeName'], 'StoreRankingView.storeName'),
      salesAmount: tkwfDecodeDecimal(json['salesAmount'], 'StoreRankingView.salesAmount'),
      orderCount: tkwfDecodeInt(json['orderCount'], 'StoreRankingView.orderCount'),
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'StoreRankingView.isFromPersistentSource'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'bizDate': bizDate,
      'storeUid': storeUid,
      'storeName': storeName,
      'salesAmount': salesAmount,
      'orderCount': orderCount,
      'isFromPersistentSource': isFromPersistentSource,
    };
  }
}

class StoreRankingViewAggregate {
  const StoreRankingViewAggregate({
    required this.count,
    this.sum,
    this.avg,
    this.min,
    this.max,
  });

  final int count;
  final StoreRankingViewSumFields? sum;
  final StoreRankingViewAvgFields? avg;
  final StoreRankingViewMinFields? min;
  final StoreRankingViewMaxFields? max;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'count': 'count',
    'sum': 'sum',
    'avg': 'avg',
    'min': 'min',
    'max': 'max',
  };

  factory StoreRankingViewAggregate.fromJson(Map<String, dynamic> json) {
    return StoreRankingViewAggregate(
      count: tkwfDecodeInt(json['count'], 'StoreRankingViewAggregate.count'),
      sum: json['sum'] == null ? null : StoreRankingViewSumFields.fromJson(tkwfDecodeMap(json['sum'], 'StoreRankingViewAggregate.sum')),
      avg: json['avg'] == null ? null : StoreRankingViewAvgFields.fromJson(tkwfDecodeMap(json['avg'], 'StoreRankingViewAggregate.avg')),
      min: json['min'] == null ? null : StoreRankingViewMinFields.fromJson(tkwfDecodeMap(json['min'], 'StoreRankingViewAggregate.min')),
      max: json['max'] == null ? null : StoreRankingViewMaxFields.fromJson(tkwfDecodeMap(json['max'], 'StoreRankingViewAggregate.max')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'count': count,
      if (sum != null) 'sum': sum!.toJson(),
      if (avg != null) 'avg': avg!.toJson(),
      if (min != null) 'min': min!.toJson(),
      if (max != null) 'max': max!.toJson(),
    };
  }
}

class StoreRankingViewAvgFields {
  const StoreRankingViewAvgFields({
    this.id,
    this.salesAmount,
    this.orderCount,
  });

  final String? id;
  final String? salesAmount;
  final String? orderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'salesAmount': 'salesAmount',
    'orderCount': 'orderCount',
  };

  factory StoreRankingViewAvgFields.fromJson(Map<String, dynamic> json) {
    return StoreRankingViewAvgFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'StoreRankingViewAvgFields.id'),
      salesAmount: json['salesAmount'] == null ? null : tkwfDecodeDecimal(json['salesAmount'], 'StoreRankingViewAvgFields.salesAmount'),
      orderCount: json['orderCount'] == null ? null : tkwfDecodeDecimal(json['orderCount'], 'StoreRankingViewAvgFields.orderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (salesAmount != null) 'salesAmount': salesAmount,
      if (orderCount != null) 'orderCount': orderCount,
    };
  }
}

class StoreRankingViewConnection {
  const StoreRankingViewConnection({
    required this.pageInfo,
    this.edges,
    this.nodes,
    required this.totalCount,
  });

  final PageInfo pageInfo;
  final List<StoreRankingViewEdge>? edges;
  final List<StoreRankingView?>? nodes;
  final int totalCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'pageInfo': 'pageInfo',
    'edges': 'edges',
    'nodes': 'nodes',
    'totalCount': 'totalCount',
  };

  factory StoreRankingViewConnection.fromJson(Map<String, dynamic> json) {
    return StoreRankingViewConnection(
      pageInfo: PageInfo.fromJson(tkwfDecodeMap(json['pageInfo'], 'StoreRankingViewConnection.pageInfo')),
      edges: json['edges'] == null ? null : tkwfDecodeListOf<StoreRankingViewEdge>(json['edges'], 'StoreRankingViewConnection.edges', (item, itemPath) => StoreRankingViewEdge.fromJson(tkwfDecodeMap(item, itemPath))),
      nodes: json['nodes'] == null ? null : tkwfDecodeListOf<StoreRankingView?>(json['nodes'], 'StoreRankingViewConnection.nodes', (item, itemPath) => item == null ? null : StoreRankingView.fromJson(tkwfDecodeMap(item, itemPath))),
      totalCount: tkwfDecodeInt(json['totalCount'], 'StoreRankingViewConnection.totalCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageInfo': pageInfo.toJson(),
      if (edges != null) 'edges': edges!.map((e) => e.toJson()).toList(),
      if (nodes != null) 'nodes': nodes!.map((e) => e?.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class StoreRankingViewDto {
  const StoreRankingViewDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.bizDate,
    required this.storeUid,
    required this.storeName,
    required this.salesAmount,
    required this.orderCount,
  });

  final bool isFromPersistentSource;
  final int id;
  final String bizDate;
  final String storeUid;
  final String storeName;
  final String salesAmount;
  final int orderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'bizDate': 'bizDate',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'salesAmount': 'salesAmount',
    'orderCount': 'orderCount',
  };

  factory StoreRankingViewDto.fromJson(Map<String, dynamic> json) {
    return StoreRankingViewDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'StoreRankingViewDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'StoreRankingViewDto.id'),
      bizDate: tkwfDecodeString(json['bizDate'], 'StoreRankingViewDto.bizDate'),
      storeUid: tkwfDecodeString(json['storeUid'], 'StoreRankingViewDto.storeUid'),
      storeName: tkwfDecodeString(json['storeName'], 'StoreRankingViewDto.storeName'),
      salesAmount: tkwfDecodeDecimal(json['salesAmount'], 'StoreRankingViewDto.salesAmount'),
      orderCount: tkwfDecodeInt(json['orderCount'], 'StoreRankingViewDto.orderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'bizDate': bizDate,
      'storeUid': storeUid,
      'storeName': storeName,
      'salesAmount': salesAmount,
      'orderCount': orderCount,
    };
  }
}

class StoreRankingViewEdge {
  const StoreRankingViewEdge({
    required this.cursor,
    this.node,
  });

  final String cursor;
  final StoreRankingView? node;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'cursor': 'cursor',
    'node': 'node',
  };

  factory StoreRankingViewEdge.fromJson(Map<String, dynamic> json) {
    return StoreRankingViewEdge(
      cursor: tkwfDecodeString(json['cursor'], 'StoreRankingViewEdge.cursor'),
      node: json['node'] == null ? null : StoreRankingView.fromJson(tkwfDecodeMap(json['node'], 'StoreRankingViewEdge.node')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'cursor': cursor,
      if (node != null) 'node': node!.toJson(),
    };
  }
}

class StoreRankingViewFilterInput {
  const StoreRankingViewFilterInput({
    this.and,
    this.or,
    this.id,
    this.bizDate,
    this.storeUid,
    this.storeName,
    this.salesAmount,
    this.orderCount,
    this.isFromPersistentSource,
  });

  final List<StoreRankingViewFilterInput>? and;
  final List<StoreRankingViewFilterInput>? or;
  final LongOperationFilterInput? id;
  final LocalDateOperationFilterInput? bizDate;
  final StringOperationFilterInput? storeUid;
  final StringOperationFilterInput? storeName;
  final DecimalOperationFilterInput? salesAmount;
  final LongOperationFilterInput? orderCount;
  final BooleanOperationFilterInput? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'id': 'id',
    'bizDate': 'bizDate',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'salesAmount': 'salesAmount',
    'orderCount': 'orderCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory StoreRankingViewFilterInput.fromJson(Map<String, dynamic> json) {
    return StoreRankingViewFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<StoreRankingViewFilterInput>(json['and'], 'StoreRankingViewFilterInput.and', (item, itemPath) => StoreRankingViewFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<StoreRankingViewFilterInput>(json['or'], 'StoreRankingViewFilterInput.or', (item, itemPath) => StoreRankingViewFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      id: json['id'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['id'], 'StoreRankingViewFilterInput.id')),
      bizDate: json['bizDate'] == null ? null : LocalDateOperationFilterInput.fromJson(tkwfDecodeMap(json['bizDate'], 'StoreRankingViewFilterInput.bizDate')),
      storeUid: json['storeUid'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['storeUid'], 'StoreRankingViewFilterInput.storeUid')),
      storeName: json['storeName'] == null ? null : StringOperationFilterInput.fromJson(tkwfDecodeMap(json['storeName'], 'StoreRankingViewFilterInput.storeName')),
      salesAmount: json['salesAmount'] == null ? null : DecimalOperationFilterInput.fromJson(tkwfDecodeMap(json['salesAmount'], 'StoreRankingViewFilterInput.salesAmount')),
      orderCount: json['orderCount'] == null ? null : LongOperationFilterInput.fromJson(tkwfDecodeMap(json['orderCount'], 'StoreRankingViewFilterInput.orderCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : BooleanOperationFilterInput.fromJson(tkwfDecodeMap(json['isFromPersistentSource'], 'StoreRankingViewFilterInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (id != null) 'id': id!.toJson(),
      if (bizDate != null) 'bizDate': bizDate!.toJson(),
      if (storeUid != null) 'storeUid': storeUid!.toJson(),
      if (storeName != null) 'storeName': storeName!.toJson(),
      if (salesAmount != null) 'salesAmount': salesAmount!.toJson(),
      if (orderCount != null) 'orderCount': orderCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class StoreRankingViewMaxFields {
  const StoreRankingViewMaxFields({
    this.id,
    this.salesAmount,
    this.orderCount,
  });

  final String? id;
  final String? salesAmount;
  final String? orderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'salesAmount': 'salesAmount',
    'orderCount': 'orderCount',
  };

  factory StoreRankingViewMaxFields.fromJson(Map<String, dynamic> json) {
    return StoreRankingViewMaxFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'StoreRankingViewMaxFields.id'),
      salesAmount: json['salesAmount'] == null ? null : tkwfDecodeDecimal(json['salesAmount'], 'StoreRankingViewMaxFields.salesAmount'),
      orderCount: json['orderCount'] == null ? null : tkwfDecodeDecimal(json['orderCount'], 'StoreRankingViewMaxFields.orderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (salesAmount != null) 'salesAmount': salesAmount,
      if (orderCount != null) 'orderCount': orderCount,
    };
  }
}

class StoreRankingViewMinFields {
  const StoreRankingViewMinFields({
    this.id,
    this.salesAmount,
    this.orderCount,
  });

  final String? id;
  final String? salesAmount;
  final String? orderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'salesAmount': 'salesAmount',
    'orderCount': 'orderCount',
  };

  factory StoreRankingViewMinFields.fromJson(Map<String, dynamic> json) {
    return StoreRankingViewMinFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'StoreRankingViewMinFields.id'),
      salesAmount: json['salesAmount'] == null ? null : tkwfDecodeDecimal(json['salesAmount'], 'StoreRankingViewMinFields.salesAmount'),
      orderCount: json['orderCount'] == null ? null : tkwfDecodeDecimal(json['orderCount'], 'StoreRankingViewMinFields.orderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (salesAmount != null) 'salesAmount': salesAmount,
      if (orderCount != null) 'orderCount': orderCount,
    };
  }
}

class StoreRankingViewSortInput {
  const StoreRankingViewSortInput({
    this.id,
    this.bizDate,
    this.storeUid,
    this.storeName,
    this.salesAmount,
    this.orderCount,
    this.isFromPersistentSource,
  });

  final SortEnumType? id;
  final SortEnumType? bizDate;
  final SortEnumType? storeUid;
  final SortEnumType? storeName;
  final SortEnumType? salesAmount;
  final SortEnumType? orderCount;
  final SortEnumType? isFromPersistentSource;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'bizDate': 'bizDate',
    'storeUid': 'storeUid',
    'storeName': 'storeName',
    'salesAmount': 'salesAmount',
    'orderCount': 'orderCount',
    'isFromPersistentSource': 'isFromPersistentSource',
  };

  factory StoreRankingViewSortInput.fromJson(Map<String, dynamic> json) {
    return StoreRankingViewSortInput(
      id: json['id'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['id'], 'StoreRankingViewSortInput.id')),
      bizDate: json['bizDate'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['bizDate'], 'StoreRankingViewSortInput.bizDate')),
      storeUid: json['storeUid'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['storeUid'], 'StoreRankingViewSortInput.storeUid')),
      storeName: json['storeName'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['storeName'], 'StoreRankingViewSortInput.storeName')),
      salesAmount: json['salesAmount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['salesAmount'], 'StoreRankingViewSortInput.salesAmount')),
      orderCount: json['orderCount'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['orderCount'], 'StoreRankingViewSortInput.orderCount')),
      isFromPersistentSource: json['isFromPersistentSource'] == null ? null : SortEnumType.fromWire(tkwfDecodeString(json['isFromPersistentSource'], 'StoreRankingViewSortInput.isFromPersistentSource')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id!.toJson(),
      if (bizDate != null) 'bizDate': bizDate!.toJson(),
      if (storeUid != null) 'storeUid': storeUid!.toJson(),
      if (storeName != null) 'storeName': storeName!.toJson(),
      if (salesAmount != null) 'salesAmount': salesAmount!.toJson(),
      if (orderCount != null) 'orderCount': orderCount!.toJson(),
      if (isFromPersistentSource != null) 'isFromPersistentSource': isFromPersistentSource!.toJson(),
    };
  }
}

class StoreRankingViewSumFields {
  const StoreRankingViewSumFields({
    this.id,
    this.salesAmount,
    this.orderCount,
  });

  final String? id;
  final String? salesAmount;
  final String? orderCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'salesAmount': 'salesAmount',
    'orderCount': 'orderCount',
  };

  factory StoreRankingViewSumFields.fromJson(Map<String, dynamic> json) {
    return StoreRankingViewSumFields(
      id: json['id'] == null ? null : tkwfDecodeDecimal(json['id'], 'StoreRankingViewSumFields.id'),
      salesAmount: json['salesAmount'] == null ? null : tkwfDecodeDecimal(json['salesAmount'], 'StoreRankingViewSumFields.salesAmount'),
      orderCount: json['orderCount'] == null ? null : tkwfDecodeDecimal(json['orderCount'], 'StoreRankingViewSumFields.orderCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      if (salesAmount != null) 'salesAmount': salesAmount,
      if (orderCount != null) 'orderCount': orderCount,
    };
  }
}

class StringOperationFilterInput {
  const StringOperationFilterInput({
    this.and,
    this.or,
    this.eq,
    this.neq,
    this.contains,
    this.ncontains,
    this.in_,
    this.nin,
    this.startsWith,
    this.nstartsWith,
    this.endsWith,
    this.nendsWith,
  });

  final List<StringOperationFilterInput>? and;
  final List<StringOperationFilterInput>? or;
  final String? eq;
  final String? neq;
  final String? contains;
  final String? ncontains;
  final List<String?>? in_;
  final List<String?>? nin;
  final String? startsWith;
  final String? nstartsWith;
  final String? endsWith;
  final String? nendsWith;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'and': 'and',
    'or': 'or',
    'eq': 'eq',
    'neq': 'neq',
    'contains': 'contains',
    'ncontains': 'ncontains',
    'in_': 'in',
    'nin': 'nin',
    'startsWith': 'startsWith',
    'nstartsWith': 'nstartsWith',
    'endsWith': 'endsWith',
    'nendsWith': 'nendsWith',
  };

  factory StringOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return StringOperationFilterInput(
      and: json['and'] == null ? null : tkwfDecodeListOf<StringOperationFilterInput>(json['and'], 'StringOperationFilterInput.and', (item, itemPath) => StringOperationFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      or: json['or'] == null ? null : tkwfDecodeListOf<StringOperationFilterInput>(json['or'], 'StringOperationFilterInput.or', (item, itemPath) => StringOperationFilterInput.fromJson(tkwfDecodeMap(item, itemPath))),
      eq: json['eq'] == null ? null : tkwfDecodeString(json['eq'], 'StringOperationFilterInput.eq'),
      neq: json['neq'] == null ? null : tkwfDecodeString(json['neq'], 'StringOperationFilterInput.neq'),
      contains: json['contains'] == null ? null : tkwfDecodeString(json['contains'], 'StringOperationFilterInput.contains'),
      ncontains: json['ncontains'] == null ? null : tkwfDecodeString(json['ncontains'], 'StringOperationFilterInput.ncontains'),
      in_: json['in'] == null ? null : tkwfDecodeListOf<String?>(json['in'], 'StringOperationFilterInput.in', (item, itemPath) => item == null ? null : tkwfDecodeString(item, itemPath)),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<String?>(json['nin'], 'StringOperationFilterInput.nin', (item, itemPath) => item == null ? null : tkwfDecodeString(item, itemPath)),
      startsWith: json['startsWith'] == null ? null : tkwfDecodeString(json['startsWith'], 'StringOperationFilterInput.startsWith'),
      nstartsWith: json['nstartsWith'] == null ? null : tkwfDecodeString(json['nstartsWith'], 'StringOperationFilterInput.nstartsWith'),
      endsWith: json['endsWith'] == null ? null : tkwfDecodeString(json['endsWith'], 'StringOperationFilterInput.endsWith'),
      nendsWith: json['nendsWith'] == null ? null : tkwfDecodeString(json['nendsWith'], 'StringOperationFilterInput.nendsWith'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (and != null) 'and': and!.map((e) => e.toJson()).toList(),
      if (or != null) 'or': or!.map((e) => e.toJson()).toList(),
      if (eq != null) 'eq': eq,
      if (neq != null) 'neq': neq,
      if (contains != null) 'contains': contains,
      if (ncontains != null) 'ncontains': ncontains,
      if (in_ != null) 'in': in_,
      if (nin != null) 'nin': nin,
      if (startsWith != null) 'startsWith': startsWith,
      if (nstartsWith != null) 'nstartsWith': nstartsWith,
      if (endsWith != null) 'endsWith': endsWith,
      if (nendsWith != null) 'nendsWith': nendsWith,
    };
  }
}

class SubmitShareRequestDtoInput {
  const SubmitShareRequestDtoInput({
    required this.memberUId,
    required this.shareActivityId,
    required this.sharePlatform,
    required this.shareResult,
  });

  final String memberUId;
  final int shareActivityId;
  final String sharePlatform;
  final String shareResult;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'memberUId': 'memberUId',
    'shareActivityId': 'shareActivityId',
    'sharePlatform': 'sharePlatform',
    'shareResult': 'shareResult',
  };

  factory SubmitShareRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return SubmitShareRequestDtoInput(
      memberUId: tkwfDecodeString(json['memberUId'], 'SubmitShareRequestDtoInput.memberUId'),
      shareActivityId: tkwfDecodeInt(json['shareActivityId'], 'SubmitShareRequestDtoInput.shareActivityId'),
      sharePlatform: tkwfDecodeString(json['sharePlatform'], 'SubmitShareRequestDtoInput.sharePlatform'),
      shareResult: tkwfDecodeString(json['shareResult'], 'SubmitShareRequestDtoInput.shareResult'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'memberUId': memberUId,
      'shareActivityId': shareActivityId,
      'sharePlatform': sharePlatform,
      'shareResult': shareResult,
    };
  }
}

class SubmitShareResponseDto {
  const SubmitShareResponseDto({
    required this.success,
    this.errorMessage,
  });

  final bool success;
  final String? errorMessage;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'success': 'success',
    'errorMessage': 'errorMessage',
  };

  factory SubmitShareResponseDto.fromJson(Map<String, dynamic> json) {
    return SubmitShareResponseDto(
      success: tkwfDecodeBool(json['success'], 'SubmitShareResponseDto.success'),
      errorMessage: json['errorMessage'] == null ? null : tkwfDecodeString(json['errorMessage'], 'SubmitShareResponseDto.errorMessage'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'success': success,
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }
}

class SubscriptionStatPointDto {
  const SubscriptionStatPointDto({
    required this.date,
    required this.newFollows,
    required this.unsubscribes,
    required this.netGrowth,
    this.source,
  });

  final DateTime date;
  final int newFollows;
  final int unsubscribes;
  final int netGrowth;
  final String? source;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'date': 'date',
    'newFollows': 'newFollows',
    'unsubscribes': 'unsubscribes',
    'netGrowth': 'netGrowth',
    'source': 'source',
  };

  factory SubscriptionStatPointDto.fromJson(Map<String, dynamic> json) {
    return SubscriptionStatPointDto(
      date: tkwfDecodeDateTime(json['date'], 'SubscriptionStatPointDto.date'),
      newFollows: tkwfDecodeInt(json['newFollows'], 'SubscriptionStatPointDto.newFollows'),
      unsubscribes: tkwfDecodeInt(json['unsubscribes'], 'SubscriptionStatPointDto.unsubscribes'),
      netGrowth: tkwfDecodeInt(json['netGrowth'], 'SubscriptionStatPointDto.netGrowth'),
      source: json['source'] == null ? null : tkwfDecodeString(json['source'], 'SubscriptionStatPointDto.source'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'date': tkwfEncodeDateTime(date),
      'newFollows': newFollows,
      'unsubscribes': unsubscribes,
      'netGrowth': netGrowth,
      if (source != null) 'source': source,
    };
  }
}

class SubscriptionStatSummaryDto {
  const SubscriptionStatSummaryDto({
    required this.totalSubscribe,
    required this.totalUnsubscribe,
    required this.netCount,
    required this.netCountRaw,
    required this.isNetNegative,
    required this.dailyAverageSubscribe,
    required this.dailyAverageUnsubscribe,
    required this.dayCount,
    this.growthRate,
    required this.growthRateUndeterminable,
  });

  final int totalSubscribe;
  final int totalUnsubscribe;
  final int netCount;
  final int netCountRaw;
  final bool isNetNegative;
  final double dailyAverageSubscribe;
  final double dailyAverageUnsubscribe;
  final int dayCount;
  final double? growthRate;
  final bool growthRateUndeterminable;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'totalSubscribe': 'totalSubscribe',
    'totalUnsubscribe': 'totalUnsubscribe',
    'netCount': 'netCount',
    'netCountRaw': 'netCountRaw',
    'isNetNegative': 'isNetNegative',
    'dailyAverageSubscribe': 'dailyAverageSubscribe',
    'dailyAverageUnsubscribe': 'dailyAverageUnsubscribe',
    'dayCount': 'dayCount',
    'growthRate': 'growthRate',
    'growthRateUndeterminable': 'growthRateUndeterminable',
  };

  factory SubscriptionStatSummaryDto.fromJson(Map<String, dynamic> json) {
    return SubscriptionStatSummaryDto(
      totalSubscribe: tkwfDecodeInt(json['totalSubscribe'], 'SubscriptionStatSummaryDto.totalSubscribe'),
      totalUnsubscribe: tkwfDecodeInt(json['totalUnsubscribe'], 'SubscriptionStatSummaryDto.totalUnsubscribe'),
      netCount: tkwfDecodeInt(json['netCount'], 'SubscriptionStatSummaryDto.netCount'),
      netCountRaw: tkwfDecodeInt(json['netCountRaw'], 'SubscriptionStatSummaryDto.netCountRaw'),
      isNetNegative: tkwfDecodeBool(json['isNetNegative'], 'SubscriptionStatSummaryDto.isNetNegative'),
      dailyAverageSubscribe: tkwfDecodeDouble(json['dailyAverageSubscribe'], 'SubscriptionStatSummaryDto.dailyAverageSubscribe'),
      dailyAverageUnsubscribe: tkwfDecodeDouble(json['dailyAverageUnsubscribe'], 'SubscriptionStatSummaryDto.dailyAverageUnsubscribe'),
      dayCount: tkwfDecodeInt(json['dayCount'], 'SubscriptionStatSummaryDto.dayCount'),
      growthRate: json['growthRate'] == null ? null : tkwfDecodeDouble(json['growthRate'], 'SubscriptionStatSummaryDto.growthRate'),
      growthRateUndeterminable: tkwfDecodeBool(json['growthRateUndeterminable'], 'SubscriptionStatSummaryDto.growthRateUndeterminable'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'totalSubscribe': totalSubscribe,
      'totalUnsubscribe': totalUnsubscribe,
      'netCount': netCount,
      'netCountRaw': netCountRaw,
      'isNetNegative': isNetNegative,
      'dailyAverageSubscribe': dailyAverageSubscribe,
      'dailyAverageUnsubscribe': dailyAverageUnsubscribe,
      'dayCount': dayCount,
      if (growthRate != null) 'growthRate': growthRate,
      'growthRateUndeterminable': growthRateUndeterminable,
    };
  }
}

class TagHit {
  const TagHit({
    required this.dimension,
    required this.tagName,
    required this.matchedValue,
    required this.startIndex,
    required this.length,
    required this.priority,
    this.exclusionGroup,
  });

  final String dimension;
  final String tagName;
  final String matchedValue;
  final int startIndex;
  final int length;
  final int priority;
  final String? exclusionGroup;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'dimension': 'dimension',
    'tagName': 'tagName',
    'matchedValue': 'matchedValue',
    'startIndex': 'startIndex',
    'length': 'length',
    'priority': 'priority',
    'exclusionGroup': 'exclusionGroup',
  };

  factory TagHit.fromJson(Map<String, dynamic> json) {
    return TagHit(
      dimension: tkwfDecodeString(json['dimension'], 'TagHit.dimension'),
      tagName: tkwfDecodeString(json['tagName'], 'TagHit.tagName'),
      matchedValue: tkwfDecodeString(json['matchedValue'], 'TagHit.matchedValue'),
      startIndex: tkwfDecodeInt(json['startIndex'], 'TagHit.startIndex'),
      length: tkwfDecodeInt(json['length'], 'TagHit.length'),
      priority: tkwfDecodeInt(json['priority'], 'TagHit.priority'),
      exclusionGroup: json['exclusionGroup'] == null ? null : tkwfDecodeString(json['exclusionGroup'], 'TagHit.exclusionGroup'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'dimension': dimension,
      'tagName': tagName,
      'matchedValue': matchedValue,
      'startIndex': startIndex,
      'length': length,
      'priority': priority,
      if (exclusionGroup != null) 'exclusionGroup': exclusionGroup,
    };
  }
}

class TicketExchangeRequestInput {
  const TicketExchangeRequestInput({
    required this.ticket,
    this.codeVerifier,
    required this.appId,
    this.state,
    this.codeVerifierSnakeCase,
    this.appIdSnakeCase,
  });

  final String ticket;
  final String? codeVerifier;
  final String appId;
  final String? state;
  final String? codeVerifierSnakeCase;
  final String? appIdSnakeCase;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'ticket': 'ticket',
    'codeVerifier': 'codeVerifier',
    'appId': 'appId',
    'state': 'state',
    'codeVerifierSnakeCase': 'codeVerifierSnakeCase',
    'appIdSnakeCase': 'appIdSnakeCase',
  };

  factory TicketExchangeRequestInput.fromJson(Map<String, dynamic> json) {
    return TicketExchangeRequestInput(
      ticket: tkwfDecodeString(json['ticket'], 'TicketExchangeRequestInput.ticket'),
      codeVerifier: json['codeVerifier'] == null ? null : tkwfDecodeString(json['codeVerifier'], 'TicketExchangeRequestInput.codeVerifier'),
      appId: tkwfDecodeString(json['appId'], 'TicketExchangeRequestInput.appId'),
      state: json['state'] == null ? null : tkwfDecodeString(json['state'], 'TicketExchangeRequestInput.state'),
      codeVerifierSnakeCase: json['codeVerifierSnakeCase'] == null ? null : tkwfDecodeString(json['codeVerifierSnakeCase'], 'TicketExchangeRequestInput.codeVerifierSnakeCase'),
      appIdSnakeCase: json['appIdSnakeCase'] == null ? null : tkwfDecodeString(json['appIdSnakeCase'], 'TicketExchangeRequestInput.appIdSnakeCase'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'ticket': ticket,
      if (codeVerifier != null) 'codeVerifier': codeVerifier,
      'appId': appId,
      if (state != null) 'state': state,
      if (codeVerifierSnakeCase != null) 'codeVerifierSnakeCase': codeVerifierSnakeCase,
      if (appIdSnakeCase != null) 'appIdSnakeCase': appIdSnakeCase,
    };
  }
}

class TicketOpsConfigEntityDto {
  const TicketOpsConfigEntityDto({
    required this.isFromPersistentSource,
    required this.id,
    this.mode,
    this.ttlSeconds,
    required this.version,
    required this.updatedAt,
    this.updatedBy,
  });

  final bool isFromPersistentSource;
  final int id;
  final String? mode;
  final int? ttlSeconds;
  final int version;
  final DateTime updatedAt;
  final String? updatedBy;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'mode': 'mode',
    'ttlSeconds': 'ttlSeconds',
    'version': 'version',
    'updatedAt': 'updatedAt',
    'updatedBy': 'updatedBy',
  };

  factory TicketOpsConfigEntityDto.fromJson(Map<String, dynamic> json) {
    return TicketOpsConfigEntityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'TicketOpsConfigEntityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'TicketOpsConfigEntityDto.id'),
      mode: json['mode'] == null ? null : tkwfDecodeString(json['mode'], 'TicketOpsConfigEntityDto.mode'),
      ttlSeconds: json['ttlSeconds'] == null ? null : tkwfDecodeInt(json['ttlSeconds'], 'TicketOpsConfigEntityDto.ttlSeconds'),
      version: tkwfDecodeInt(json['version'], 'TicketOpsConfigEntityDto.version'),
      updatedAt: tkwfDecodeDateTime(json['updatedAt'], 'TicketOpsConfigEntityDto.updatedAt'),
      updatedBy: json['updatedBy'] == null ? null : tkwfDecodeString(json['updatedBy'], 'TicketOpsConfigEntityDto.updatedBy'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      if (mode != null) 'mode': mode,
      if (ttlSeconds != null) 'ttlSeconds': ttlSeconds,
      'version': version,
      'updatedAt': tkwfEncodeDateTime(updatedAt),
      if (updatedBy != null) 'updatedBy': updatedBy,
    };
  }
}

class TokenIssueRequestInput {
  const TokenIssueRequestInput({
    required this.userId,
    required this.authType,
    required this.authLevel,
    this.deviceInfo,
    this.channelType,
    required this.isLongLived,
  });

  final String userId;
  final String authType;
  final int authLevel;
  final String? deviceInfo;
  final String? channelType;
  final bool isLongLived;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'userId': 'userId',
    'authType': 'authType',
    'authLevel': 'authLevel',
    'deviceInfo': 'deviceInfo',
    'channelType': 'channelType',
    'isLongLived': 'isLongLived',
  };

  factory TokenIssueRequestInput.fromJson(Map<String, dynamic> json) {
    return TokenIssueRequestInput(
      userId: tkwfDecodeString(json['userId'], 'TokenIssueRequestInput.userId'),
      authType: tkwfDecodeString(json['authType'], 'TokenIssueRequestInput.authType'),
      authLevel: tkwfDecodeInt(json['authLevel'], 'TokenIssueRequestInput.authLevel'),
      deviceInfo: json['deviceInfo'] == null ? null : tkwfDecodeString(json['deviceInfo'], 'TokenIssueRequestInput.deviceInfo'),
      channelType: json['channelType'] == null ? null : tkwfDecodeString(json['channelType'], 'TokenIssueRequestInput.channelType'),
      isLongLived: tkwfDecodeBool(json['isLongLived'], 'TokenIssueRequestInput.isLongLived'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'userId': userId,
      'authType': authType,
      'authLevel': authLevel,
      if (deviceInfo != null) 'deviceInfo': deviceInfo,
      if (channelType != null) 'channelType': channelType,
      'isLongLived': isLongLived,
    };
  }
}

class TokenIssueResult {
  const TokenIssueResult({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresIn,
  });

  final String accessToken;
  final String refreshToken;
  final int expiresIn;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'accessToken': 'accessToken',
    'refreshToken': 'refreshToken',
    'expiresIn': 'expiresIn',
  };

  factory TokenIssueResult.fromJson(Map<String, dynamic> json) {
    return TokenIssueResult(
      accessToken: tkwfDecodeString(json['accessToken'], 'TokenIssueResult.accessToken'),
      refreshToken: tkwfDecodeString(json['refreshToken'], 'TokenIssueResult.refreshToken'),
      expiresIn: tkwfDecodeInt(json['expiresIn'], 'TokenIssueResult.expiresIn'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'expiresIn': expiresIn,
    };
  }
}

class TokenResponse {
  const TokenResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
    required this.expiresIn,
    required this.accessTokenAlias,
    required this.refreshTokenAlias,
    required this.tokenTypeAlias,
    required this.expiresInAlias,
  });

  final String accessToken;
  final String refreshToken;
  final String tokenType;
  final int expiresIn;
  final String accessTokenAlias;
  final String refreshTokenAlias;
  final String tokenTypeAlias;
  final int expiresInAlias;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'accessToken': 'accessToken',
    'refreshToken': 'refreshToken',
    'tokenType': 'tokenType',
    'expiresIn': 'expiresIn',
    'accessTokenAlias': 'accessTokenAlias',
    'refreshTokenAlias': 'refreshTokenAlias',
    'tokenTypeAlias': 'tokenTypeAlias',
    'expiresInAlias': 'expiresInAlias',
  };

  factory TokenResponse.fromJson(Map<String, dynamic> json) {
    return TokenResponse(
      accessToken: tkwfDecodeString(json['accessToken'], 'TokenResponse.accessToken'),
      refreshToken: tkwfDecodeString(json['refreshToken'], 'TokenResponse.refreshToken'),
      tokenType: tkwfDecodeString(json['tokenType'], 'TokenResponse.tokenType'),
      expiresIn: tkwfDecodeInt(json['expiresIn'], 'TokenResponse.expiresIn'),
      accessTokenAlias: tkwfDecodeString(json['accessTokenAlias'], 'TokenResponse.accessTokenAlias'),
      refreshTokenAlias: tkwfDecodeString(json['refreshTokenAlias'], 'TokenResponse.refreshTokenAlias'),
      tokenTypeAlias: tkwfDecodeString(json['tokenTypeAlias'], 'TokenResponse.tokenTypeAlias'),
      expiresInAlias: tkwfDecodeInt(json['expiresInAlias'], 'TokenResponse.expiresInAlias'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'tokenType': tokenType,
      'expiresIn': expiresIn,
      'accessTokenAlias': accessTokenAlias,
      'refreshTokenAlias': refreshTokenAlias,
      'tokenTypeAlias': tokenTypeAlias,
      'expiresInAlias': expiresInAlias,
    };
  }
}

class TokenValidationResult {
  const TokenValidationResult({
    required this.userId,
    required this.authType,
    required this.authLevel,
    required this.jti,
    required this.expiresAtUtc,
    required this.claims,
    this.channelType,
  });

  final String userId;
  final String authType;
  final int authLevel;
  final String jti;
  final DateTime expiresAtUtc;
  final List<KeyValuePairOfStringAndString> claims;
  final String? channelType;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'userId': 'userId',
    'authType': 'authType',
    'authLevel': 'authLevel',
    'jti': 'jti',
    'expiresAtUtc': 'expiresAtUtc',
    'claims': 'claims',
    'channelType': 'channelType',
  };

  factory TokenValidationResult.fromJson(Map<String, dynamic> json) {
    return TokenValidationResult(
      userId: tkwfDecodeString(json['userId'], 'TokenValidationResult.userId'),
      authType: tkwfDecodeString(json['authType'], 'TokenValidationResult.authType'),
      authLevel: tkwfDecodeInt(json['authLevel'], 'TokenValidationResult.authLevel'),
      jti: tkwfDecodeString(json['jti'], 'TokenValidationResult.jti'),
      expiresAtUtc: tkwfDecodeDateTime(json['expiresAtUtc'], 'TokenValidationResult.expiresAtUtc'),
      claims: tkwfDecodeListOf<KeyValuePairOfStringAndString>(json['claims'], 'TokenValidationResult.claims', (item, itemPath) => KeyValuePairOfStringAndString.fromJson(tkwfDecodeMap(item, itemPath))),
      channelType: json['channelType'] == null ? null : tkwfDecodeString(json['channelType'], 'TokenValidationResult.channelType'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'userId': userId,
      'authType': authType,
      'authLevel': authLevel,
      'jti': jti,
      'expiresAtUtc': tkwfEncodeDateTime(expiresAtUtc),
      'claims': claims.map((e) => e.toJson()).toList(),
      if (channelType != null) 'channelType': channelType,
    };
  }
}

class TradeTypeEnumOperationFilterInput {
  const TradeTypeEnumOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
  });

  final TradeTypeEnum? eq;
  final TradeTypeEnum? neq;
  final List<TradeTypeEnum>? in_;
  final List<TradeTypeEnum>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
  };

  factory TradeTypeEnumOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return TradeTypeEnumOperationFilterInput(
      eq: json['eq'] == null ? null : TradeTypeEnum.fromWire(tkwfDecodeString(json['eq'], 'TradeTypeEnumOperationFilterInput.eq')),
      neq: json['neq'] == null ? null : TradeTypeEnum.fromWire(tkwfDecodeString(json['neq'], 'TradeTypeEnumOperationFilterInput.neq')),
      in_: json['in'] == null ? null : tkwfDecodeListOf<TradeTypeEnum>(json['in'], 'TradeTypeEnumOperationFilterInput.in', (item, itemPath) => TradeTypeEnum.fromWire(tkwfDecodeString(item, itemPath))),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<TradeTypeEnum>(json['nin'], 'TradeTypeEnumOperationFilterInput.nin', (item, itemPath) => TradeTypeEnum.fromWire(tkwfDecodeString(item, itemPath))),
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

class TrendPointDto {
  const TrendPointDto({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'label': 'label',
    'value': 'value',
  };

  factory TrendPointDto.fromJson(Map<String, dynamic> json) {
    return TrendPointDto(
      label: tkwfDecodeString(json['label'], 'TrendPointDto.label'),
      value: tkwfDecodeDecimal(json['value'], 'TrendPointDto.value'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'label': label,
      'value': value,
    };
  }
}

class UserInfoDto {
  const UserInfoDto({
    required this.isFromPersistentSource,
    required this.id,
    required this.uId,
    required this.code,
    required this.userName,
    required this.wxUnionId,
    required this.wxOpenId,
    required this.isWxBound,
    required this.nickName,
    required this.mobile,
    required this.email,
    required this.avatar,
    required this.gender,
    required this.birthdayDate,
    required this.signature,
    required this.userStatus,
    required this.isPlatformAdmin,
    required this.platformRoles,
    required this.memberLevel,
    required this.lastLoginTime,
    required this.lastLoginIp,
    required this.createTime,
    required this.updateTime,
    required this.isDeleted,
    required this.mustChangePassword,
  });

  final bool isFromPersistentSource;
  final int id;
  final String uId;
  final String code;
  final String userName;
  final String wxUnionId;
  final String wxOpenId;
  final bool isWxBound;
  final String nickName;
  final String mobile;
  final String email;
  final String avatar;
  final GenderEnum gender;
  final DateTime birthdayDate;
  final String signature;
  final UserStatusEnum userStatus;
  final bool isPlatformAdmin;
  final String platformRoles;
  final String memberLevel;
  final DateTime lastLoginTime;
  final String lastLoginIp;
  final DateTime createTime;
  final DateTime updateTime;
  final bool isDeleted;
  final bool mustChangePassword;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'uId': 'uId',
    'code': 'code',
    'userName': 'userName',
    'wxUnionId': 'wxUnionId',
    'wxOpenId': 'wxOpenId',
    'isWxBound': 'isWxBound',
    'nickName': 'nickName',
    'mobile': 'mobile',
    'email': 'email',
    'avatar': 'avatar',
    'gender': 'gender',
    'birthdayDate': 'birthdayDate',
    'signature': 'signature',
    'userStatus': 'userStatus',
    'isPlatformAdmin': 'isPlatformAdmin',
    'platformRoles': 'platformRoles',
    'memberLevel': 'memberLevel',
    'lastLoginTime': 'lastLoginTime',
    'lastLoginIp': 'lastLoginIp',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'isDeleted': 'isDeleted',
    'mustChangePassword': 'mustChangePassword',
  };

  factory UserInfoDto.fromJson(Map<String, dynamic> json) {
    return UserInfoDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'UserInfoDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'UserInfoDto.id'),
      uId: tkwfDecodeString(json['uId'], 'UserInfoDto.uId'),
      code: tkwfDecodeString(json['code'], 'UserInfoDto.code'),
      userName: tkwfDecodeString(json['userName'], 'UserInfoDto.userName'),
      wxUnionId: tkwfDecodeString(json['wxUnionId'], 'UserInfoDto.wxUnionId'),
      wxOpenId: tkwfDecodeString(json['wxOpenId'], 'UserInfoDto.wxOpenId'),
      isWxBound: tkwfDecodeBool(json['isWxBound'], 'UserInfoDto.isWxBound'),
      nickName: tkwfDecodeString(json['nickName'], 'UserInfoDto.nickName'),
      mobile: tkwfDecodeString(json['mobile'], 'UserInfoDto.mobile'),
      email: tkwfDecodeString(json['email'], 'UserInfoDto.email'),
      avatar: tkwfDecodeString(json['avatar'], 'UserInfoDto.avatar'),
      gender: GenderEnum.fromWire(tkwfDecodeString(json['gender'], 'UserInfoDto.gender')),
      birthdayDate: tkwfDecodeDateTime(json['birthdayDate'], 'UserInfoDto.birthdayDate'),
      signature: tkwfDecodeString(json['signature'], 'UserInfoDto.signature'),
      userStatus: UserStatusEnum.fromWire(tkwfDecodeString(json['userStatus'], 'UserInfoDto.userStatus')),
      isPlatformAdmin: tkwfDecodeBool(json['isPlatformAdmin'], 'UserInfoDto.isPlatformAdmin'),
      platformRoles: tkwfDecodeString(json['platformRoles'], 'UserInfoDto.platformRoles'),
      memberLevel: tkwfDecodeString(json['memberLevel'], 'UserInfoDto.memberLevel'),
      lastLoginTime: tkwfDecodeDateTime(json['lastLoginTime'], 'UserInfoDto.lastLoginTime'),
      lastLoginIp: tkwfDecodeString(json['lastLoginIp'], 'UserInfoDto.lastLoginIp'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'UserInfoDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'UserInfoDto.updateTime'),
      isDeleted: tkwfDecodeBool(json['isDeleted'], 'UserInfoDto.isDeleted'),
      mustChangePassword: tkwfDecodeBool(json['mustChangePassword'], 'UserInfoDto.mustChangePassword'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      'uId': uId,
      'code': code,
      'userName': userName,
      'wxUnionId': wxUnionId,
      'wxOpenId': wxOpenId,
      'isWxBound': isWxBound,
      'nickName': nickName,
      'mobile': mobile,
      'email': email,
      'avatar': avatar,
      'gender': gender.toJson(),
      'birthdayDate': tkwfEncodeDateTime(birthdayDate),
      'signature': signature,
      'userStatus': userStatus.toJson(),
      'isPlatformAdmin': isPlatformAdmin,
      'platformRoles': platformRoles,
      'memberLevel': memberLevel,
      'lastLoginTime': tkwfEncodeDateTime(lastLoginTime),
      'lastLoginIp': lastLoginIp,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'isDeleted': isDeleted,
      'mustChangePassword': mustChangePassword,
    };
  }
}

class UserStatusEnumOperationFilterInput {
  const UserStatusEnumOperationFilterInput({
    this.eq,
    this.neq,
    this.in_,
    this.nin,
  });

  final UserStatusEnum? eq;
  final UserStatusEnum? neq;
  final List<UserStatusEnum>? in_;
  final List<UserStatusEnum>? nin;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'eq': 'eq',
    'neq': 'neq',
    'in_': 'in',
    'nin': 'nin',
  };

  factory UserStatusEnumOperationFilterInput.fromJson(Map<String, dynamic> json) {
    return UserStatusEnumOperationFilterInput(
      eq: json['eq'] == null ? null : UserStatusEnum.fromWire(tkwfDecodeString(json['eq'], 'UserStatusEnumOperationFilterInput.eq')),
      neq: json['neq'] == null ? null : UserStatusEnum.fromWire(tkwfDecodeString(json['neq'], 'UserStatusEnumOperationFilterInput.neq')),
      in_: json['in'] == null ? null : tkwfDecodeListOf<UserStatusEnum>(json['in'], 'UserStatusEnumOperationFilterInput.in', (item, itemPath) => UserStatusEnum.fromWire(tkwfDecodeString(item, itemPath))),
      nin: json['nin'] == null ? null : tkwfDecodeListOf<UserStatusEnum>(json['nin'], 'UserStatusEnumOperationFilterInput.nin', (item, itemPath) => UserStatusEnum.fromWire(tkwfDecodeString(item, itemPath))),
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

class VerifyActivityRequestDtoInput {
  const VerifyActivityRequestDtoInput({
    required this.verificationCode,
    this.verifiedBy,
  });

  final String verificationCode;
  final String? verifiedBy;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'verificationCode': 'verificationCode',
    'verifiedBy': 'verifiedBy',
  };

  factory VerifyActivityRequestDtoInput.fromJson(Map<String, dynamic> json) {
    return VerifyActivityRequestDtoInput(
      verificationCode: tkwfDecodeString(json['verificationCode'], 'VerifyActivityRequestDtoInput.verificationCode'),
      verifiedBy: json['verifiedBy'] == null ? null : tkwfDecodeString(json['verifiedBy'], 'VerifyActivityRequestDtoInput.verifiedBy'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'verificationCode': verificationCode,
      if (verifiedBy != null) 'verifiedBy': verifiedBy,
    };
  }
}

class VerifyActivityResponseDto {
  const VerifyActivityResponseDto({
    required this.success,
    this.errorMessage,
    this.rewards,
  });

  final bool success;
  final String? errorMessage;
  final List<RewardDto>? rewards;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'success': 'success',
    'errorMessage': 'errorMessage',
    'rewards': 'rewards',
  };

  factory VerifyActivityResponseDto.fromJson(Map<String, dynamic> json) {
    return VerifyActivityResponseDto(
      success: tkwfDecodeBool(json['success'], 'VerifyActivityResponseDto.success'),
      errorMessage: json['errorMessage'] == null ? null : tkwfDecodeString(json['errorMessage'], 'VerifyActivityResponseDto.errorMessage'),
      rewards: json['rewards'] == null ? null : tkwfDecodeListOf<RewardDto>(json['rewards'], 'VerifyActivityResponseDto.rewards', (item, itemPath) => RewardDto.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'success': success,
      if (errorMessage != null) 'errorMessage': errorMessage,
      if (rewards != null) 'rewards': rewards!.map((e) => e.toJson()).toList(),
    };
  }
}

class VerifyResponse {
  const VerifyResponse({
    required this.valid,
    required this.userId,
    required this.authType,
    required this.authLevel,
    required this.exp,
    required this.jti,
  });

  final bool valid;
  final String userId;
  final String authType;
  final int authLevel;
  final int exp;
  final String jti;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'valid': 'valid',
    'userId': 'userId',
    'authType': 'authType',
    'authLevel': 'authLevel',
    'exp': 'exp',
    'jti': 'jti',
  };

  factory VerifyResponse.fromJson(Map<String, dynamic> json) {
    return VerifyResponse(
      valid: tkwfDecodeBool(json['valid'], 'VerifyResponse.valid'),
      userId: tkwfDecodeString(json['userId'], 'VerifyResponse.userId'),
      authType: tkwfDecodeString(json['authType'], 'VerifyResponse.authType'),
      authLevel: tkwfDecodeInt(json['authLevel'], 'VerifyResponse.authLevel'),
      exp: tkwfDecodeInt(json['exp'], 'VerifyResponse.exp'),
      jti: tkwfDecodeString(json['jti'], 'VerifyResponse.jti'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'valid': valid,
      'userId': userId,
      'authType': authType,
      'authLevel': authLevel,
      'exp': exp,
      'jti': jti,
    };
  }
}

class WeChatChannelConfigDto {
  const WeChatChannelConfigDto({
    required this.id,
    required this.channelId,
    required this.appId,
    required this.displayName,
    this.remark,
    required this.isEnabled,
    required this.channelType,
    this.alias,
    required this.hasCredentials,
    required this.createTime,
    required this.updateTime,
    required this.channelForm,
    required this.verification,
  });

  final int id;
  final String channelId;
  final String appId;
  final String displayName;
  final String? remark;
  final bool isEnabled;
  final String channelType;
  final String? alias;
  final bool hasCredentials;
  final DateTime createTime;
  final DateTime updateTime;
  final String channelForm;
  final String verification;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'id': 'id',
    'channelId': 'channelId',
    'appId': 'appId',
    'displayName': 'displayName',
    'remark': 'remark',
    'isEnabled': 'isEnabled',
    'channelType': 'channelType',
    'alias': 'alias',
    'hasCredentials': 'hasCredentials',
    'createTime': 'createTime',
    'updateTime': 'updateTime',
    'channelForm': 'channelForm',
    'verification': 'verification',
  };

  factory WeChatChannelConfigDto.fromJson(Map<String, dynamic> json) {
    return WeChatChannelConfigDto(
      id: tkwfDecodeInt(json['id'], 'WeChatChannelConfigDto.id'),
      channelId: tkwfDecodeString(json['channelId'], 'WeChatChannelConfigDto.channelId'),
      appId: tkwfDecodeString(json['appId'], 'WeChatChannelConfigDto.appId'),
      displayName: tkwfDecodeString(json['displayName'], 'WeChatChannelConfigDto.displayName'),
      remark: json['remark'] == null ? null : tkwfDecodeString(json['remark'], 'WeChatChannelConfigDto.remark'),
      isEnabled: tkwfDecodeBool(json['isEnabled'], 'WeChatChannelConfigDto.isEnabled'),
      channelType: tkwfDecodeString(json['channelType'], 'WeChatChannelConfigDto.channelType'),
      alias: json['alias'] == null ? null : tkwfDecodeString(json['alias'], 'WeChatChannelConfigDto.alias'),
      hasCredentials: tkwfDecodeBool(json['hasCredentials'], 'WeChatChannelConfigDto.hasCredentials'),
      createTime: tkwfDecodeDateTime(json['createTime'], 'WeChatChannelConfigDto.createTime'),
      updateTime: tkwfDecodeDateTime(json['updateTime'], 'WeChatChannelConfigDto.updateTime'),
      channelForm: tkwfDecodeString(json['channelForm'], 'WeChatChannelConfigDto.channelForm'),
      verification: tkwfDecodeString(json['verification'], 'WeChatChannelConfigDto.verification'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'channelId': channelId,
      'appId': appId,
      'displayName': displayName,
      if (remark != null) 'remark': remark,
      'isEnabled': isEnabled,
      'channelType': channelType,
      if (alias != null) 'alias': alias,
      'hasCredentials': hasCredentials,
      'createTime': tkwfEncodeDateTime(createTime),
      'updateTime': tkwfEncodeDateTime(updateTime),
      'channelForm': channelForm,
      'verification': verification,
    };
  }
}

class WeChatGatewayStatusDto {
  const WeChatGatewayStatusDto({
    required this.enabled,
    required this.ruleCount,
    required this.endpointCount,
  });

  final bool enabled;
  final int ruleCount;
  final int endpointCount;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'enabled': 'enabled',
    'ruleCount': 'ruleCount',
    'endpointCount': 'endpointCount',
  };

  factory WeChatGatewayStatusDto.fromJson(Map<String, dynamic> json) {
    return WeChatGatewayStatusDto(
      enabled: tkwfDecodeBool(json['enabled'], 'WeChatGatewayStatusDto.enabled'),
      ruleCount: tkwfDecodeInt(json['ruleCount'], 'WeChatGatewayStatusDto.ruleCount'),
      endpointCount: tkwfDecodeInt(json['endpointCount'], 'WeChatGatewayStatusDto.endpointCount'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'enabled': enabled,
      'ruleCount': ruleCount,
      'endpointCount': endpointCount,
    };
  }
}

class WeChatMenuButton {
  const WeChatMenuButton({
    this.type_,
    this.name,
    this.key,
    this.url,
    this.mediaId,
    this.articleId,
    this.appId,
    this.pagePath,
    this.subButton,
  });

  final String? type_;
  final String? name;
  final String? key;
  final String? url;
  final String? mediaId;
  final String? articleId;
  final String? appId;
  final String? pagePath;
  final List<WeChatMenuButton>? subButton;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'type_': 'type',
    'name': 'name',
    'key': 'key',
    'url': 'url',
    'mediaId': 'mediaId',
    'articleId': 'articleId',
    'appId': 'appId',
    'pagePath': 'pagePath',
    'subButton': 'subButton',
  };

  factory WeChatMenuButton.fromJson(Map<String, dynamic> json) {
    return WeChatMenuButton(
      type_: json['type'] == null ? null : tkwfDecodeString(json['type'], 'WeChatMenuButton.type'),
      name: json['name'] == null ? null : tkwfDecodeString(json['name'], 'WeChatMenuButton.name'),
      key: json['key'] == null ? null : tkwfDecodeString(json['key'], 'WeChatMenuButton.key'),
      url: json['url'] == null ? null : tkwfDecodeString(json['url'], 'WeChatMenuButton.url'),
      mediaId: json['mediaId'] == null ? null : tkwfDecodeString(json['mediaId'], 'WeChatMenuButton.mediaId'),
      articleId: json['articleId'] == null ? null : tkwfDecodeString(json['articleId'], 'WeChatMenuButton.articleId'),
      appId: json['appId'] == null ? null : tkwfDecodeString(json['appId'], 'WeChatMenuButton.appId'),
      pagePath: json['pagePath'] == null ? null : tkwfDecodeString(json['pagePath'], 'WeChatMenuButton.pagePath'),
      subButton: json['subButton'] == null ? null : tkwfDecodeListOf<WeChatMenuButton>(json['subButton'], 'WeChatMenuButton.subButton', (item, itemPath) => WeChatMenuButton.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (type_ != null) 'type': type_,
      if (name != null) 'name': name,
      if (key != null) 'key': key,
      if (url != null) 'url': url,
      if (mediaId != null) 'mediaId': mediaId,
      if (articleId != null) 'articleId': articleId,
      if (appId != null) 'appId': appId,
      if (pagePath != null) 'pagePath': pagePath,
      if (subButton != null) 'subButton': subButton!.map((e) => e.toJson()).toList(),
    };
  }
}

class WeChatOperationsStatusDto {
  const WeChatOperationsStatusDto({
    required this.connected,
    this.connectedDetail,
    required this.todayMessageCount,
    required this.autoReplyHitRate,
    required this.forwardSuccessRate,
  });

  final bool connected;
  final String? connectedDetail;
  final int todayMessageCount;
  final double autoReplyHitRate;
  final double forwardSuccessRate;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'connected': 'connected',
    'connectedDetail': 'connectedDetail',
    'todayMessageCount': 'todayMessageCount',
    'autoReplyHitRate': 'autoReplyHitRate',
    'forwardSuccessRate': 'forwardSuccessRate',
  };

  factory WeChatOperationsStatusDto.fromJson(Map<String, dynamic> json) {
    return WeChatOperationsStatusDto(
      connected: tkwfDecodeBool(json['connected'], 'WeChatOperationsStatusDto.connected'),
      connectedDetail: json['connectedDetail'] == null ? null : tkwfDecodeString(json['connectedDetail'], 'WeChatOperationsStatusDto.connectedDetail'),
      todayMessageCount: tkwfDecodeInt(json['todayMessageCount'], 'WeChatOperationsStatusDto.todayMessageCount'),
      autoReplyHitRate: tkwfDecodeDouble(json['autoReplyHitRate'], 'WeChatOperationsStatusDto.autoReplyHitRate'),
      forwardSuccessRate: tkwfDecodeDouble(json['forwardSuccessRate'], 'WeChatOperationsStatusDto.forwardSuccessRate'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'connected': connected,
      if (connectedDetail != null) 'connectedDetail': connectedDetail,
      'todayMessageCount': todayMessageCount,
      'autoReplyHitRate': autoReplyHitRate,
      'forwardSuccessRate': forwardSuccessRate,
    };
  }
}

class WeChatSelfMenuInfo {
  const WeChatSelfMenuInfo({
    required this.button,
  });

  final List<WeChatMenuButton> button;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'button': 'button',
  };

  factory WeChatSelfMenuInfo.fromJson(Map<String, dynamic> json) {
    return WeChatSelfMenuInfo(
      button: tkwfDecodeListOf<WeChatMenuButton>(json['button'], 'WeChatSelfMenuInfo.button', (item, itemPath) => WeChatMenuButton.fromJson(tkwfDecodeMap(item, itemPath))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'button': button.map((e) => e.toJson()).toList(),
    };
  }
}

class WeChatSelfMenuInfoResult {
  const WeChatSelfMenuInfoResult({
    required this.isMenuOpen,
    this.selfMenuInfo,
  });

  final int isMenuOpen;
  final WeChatSelfMenuInfo? selfMenuInfo;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isMenuOpen': 'isMenuOpen',
    'selfMenuInfo': 'selfMenuInfo',
  };

  factory WeChatSelfMenuInfoResult.fromJson(Map<String, dynamic> json) {
    return WeChatSelfMenuInfoResult(
      isMenuOpen: tkwfDecodeInt(json['isMenuOpen'], 'WeChatSelfMenuInfoResult.isMenuOpen'),
      selfMenuInfo: json['selfMenuInfo'] == null ? null : WeChatSelfMenuInfo.fromJson(tkwfDecodeMap(json['selfMenuInfo'], 'WeChatSelfMenuInfoResult.selfMenuInfo')),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isMenuOpen': isMenuOpen,
      if (selfMenuInfo != null) 'selfMenuInfo': selfMenuInfo!.toJson(),
    };
  }
}

class WeakIdentityOpsConfigEntityDto {
  const WeakIdentityOpsConfigEntityDto({
    required this.isFromPersistentSource,
    required this.id,
    this.enabled,
    this.inactiveDays,
    this.action,
    this.recoveryWindowDays,
    this.excludeBound,
    required this.version,
    required this.updatedAt,
    this.updatedBy,
  });

  final bool isFromPersistentSource;
  final int id;
  final bool? enabled;
  final int? inactiveDays;
  final String? action;
  final int? recoveryWindowDays;
  final bool? excludeBound;
  final int version;
  final DateTime updatedAt;
  final String? updatedBy;

  /// Dart field name → GraphQL wire field name.
  static const Map<String, String> wireNames = <String, String>{
    'isFromPersistentSource': 'isFromPersistentSource',
    'id': 'id',
    'enabled': 'enabled',
    'inactiveDays': 'inactiveDays',
    'action': 'action',
    'recoveryWindowDays': 'recoveryWindowDays',
    'excludeBound': 'excludeBound',
    'version': 'version',
    'updatedAt': 'updatedAt',
    'updatedBy': 'updatedBy',
  };

  factory WeakIdentityOpsConfigEntityDto.fromJson(Map<String, dynamic> json) {
    return WeakIdentityOpsConfigEntityDto(
      isFromPersistentSource: tkwfDecodeBool(json['isFromPersistentSource'], 'WeakIdentityOpsConfigEntityDto.isFromPersistentSource'),
      id: tkwfDecodeInt(json['id'], 'WeakIdentityOpsConfigEntityDto.id'),
      enabled: json['enabled'] == null ? null : tkwfDecodeBool(json['enabled'], 'WeakIdentityOpsConfigEntityDto.enabled'),
      inactiveDays: json['inactiveDays'] == null ? null : tkwfDecodeInt(json['inactiveDays'], 'WeakIdentityOpsConfigEntityDto.inactiveDays'),
      action: json['action'] == null ? null : tkwfDecodeString(json['action'], 'WeakIdentityOpsConfigEntityDto.action'),
      recoveryWindowDays: json['recoveryWindowDays'] == null ? null : tkwfDecodeInt(json['recoveryWindowDays'], 'WeakIdentityOpsConfigEntityDto.recoveryWindowDays'),
      excludeBound: json['excludeBound'] == null ? null : tkwfDecodeBool(json['excludeBound'], 'WeakIdentityOpsConfigEntityDto.excludeBound'),
      version: tkwfDecodeInt(json['version'], 'WeakIdentityOpsConfigEntityDto.version'),
      updatedAt: tkwfDecodeDateTime(json['updatedAt'], 'WeakIdentityOpsConfigEntityDto.updatedAt'),
      updatedBy: json['updatedBy'] == null ? null : tkwfDecodeString(json['updatedBy'], 'WeakIdentityOpsConfigEntityDto.updatedBy'),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isFromPersistentSource': isFromPersistentSource,
      'id': id,
      if (enabled != null) 'enabled': enabled,
      if (inactiveDays != null) 'inactiveDays': inactiveDays,
      if (action != null) 'action': action,
      if (recoveryWindowDays != null) 'recoveryWindowDays': recoveryWindowDays,
      if (excludeBound != null) 'excludeBound': excludeBound,
      'version': version,
      'updatedAt': tkwfEncodeDateTime(updatedAt),
      if (updatedBy != null) 'updatedBy': updatedBy,
    };
  }
}
