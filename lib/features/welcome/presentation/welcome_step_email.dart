import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gym_crm/core/blocs/auth/auth_bloc.dart';
import 'package:gym_crm/core/theme/text/app_text_theme.dart';
import 'package:gym_crm/features/welcome/bloc/welcome_bloc.dart';

class WelcomeStepEmail extends StatelessWidget {
  const WelcomeStepEmail({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WelcomeBloc, WelcomeState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Crea tu cuenta\ne inicia tu mejor forma!',
                style: AppTextTheme.headline,
              ),
              Text(
                '(Puedes pedir que tu gym pre-registre tus datos!)',
                style: AppTextTheme.subhead.copyWith(fontSize: 14),
              ),
              const SizedBox(height: 30),
              BlocBuilder<AuthBloc, AuthState>(
                buildWhen: (previous, current) {
                  return previous.status != current.status ||
                      previous.errorMessage != current.errorMessage;
                },
                builder: (BuildContext context, AuthState authState) {
                  return Form(
                    child: Column(
                      children: [
                        TextFormField(
                          decoration: InputDecoration(
                            labelText: 'Email',
                            errorText:
                                authState.status == AuthStatus.formzError
                                    ? authState.errorMessage
                                    : null,
                          ),
                          onChanged: (value) {
                            context.read<AuthBloc>().add(
                              onEmailChangedEvent(value),
                            );
                          },
                        ),
                        const SizedBox(height: 20),
                        authState.status == AuthStatus.loading
                            ? CircularProgressIndicator()
                            : ElevatedButton(
                              onPressed: () {
                                context.read<AuthBloc>().add(
                                  AuthLoginEvent(
                                    email: state.inputText ?? '',
                                    password:
                                        'dummyPassword', // Replace with actual password
                                  ),
                                );
                              },
                              child: Text('Comenzar Registro'),
                            ),
                      ],
                    ),
                  );
                },
              ),
              const Spacer(),
              TextButton(onPressed: () {}, child: Text('Ya tengo cuenta')),
            ],
          ),
        );
      },
    );
  }
}
