import 'package:flutter/material.dart';
import 'package:gym_crm/core/injection/dependency_injection.dart';
import 'package:gym_crm/core/theme/app_theme.dart';

import 'core/routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  late final AppRouter _router;

  MyApp({super.key}) {
    _router = AppRouter();
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Gym App',
      routerConfig: _router.router,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
    );
  }
}
