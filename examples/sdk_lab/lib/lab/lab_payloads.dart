import '../contract/enums.g.dart';
import '../contract/models.g.dart';

/// Builds wire payloads from **generated** models so a contract change breaks
/// compilation instead of silently drifting from hand-written JSON maps.
PaymentLog labPaymentLog(
  int id, {
  String amount = '12.50',
  PaymentLogStatus status = PaymentLogStatus.paid,
  String? remark,
  List<String>? tags,
}) {
  return PaymentLog(
    id: id,
    amount: amount,
    paymentTime: DateTime.utc(2026, 1, 1, 12),
    status: status,
    remark: remark ?? 'log-$id',
    tags: tags ?? const <String>['lab'],
  );
}

PaymentLogConnection labPaymentLogPage({
  required int page,
  int pageSize = 5,
  int totalCount = 8,
}) {
  final start = (page - 1) * pageSize + 1;
  final end = (start + pageSize - 1).clamp(0, totalCount);
  final nodes = <PaymentLog>[
    for (var id = start; id <= end; id++)
      labPaymentLog(id,
          status: id.isEven ? PaymentLogStatus.paid : PaymentLogStatus.pending),
  ];
  return PaymentLogConnection(
    totalCount: totalCount,
    nodes: nodes,
    pageInfo: PageInfo(
      endCursor: page <= 1 ? 'MA==' : 'NQ==',
      hasNextPage: page < 2 && totalCount > pageSize,
    ),
  );
}

PaymentLogConnection labEmptyPaymentLogPage() {
  return const PaymentLogConnection(
    totalCount: 0,
    nodes: <PaymentLog>[],
    pageInfo: PageInfo(endCursor: null, hasNextPage: false),
  );
}

PaymentLogConnection labBigPaymentLogPage({int count = 1000}) {
  return PaymentLogConnection(
    totalCount: count,
    nodes: <PaymentLog>[for (var id = 1; id <= count; id++) labPaymentLog(id)],
    pageInfo: const PageInfo(endCursor: 'BIG', hasNextPage: false),
  );
}

ChannelConfigConnection labChannelConfigPage() {
  return const ChannelConfigConnection(
    totalCount: 2,
    nodes: <ChannelConfig>[
      ChannelConfig(
        id: 1,
        labels: <String>['web'],
        tags: <String>['primary'],
        notes: null,
        regions: <String>['CN'],
        enabled: true,
      ),
      ChannelConfig(
        id: 2,
        labels: null,
        tags: <String>[],
        notes: <String>['secondary'],
        regions: <String>[],
        enabled: false,
      ),
    ],
    pageInfo: PageInfo(endCursor: 'MQ==', hasNextPage: false),
  );
}

Map<String, dynamic> labLoginPayload(String userName) {
  return <String, dynamic>{
    'success': true,
    'userName': userName,
    'displayName': 'Lab User',
    'sessionKey': 'lab-session-$userName',
  };
}

Map<String, dynamic> labFailedLoginPayload(String userName) {
  return <String, dynamic>{
    'success': false,
    'userName': userName,
  };
}

Map<String, dynamic> labChallengePayload() {
  return <String, dynamic>{
    'challengeToken': 'bGFiLWNoYWxsZW5nZQ==',
    'salt': '0123456789abcdef0123456789abcdef',
    'iterations': 1000,
  };
}
