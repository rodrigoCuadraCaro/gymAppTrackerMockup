part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthStartInitialEvent extends AuthEvent {
  const AuthStartInitialEvent();

  @override
  List<Object?> get props => [];
}

class AuthLoginEvent extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginEvent({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class onEmailChangedEvent extends AuthEvent {
  final String email;

  const onEmailChangedEvent(this.email);

  @override
  List<Object?> get props => [email];
}

class onPasswordChangedEvent extends AuthEvent {
  final String password;

  const onPasswordChangedEvent(this.password);

  @override
  List<Object?> get props => [password];
}

class AuthLogoutEvent extends AuthEvent {
  const AuthLogoutEvent();

  @override
  List<Object?> get props => [];
}
