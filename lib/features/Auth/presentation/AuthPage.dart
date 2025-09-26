import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_crm/core/blocs/auth/auth_bloc.dart';
import 'package:gym_crm/core/routes/app_routes.dart';
import 'package:gym_crm/core/theme/text/app_text_theme.dart';
import 'package:gym_crm/features/Auth/widgets/app_elevated_button.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      buildWhen: (previous, current) {
        return previous.status != current.status ||
            previous.errorMessage != current.errorMessage;
      },
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              'assets/images/gym_duo.png',
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    alignment: Alignment.center,
                    child: Text(
                      'Bienvenido a tu nueva forma',
                      style: AppText.headline(
                        context,
                        styleOverride: TextStyle(
                          fontSize: 26.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Unete a la comunidad de gimnasios locales y disfruta de una experiencia fitness en todo momento y cerca de ti',
                    style: AppText.subhead(
                      context,
                      styleOverride: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 100),
                  AppButton(
                    onPressed: () {
                      context.go(AppRoutes.login);
                    },
                    text: 'Iniciar Sesión',
                    style: ElevatedButton.styleFrom(
                      fixedSize: Size(double.maxFinite, 55),
                    ),
                  ),
                  const SizedBox(height: 20),
                  AppButton(
                    onPressed: () {
                      context.go(AppRoutes.register);
                    },
                    variant: AppButtonVariant.secondary,
                    text: 'Registrate',
                    style: ElevatedButton.styleFrom(
                      fixedSize: Size(double.maxFinite, 55),
                    ),
                  ),
                  const SizedBox(height: 150),
                  Text(
                    'Al continuar aceptas nuestros Términos de Servicio y Política de Privacidad',
                    textAlign: TextAlign.center,
                    style: AppText.caption(
                      context,
                      styleOverride: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        );
      },
    );
  }
}
