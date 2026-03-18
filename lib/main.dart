import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:code_frame/core/bindings/initial_binding.dart';
import 'package:code_frame/core/config/env_config.dart';
import 'package:code_frame/core/localization/app_translations.dart';
import 'package:code_frame/core/routes/app_pages.dart';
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
  Get.put(LocalService.instance, permanent: true);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: FlavorConfig.appName,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      translations: AppTranslations(),
      locale: const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),
      initialBinding: InitialBinding(),
      getPages: AppPages.routes,
      initialRoute: AppPages.initial,
      debugShowCheckedModeBanner: false,
    );
  }
}
