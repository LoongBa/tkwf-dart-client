// GENERATED — DO NOT EDIT. schemaHash=sha256:3df9b30303c3990a7be296295d553430fee96880abd2a1e3c2be976745436827 contractHash=sha256:d6ac02997acfeac5fb7934426579ade9845f1581abc2511f1b5547e1e24a6ec7 generator=tkwf_dart_codegen v0.1.0

import 'models.g.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';
import 'query_builders.g.dart';
import 'services.g.dart';

/// Generated contract registry consumed by `TkwfHost.init(contracts: ...)`.
final TkwfContracts tkwfContracts = TkwfContracts(
  services: <Type, TkwfServiceFactory>{
    AuthService: AuthService.new,
    ChannelConfigService: ChannelConfigService.new,
    PaymentLogManageService: PaymentLogManageService.new,
    PaymentLogQueryService: PaymentLogQueryService.new,
    SystemService: SystemService.new,
  },
  queryBuilders: <Type, TkwfQueryBuilderFactory>{
    ChannelConfig: ChannelConfigQueryBuilder.new,
    PaymentLog: PaymentLogQueryBuilder.new,
  },
  clientErrorCodes: TkwfErrorCodes.all,
);
