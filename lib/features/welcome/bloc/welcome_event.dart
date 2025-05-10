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

class validateInputEvent extends WelcomeEvent {
  final String inputText;

  const validateInputEvent(this.inputText);

  @override
  List<Object?> get props => [inputText];
}

class SaveInputEvent extends WelcomeEvent {
  final String inputText;

  const SaveInputEvent(this.inputText);

  @override
  List<Object?> get props => [inputText];
}
