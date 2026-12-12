import 'package:flutter/material.dart';
import 'package:flutter_demo_book/core/routes.dart';
import 'package:flutter_demo_book/features/ip_info/presentation/ip_info_page.dart';
import 'package:flutter_demo_book/features/newfeature/presentation/second_page.dart';
import 'package:go_router/go_router.dart';

final class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoute.homePath,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: AppRoute.homePath,
        name: AppRoute.home,
        builder: (context, state) => const IpInfoPage(),
        routes: <RouteBase>[
          GoRoute(
            path: AppRoute.secondPath,
            name: AppRoute.second,
            builder: (context, state) => const SecondPage(),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text(state.error.toString()))),
  );
}
