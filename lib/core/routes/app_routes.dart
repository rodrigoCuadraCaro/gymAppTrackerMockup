import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_crm/core/theme/layouts/layouts.dart';
import 'package:gym_crm/features/welcome/presentation/screens/welcome_page.dart';

class AppRouter {
  late final GoRouter router;

  AppRouter() {
    router = GoRouter(
      initialLocation: '/welcome',
      routes: [
        ShellRoute(
          builder: (context, state, child) {
            return PhoneLayout(
              body: child,
              appBar: AppBar(title: const Text('Gym App'), centerTitle: true),
            );
          },
          routes: [
            GoRoute(
              path: '/welcome',
              name: 'welcome',
              builder: (context, state) => const WelcomePage(),
            ),
          ],
        ),
      ],
    );
  }
}
