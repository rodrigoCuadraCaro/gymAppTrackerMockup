import 'package:auth/domain/models/models.dart';
import 'package:auth/domain/usecases/usecases.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gym_crm/core/utils/mixins/call_debouncer.dart';
import 'package:gym_crm/core/utils/validators/email_validation.dart';
import 'package:gym_crm/core/utils/validators/generic_validations.dart';
import 'package:gym_crm/core/utils/validators/password_validation.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> with CallDebouncer {
  final AuthUseCases authUseCases;

  AuthBloc({required this.authUseCases}) : super(AuthState.initial()) {
    on<onEmailChangedEvent>((event, emit) {
      final email = EmailFormz.dirty(event.email);
      email.isValid
          ? emit(
            state.copyWith(
              status: AuthStatus.initial,
              errorMessage: null,
              email: email,
            ),
          )
          : emit(
            state.copyWith(
              status: AuthStatus.formzError,
              errorMessage: switch (email.error) {
                GenericValidations.empty => 'Ingrese un correo electrónico',
                GenericValidations.invalid => 'Correo electrónico inválido',
                _ => 'Ha ocurrido un error',
              },
            ),
          );
    }, transformer: debounceTransformer(const Duration(milliseconds: 500)));

    on<onPasswordChangedEvent>((event, emit) async {
      final passwordInput = PasswordFormz.dirty(event.password.toString());
      emit(
        state.copyWith(
          status: AuthStatus.initial,
          errorMessage: null,
          password: passwordInput,
        ),
      );
    });

    on<AuthLoginEvent>((event, emit) async {
      emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
      try {
        if (state.password?.error == GenericValidations.empty) {
          emit(
            state.copyWith(
              status: AuthStatus.passwordError,
              errorMessage: 'Ingrese una contraseña',
            ),
          );
          return;
        }

        if (state.email?.isNotValid ?? false) {
          emit(
            state.copyWith(
              status: AuthStatus.formzError,
              errorMessage: switch (state.email?.error) {
                GenericValidations.empty => 'Ingrese un correo electrónico',
                GenericValidations.invalid => 'Correo electrónico inválido',
                _ => 'Ha ocurrido un error',
              },
            ),
          );
          return;
        }
        // Simulate a network call
        var response = await authUseCases.signInWithEmailAndPassword(
          state.email?.value ?? '',
          state.password?.value ?? '',
        );
        response.fold(
          (failure) {
            emit(
              state.copyWith(
                status: AuthStatus.error,
                errorMessage: failure.failure.toString(),
              ),
            );
          },
          (user) {
            emit(AuthState.authenticated(user));
          },
        );
      } catch (e) {
        emit(
          state.copyWith(status: AuthStatus.error, errorMessage: e.toString()),
        );
      }
    });
  }
}
