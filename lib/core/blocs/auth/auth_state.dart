part of 'auth_bloc.dart';

enum AuthStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
  success,
  emailFound,
  emailNotFound,
  formzError,
  passwordError,
}

class AuthState {
  final AuthStatus status;
  final UserModel? user;
  final EmailFormz? email;
  final PasswordFormz? password;
  final bool isValid;
  final String? errorMessage;

  const AuthState(
    this.email,
    this.password,
    this.isValid, {
    required this.status,
    this.user,
    this.errorMessage,
  });

  AuthState copyWith({
    AuthStatus? status,
    UserModel? user,
    String? errorMessage,
    EmailFormz? email,
    PasswordFormz? password,
    bool? isValid,
  }) {
    return AuthState(
      email ?? this.email,
      password ?? this.password,
      isValid ?? this.isValid,
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  factory AuthState.initial() {
    return const AuthState(
      EmailFormz.pure(),
      PasswordFormz.pure(),
      false,
      status: AuthStatus.initial,
    );
  }

  factory AuthState.authenticated(UserModel user) {
    return AuthState(
      EmailFormz.pure(),
      PasswordFormz.pure(),
      false,
      status: AuthStatus.authenticated,
      user: user,
    );
  }
}
