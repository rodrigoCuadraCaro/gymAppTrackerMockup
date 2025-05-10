import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_crm/core/injection/dependency_injection.dart';
import 'package:gym_crm/core/theme/layouts/Phone_Layout.dart';
import 'package:gym_crm/features/welcome/presentation/bloc/welcome_bloc.dart';
import 'package:gym_crm/features/welcome/presentation/screens/welcome_page.dart';
import 'package:gym_subscriptions/gym_plans/domain/usecases/usecases.dart';

class AppRouter {
  late final GoRouter router;

  AppRouter() {
    router = GoRouter(
      initialLocation: '/welcome',
      routes: [
        ShellRoute(
          builder: (context, state, child) {
            return BlocProvider(
              create:
                  (context) =>
                      WelcomeBloc(gymPlansUseCases: getIt<GymPlansUseCases>())
                        ..add(LoadPlansEvent()),
              child: PhoneLayout(
                body: child,
                appBar: AppBar(title: const Text('Gym App'), centerTitle: true),
              ),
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
