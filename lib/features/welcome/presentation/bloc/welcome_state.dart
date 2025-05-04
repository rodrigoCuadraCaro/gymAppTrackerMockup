part of 'welcome_bloc.dart';

enum WelcomeStatus { initial, loading, loaded, empty, error, success }

class WelcomeState extends Equatable {
  final WelcomeStatus status;
  final List<GymPlanModel> plans;
  final String? errorMessage;

  const WelcomeState({
    this.status = WelcomeStatus.initial,
    this.plans = const [],
    this.errorMessage,
  });

  // Named constructors for clarity
  const WelcomeState.initial()
    : status = WelcomeStatus.initial,
      plans = const [],
      errorMessage = null;

  const WelcomeState.loading()
    : status = WelcomeStatus.loading,
      plans = const [],
      errorMessage = null;

  const WelcomeState.loaded(List<GymPlanModel> plans)
    : status = WelcomeStatus.loaded,
      plans = plans,
      errorMessage = null;

  const WelcomeState.empty()
    : status = WelcomeStatus.empty,
      plans = const [],
      errorMessage = null;

  const WelcomeState.error(String message)
    : status = WelcomeStatus.error,
      plans = const [],
      errorMessage = message;

  @override
  List<Object?> get props => [status, plans, errorMessage];
}
