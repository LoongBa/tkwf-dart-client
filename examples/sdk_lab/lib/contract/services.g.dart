// GENERATED — DO NOT EDIT. schemaHash=sha256:3df9b30303c3990a7be296295d553430fee96880abd2a1e3c2be976745436827 contractHash=sha256:d6ac02997acfeac5fb7934426579ade9845f1581abc2511f1b5547e1e24a6ec7 generator=tkwf_dart_codegen v0.1.0
// ignore_for_file: non_constant_identifier_names

import 'models.g.dart';
import 'operations.g.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

class AuthService extends TkwfService {
  AuthService(super.context);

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
}

class ChannelConfigService extends TkwfService {
  ChannelConfigService(super.context);

  Future<ChannelConfigConnection?> channelConfig({
    int? first,
    String? after,
    ChannelConfigFilterInput? where,
    TkwfCallOptions? options,
  }) {
    return callOperation<ChannelConfigConnection?>(
      TkwfOperations.channelConfig,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (where != null) 'where': where.toJson(),
      },
      decode: (data) => data == null ? null : ChannelConfigConnection.fromJson(tkwfDecodeMap(data, 'channelConfig')),
      options: options,
    );
  }
}

class PaymentLogManageService extends TkwfService {
  PaymentLogManageService(super.context);

  Future<PaymentLog> updatePaymentRemark({
    required int id,
    required String remark,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLog>(
      TkwfOperations.updatePaymentRemark,
      variables: <String, dynamic>{
        'id': id,
        'remark': remark,
      },
      decode: (data) => PaymentLog.fromJson(tkwfDecodeMap(data, 'updatePaymentRemark')),
      options: options,
    );
  }
}

class PaymentLogQueryService extends TkwfService {
  PaymentLogQueryService(super.context);

  Future<PaymentLogConnection?> paymentLog({
    int? first,
    String? after,
    PaymentLogFilterInput? where,
    List<PaymentLogSortInput>? order,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLogConnection?>(
      TkwfOperations.paymentLog,
      variables: <String, dynamic>{
        if (first != null) 'first': first,
        if (after != null) 'after': after,
        if (where != null) 'where': where.toJson(),
        if (order != null) 'order': order.map((e) => e.toJson()).toList(),
      },
      decode: (data) => data == null ? null : PaymentLogConnection.fromJson(tkwfDecodeMap(data, 'paymentLog')),
      options: options,
    );
  }

  Future<PaymentLog?> paymentLogDetail({
    required int id,
    TkwfCallOptions? options,
  }) {
    return callOperation<PaymentLog?>(
      TkwfOperations.paymentLogDetail,
      variables: <String, dynamic>{
        'id': id,
      },
      decode: (data) => data == null ? null : PaymentLog.fromJson(tkwfDecodeMap(data, 'paymentLogDetail')),
      options: options,
    );
  }
}

class SystemService extends TkwfService {
  SystemService(super.context);

  Future<bool> ping({TkwfCallOptions? options}) {
    return callOperation<bool>(
      TkwfOperations.ping,
      decode: (data) => tkwfDecodeBool(data, 'ping'),
      options: options,
    );
  }
}
