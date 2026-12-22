import 'package:flutter/widgets.dart';

import 'app.dart';
import 'lab/lab_host.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final bundle = LabHostFactory.wire(useSecureLogin: false);
  await bundle.host.bootstrap();
  runApp(SdkLabApp(bundle: bundle));
}
