import 'package:material_ui/material_ui.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';
import 'package:tkwf_dart_flutter/tkwf_dart_flutter.dart';

import 'app.dart';
import 'contract/registry.g.dart';
import 'src/prefs_storage.dart';

const String _endpoint = String.fromEnvironment(
  'TKWF_ENDPOINT',
  defaultValue: 'http://localhost:5156/graphql',
);
const bool _useSecureLogin = bool.fromEnvironment(
  'TKWF_SECURE_LOGIN',
  // DMP-Lite Merchant uses loginByPassword over SSL by default (its
  // DMPUserHelper throws NotSupportedException for SecurePassword login).
  defaultValue: false,
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await PrefsStorage.create();
  final host = TkwfHost.init(
    storageKey: 'dmp_merchant_flutter_demo',
    contracts: tkwfContracts,
    options: TkwfOptions(
      endpoint: _endpoint,
      useSecureLogin: _useSecureLogin,
      storage: storage,
      heartbeat: TkwfHeartbeatConfig(
        interval: const Duration(minutes: 5),
        isActive: () => true,
      ),
    ),
  );
  await host.bootstrap();
  runApp(TkwfScope(host: host, child: MerchantApp(host: host)));
}
