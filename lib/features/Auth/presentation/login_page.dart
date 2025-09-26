import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gym_crm/core/blocs/auth/auth_bloc.dart';
import 'package:gym_crm/core/theme/text/app_text_theme.dart';
import 'package:gym_crm/features/Auth/widgets/app_elevated_button.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      buildWhen: (previous, current) {
        return previous.status != current.status ||
            previous.errorMessage != current.errorMessage;
      },
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 25),
              Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Bienvenido devuelta!',
                  style: AppText.headline(
                    context,
                    styleOverride: TextStyle(
                      fontSize: 45,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  textAlign: TextAlign.start,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Estar aquí ya es un gran paso hacia tus metas!',
                style: AppText.subhead(
                  context,
                  styleOverride: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                textAlign: TextAlign.start,
              ),
              const SizedBox(height: 20),
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  return Form(
                    child: Column(
                      children: [
                        TextFormField(
                          decoration: InputDecoration(
                            labelText: 'Email',
                            errorText:
                                state.status == AuthStatus.formzError
                                    ? state.errorMessage
                                    : null,
                          ),
                          onChanged: (value) {
                            context.read<AuthBloc>().add(
                              onEmailChangedEvent(value),
                            );
                          },
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: 'Contraseña',
                            errorText:
                                state.status == AuthStatus.passwordError
                                    ? state.errorMessage
                                    : null,
                          ),
                          onChanged: (value) {
                            context.read<AuthBloc>().add(
                              onPasswordChangedEvent(value),
                            );
                          },
                        ),
                        Container(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              context.read<AuthBloc>().add(
                                onSearchEmailEvent(),
                              );
                            },
                            child: Text(
                              'Olvidé mi contraseña',
                              style: AppText.subhead(
                                context,
                                styleOverride: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.blue,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        state.status == AuthStatus.loading
                            ? AppButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                fixedSize: Size(double.maxFinite, 55),
                              ),
                              variant: AppButtonVariant.primary,
                              child: CircularProgressIndicator(),
                            )
                            : AppButton(
                              onPressed: () {
                                context.read<AuthBloc>().add(AuthLoginEvent());
                              },
                              variant: AppButtonVariant.primary,
                              style: ElevatedButton.styleFrom(
                                fixedSize: Size(double.maxFinite, 55),
                              ),
                              child: Text('Iniciar Sesión'),
                            ),
                      ],
                    ),
                  );
                },
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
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
              ),
            ],
          ),
        );
      },
    );
  }
}
