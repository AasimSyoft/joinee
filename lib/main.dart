import 'package:flutter/services.dart';

import 'common_libs.dart';
import 'src/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  final container = ProviderContainer();
  await container.read(sharedPreferencesProvider.future);
  await container.read(packageInfoProvider.future);
  await container.read(deviceIdProvider.future);
  runApp(UncontrolledProviderScope(container: container, child: const App()));
}
