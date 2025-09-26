part of 'welcome_bloc.dart';

enum WelcomeStatus { initial, loading, loaded, error, success, formzError }

class WelcomeState extends Equatable {
  final WelcomeStatus status;
  final List<int> welcomeSteps;
  final int currentIndex;
  final String? errorMessage;
  final EmailFormz? email;

  const WelcomeState({
    required this.status,
    required this.welcomeSteps,
    required this.currentIndex,
    this.errorMessage,
    this.email,
  });

  WelcomeState copyWith({
    WelcomeStatus? status,
    List<int>? welcomeSteps,
    int? currentIndex,
    String? errorMessage,
    EmailFormz? email,
  }) {
    return WelcomeState(
      status: status ?? this.status,
      welcomeSteps: welcomeSteps ?? this.welcomeSteps,
      currentIndex: currentIndex ?? this.currentIndex,
      errorMessage: errorMessage ?? this.errorMessage,
      email: email ?? this.email,
    );
  }

  factory WelcomeState.initial() {
    return const WelcomeState(
      status: WelcomeStatus.initial,
      welcomeSteps: [1, 2, 3],
      currentIndex: 0,
    );
  }

  factory WelcomeState.loading() {
    return const WelcomeState(
      status: WelcomeStatus.loading,
      welcomeSteps: [1, 2, 3],
      currentIndex: 0,
    );
  }

  @override
  List<Object?> get props => [status, welcomeSteps, currentIndex, errorMessage];
}
