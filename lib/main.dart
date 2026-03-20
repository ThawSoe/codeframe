import 'package:flutter/material.dart';
import 'package:code_frame/core/config/env_config.dart';
import 'package:code_frame/core/di/injection_container.dart';
import 'package:code_frame/core/routes/app_router.dart';
import 'package:code_frame/core/services/local_service.dart';
import 'package:code_frame/core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlavorConfig.init(AppFlavor.prod);

  await _initServices();

  runApp(const MyApp());
}

Future<void> _initServices() async {
  await LocalService.instance.init();
  await initializeDependencies();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: FlavorConfig.appName,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
