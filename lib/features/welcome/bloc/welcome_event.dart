part of 'welcome_bloc.dart';

sealed class WelcomeEvent extends Equatable {
  const WelcomeEvent();

  @override
  List<Object?> get props => [];
}

class NextStepEvent extends WelcomeEvent {
  const NextStepEvent();

  @override
  List<Object?> get props => [];
}

class PreviousStepEvent extends WelcomeEvent {
  const PreviousStepEvent();

  @override
  List<Object?> get props => [];
}

class EmailChangedEvent extends WelcomeEvent {
  final EmailFormz email;

  const EmailChangedEvent(this.email);

  @override
  List<Object?> get props => [email];
}

class SearchEmailEvent extends WelcomeEvent {
  final String? email;

  const SearchEmailEvent(this.email);

  @override
  List<Object?> get props => [email];
}
