import 'package:get/get.dart';
import 'package:code_frame/core/routes/app_routes.dart';
import 'package:code_frame/features/home/presentation/bindings/home_binding.dart';
import 'package:code_frame/features/home/presentation/pages/home_page.dart';
import 'package:code_frame/features/welcome/presentation/pages/welcome_page.dart';

class AppPages {
  AppPages._();

  static const initial = AppRoutes.welcome;

  static final routes = [
    GetPage(name: AppRoutes.welcome, page: () => const WelcomePage()),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
  ];
}
