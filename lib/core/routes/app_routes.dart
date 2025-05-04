import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_crm/core/theme/layouts/layouts.dart';
import 'package:gym_crm/features/welcome/presentation/bloc/welcome_bloc.dart';
import 'package:gym_crm/features/welcome/presentation/screens/welcome_page.dart';
import 'package:gym_subscriptions/gym_plans/data/datasources/datasources.dart';
import 'package:gym_subscriptions/gym_plans/data/repositories/gym_plan_repository.dart';
import 'package:gym_subscriptions/gym_plans/domain/usecases/gym_plan_usecases.dart';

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
                  (context) => WelcomeBloc(
                    getAllGymPlansUseCase: GetAllGymPlansUseCase(
                      GymPlanRepository(plansApi: PlansApi()),
                    ),
                  )..add(LoadPlansEvent()),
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
