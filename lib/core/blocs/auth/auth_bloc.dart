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
          ? emit(state.copyWith(status: AuthStatus.initial, errorMessage: null))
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
              status: AuthStatus.formzError,
              errorMessage: password.error.toString(),
            ),
          );
    });

    on<AuthLoginEvent>((event, emit) async {
      emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
      try {
        // Simulate a network call
        var response = await authUseCases.signInWithEmailAndPassword(
          event.email,
          event.password,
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
