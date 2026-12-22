// GENERATED — DO NOT EDIT. schemaHash=sha256:3df9b30303c3990a7be296295d553430fee96880abd2a1e3c2be976745436827 contractHash=sha256:d6ac02997acfeac5fb7934426579ade9845f1581abc2511f1b5547e1e24a6ec7 generator=tkwf_dart_codegen v0.1.0
// ignore_for_file: constant_identifier_names

import 'package:tkwf_dart_client/tkwf_dart_client.dart';

/// Compile-time operation metadata (field/kind/selection/variableTypes).
class TkwfOperations {
  TkwfOperations._();

  static const TkwfOperation channelConfig = TkwfOperation(
    field: 'channelConfig',
    kind: TkwfOperationKind.query,
    selection: 'totalCount nodes { id labels tags notes regions enabled } pageInfo { endCursor hasNextPage }',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'where': 'ChannelConfigFilterInput',
    },
  );

  static const TkwfOperation loginByPassword = TkwfOperation(
    field: 'loginByPassword',
    kind: TkwfOperationKind.mutation,
    selection: 'success userName displayName sessionKey',
    variableTypes: <String, String>{
      'userName': 'String!',
      'password': 'String!',
    },
  );

  static const TkwfOperation paymentLog = TkwfOperation(
    field: 'paymentLog',
    kind: TkwfOperationKind.query,
    selection: 'totalCount nodes { id amount paymentTime status remark tags } pageInfo { endCursor hasNextPage }',
    variableTypes: <String, String>{
      'first': 'Int',
      'after': 'String',
      'where': 'PaymentLogFilterInput',
      'order': '[PaymentLogSortInput!]',
    },
  );

  static const TkwfOperation paymentLogDetail = TkwfOperation(
    field: 'paymentLogDetail',
    kind: TkwfOperationKind.query,
    selection: 'id amount paymentTime status remark tags',
    variableTypes: <String, String>{
      'id': 'Long!',
    },
  );

  static const TkwfOperation ping = TkwfOperation(
    field: 'ping',
    kind: TkwfOperationKind.query,
  );

  static const TkwfOperation updatePaymentRemark = TkwfOperation(
    field: 'updatePaymentRemark',
    kind: TkwfOperationKind.mutation,
    selection: 'id amount paymentTime status remark tags',
    variableTypes: <String, String>{
      'id': 'Long!',
      'remark': 'String!',
    },
  );
}
