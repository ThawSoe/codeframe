import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:code_frame/core/routes/app_routes.dart';
import 'package:code_frame/features/home/presentation/pages/home_page.dart';
import 'package:code_frame/features/welcome/presentation/pages/welcome_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.welcome,
  routes: [
    GoRoute(
      path: AppRoutes.welcome,
      name: 'welcome',
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const WelcomePage(),
      ),
    ),
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const HomePage(),
      ),
    ),
  ],
);
