import 'package:auth/domain/usecases/usecases.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_crm/core/blocs/auth/auth_bloc.dart';
import 'package:gym_crm/core/injection/dependency_injection.dart';
import 'package:gym_crm/core/theme/layouts/Phone_Layout.dart';
import 'package:gym_crm/features/login/presentation/login_page.dart';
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

                      if (state.status == AuthStatus.authenticated) {
                        context.go('/home');
                      }

                      if (state.status == AuthStatus.emailFound) {
                        toastification.show(
                          context: context,
                          title: Text('Cuenta encontrada'),
                          description: Text(
                            'Se ha encontrado una cuenta con ese correo electrónico',
                          ),
                          type: ToastificationType.success,
                          style: ToastificationStyle.flat,
                          dragToClose: false,
                          autoCloseDuration: Duration(seconds: 5),
                        );
                        context.go('/login');
                      }

                      if (state.status == AuthStatus.emailNotFound) {
                        toastification.show(
                          context: context,
                          title: Text('Cuenta no encontrada'),
                          description: Text(
                            'No se ha encontrado una cuenta con ese correo electrónico\nRegistrate ahora!',
                          ),
                          type: ToastificationType.warning,
                          style: ToastificationStyle.flat,
                          dragToClose: false,
                          autoCloseDuration: Duration(seconds: 5),
                        );
                      }
                    },
                  ),
                  BlocListener<WelcomeBloc, WelcomeState>(
                    listener: (context, state) {
                      if (state.status == WelcomeStatus.success) {}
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
            GoRoute(
              path: '/login',
              name: 'login',
              builder: (context, state) => const LoginPage(),
            ),
          ],
        ),
      ],
    );
  }
}
