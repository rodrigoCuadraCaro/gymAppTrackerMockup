import 'package:auth/domain/models/models.dart';
import 'package:auth/domain/usecases/usecases.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gym_crm/core/utils/mixins/call_debouncer.dart';
import 'package:gym_crm/core/utils/validators/email_validation.dart';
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
              errorMessage:
                  email.error?.name == 'invalid'
                      ? 'Correo electrónico inválido'
                      : 'Ingrese un correo electrónico ',
            ),
          );
    }, transformer: debounceTransformer(const Duration(milliseconds: 500)));

    on<onPasswordChangedEvent>((event, emit) async {
      final password = PasswordFormz.dirty(event.password);
      password.isValid
          ? emit(state.copyWith(status: AuthStatus.initial, errorMessage: null))
          : emit(
            state.copyWith(
              status: AuthStatus.passwordError,
              errorMessage: password.error.toString(),
            ),
          );
    });

    on<AuthLoginEvent>((event, emit) async {
      emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
      try {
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

    on<onSearchEmailEvent>((event, emit) async {
      emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
      try {
        if (state.email!.isValid) {
          emit(state.copyWith(status: AuthStatus.initial, errorMessage: null));
        } else {
          emit(
            state.copyWith(
              status: AuthStatus.formzError,
              errorMessage: 'Ingrese un correo electrónico válido',
            ),
          );
          return;
        }

        var response = await authUseCases.searchEmail(state.email?.value ?? '');
        response.fold(
          (failure) {
            emit(
              state.copyWith(
                status: AuthStatus.error,
                errorMessage: failure.failure.toString(),
              ),
            );
          },
          (found) {
            found
                ? emit(
                  state.copyWith(
                    status: AuthStatus.emailFound,
                    errorMessage: null,
                  ),
                )
                : emit(
                  state.copyWith(
                    status: AuthStatus.emailNotFound,
                    errorMessage:
                        'No se encontró una cuenta con ese correo electrónico.\nRegistrate ahora!',
                  ),
                );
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
