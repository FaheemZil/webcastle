import 'package:flutter/material.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:test_perf/app/app.bottomsheets.dart';
import 'package:test_perf/app/app.dialogs.dart';
import 'package:test_perf/app/app.locator.dart';
import 'package:test_perf/app/app.router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  setupDialogUi();
  setupBottomSheetUi();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: Routes.loginView,
      onGenerateRoute: StackedRouter().onGenerateRoute,
      navigatorKey: StackedService.navigatorKey,
      navigatorObservers: [StackedService.routeObserver],
    );
  }
}
