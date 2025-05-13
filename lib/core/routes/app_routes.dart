import 'package:auth/domain/usecases/usecases.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_crm/core/blocs/auth/auth_bloc.dart';
import 'package:gym_crm/core/injection/dependency_injection.dart';
import 'package:gym_crm/core/theme/layouts/Phone_Layout.dart';
import 'package:gym_crm/features/welcome/bloc/welcome_bloc.dart';
import 'package:gym_crm/features/welcome/presentation/welcome_page.dart';
import 'package:gym_subscriptions/gym_plans/domain/usecases/usecases.dart';
import 'package:toastification/toastification.dart';

class AppRouter {
  late final GoRouter router;

  AppRouter() {
    router = GoRouter(
      initialLocation: '/welcome',
      routes: [
        ShellRoute(
          builder: (context, state, child) {
            return MultiBlocProvider(
              providers: [
                BlocProvider(
                  create:
                      (context) => WelcomeBloc(
                        gymPlansUseCases: getIt<GymPlansUseCases>(),
                      ),
                ),
                BlocProvider(
                  create:
                      (context) =>
                          AuthBloc(authUseCases: getIt<AuthUseCases>()),
                ),
              ],
              child: MultiBlocListener(
                listeners: [
                  BlocListener<AuthBloc, AuthState>(
                    listener: (context, state) {
                      if (state.status == AuthStatus.error) {
                        toastification.show(
                          context: context,
                          title: Text('Error'),
                          description: Text(
                            state.errorMessage ?? 'Error desconocido',
                          ),
                          type: ToastificationType.error,
                          style: ToastificationStyle.flat,
                          dragToClose: false,
                          autoCloseDuration: Duration(seconds: 5),
                        );
                      }
                    },
                  ),
                  BlocListener<WelcomeBloc, WelcomeState>(
                    listener: (context, state) {
                      if (state.status == WelcomeStatus.success) {
                        context.read<AuthBloc>().add(
                          AuthLoginEvent(
                            email: state.inputText ?? '',
                            password:
                                'dummyPassword', // Replace with actual password
                          ),
                        );
                      }
                    },
                  ),
                ],
                child: PhoneLayout(
                  body: child,
                  appBar: AppBar(
                    title: const Text('Gym App'),
                    centerTitle: true,
                  ),
                ),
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
