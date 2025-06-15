import 'package:auth/domain/usecases/usecases.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_crm/core/blocs/auth/auth_bloc.dart';
import 'package:gym_crm/core/injection/dependency_injection.dart';
import 'package:gym_crm/core/routes/app_routes.dart';
import 'package:gym_crm/core/theme/layouts/Phone_Layout.dart';
import 'package:gym_crm/features/Auth//presentation/AuthPage.dart';
import 'package:gym_crm/features/Auth/presentation/login_page.dart';
import 'package:gym_crm/features/Auth/presentation/register_page.dart';
import 'package:gym_crm/features/home/presentation/home_page.dart';
import 'package:gym_crm/features/welcome/bloc/welcome_bloc.dart';
import 'package:gym_crm/features/welcome/presentation/welcome_page.dart';
import 'package:gym_subscriptions/gym_plans/domain/usecases/usecases.dart';

class AppRouter {
  late final GoRouter router;

  AppRouter() {
    router = GoRouter(
      initialLocation: AppRoutes.welcome,
      routes: [
        ShellRoute(
          builder: (context, state, child) {
            return MultiBlocProvider(
              providers: [
                BlocProvider(
                  create:
                      (context) =>
                          AuthBloc(authUseCases: getIt<AuthUseCases>()),
                ),
              ],
              child: PhoneLayoutFullScreen(body: child),
            );
          },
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
                  ],
                  child: MultiBlocListener(
                    listeners: [
                      BlocListener<AuthBloc, AuthState>(
                        listener: (context, state) {
                          if (state.status == AuthStatus.error) {
                            if (state.status == AuthStatus.error) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    state.errorMessage ?? 'Error desconocido',
                                  ),
                                ),
                              );
                            }
                          }

                          if (state.status == AuthStatus.authenticated) {
                            context.go(AppRoutes.home);
                          }
                        },
                      ),
                      BlocListener<WelcomeBloc, WelcomeState>(
                        listener: (context, state) {
                          if (state.status == WelcomeStatus.success) {}
                        },
                      ),
                    ],
                    child: PhoneLayoutFullScreen(body: child),
                  ),
                );
              },
              routes: [
                GoRoute(
                  path: AppRoutes.welcome,
                  name: 'welcome',
                  builder: (context, state) => const WelcomePage(),
                ),
                GoRoute(
                  path: AppRoutes.auth,
                  name: 'auth',
                  builder: (context, state) => const AuthPage(),
                ),
                GoRoute(
                  path: AppRoutes.login,
                  name: 'login',
                  builder: (context, state) => const LoginPage(),
                ),
                GoRoute(
                  path: AppRoutes.register,
                  name: 'register',
                  builder: (context, state) => const RegisterPage(),
                ),
              ],
            ),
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
                    BlocProvider.value(value: context.read<AuthBloc>()),
                  ],
                  child: MultiBlocListener(
                    listeners: [
                      BlocListener<AuthBloc, AuthState>(
                        listener: (context, state) {
                          if (state.status == AuthStatus.unauthenticated) {
                            context.go(AppRoutes.auth);
                          }
                        },
                      ),
                    ],
                    child: PhoneLayout(
                      appBar: AppBar(
                        title: Text('Home'),
                        centerTitle: false,
                        titleTextStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      body: child,
                    ),
                  ),
                );
              },
              routes: [
                GoRoute(
                  path: AppRoutes.home,
                  name: 'Home',
                  builder: (context, state) => const HomePage(),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
