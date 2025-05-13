import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_signin_button/flutter_signin_button.dart';
import 'package:gym_crm/core/blocs/auth/auth_bloc.dart';
import 'package:gym_crm/core/theme/text/app_text_theme.dart';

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
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Que bueno que volviste!',
                style: AppTextTheme.headline,
                textAlign: TextAlign.start,
              ),
              Text(
                'Inicia sesión para continuar',
                style: AppTextTheme.subhead.copyWith(fontSize: 14),
                textAlign: TextAlign.start,
              ),
              const SizedBox(height: 30),
              Form(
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
                            state.status == AuthStatus.formzError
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
                          context.read<AuthBloc>().add(onSearchEmailEvent());
                        },
                        child: Text(
                          'Olvidé mi contraseña',
                          style: AppTextTheme.subhead.copyWith(fontSize: 14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    state.status == AuthStatus.loading
                        ? ElevatedButton(
                          onPressed: () {},
                          child: CircularProgressIndicator(),
                        )
                        : ElevatedButton(
                          onPressed: () {
                            context.read<AuthBloc>().add(AuthLoginEvent());
                          },
                          child: Text('Iniciar Sesión'),
                        ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text('o'),
                        ),
                        Expanded(child: Divider()),
                      ],
                    ),
                    const SizedBox(height: 15),
                    SignInButton(
                      Buttons.GoogleDark,
                      text: 'Ingresar con Google',
                      onPressed: () {},
                    ),
                    SignInButton(
                      Buttons.AppleDark,
                      text: 'Ingresar con Apple',
                      onPressed: () {},
                    ),
                    SignInButton(
                      Buttons.FacebookNew,
                      text: 'Ingresar con Facebook',
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
