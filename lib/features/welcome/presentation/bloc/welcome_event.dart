part of 'welcome_bloc.dart';

sealed class WelcomeEvent extends Equatable {
  const WelcomeEvent();

  @override
  List<Object?> get props => [];
}

class LoadPlansEvent extends WelcomeEvent {
  const LoadPlansEvent();

  @override
  List<Object?> get props => [];
}

class LoadPlansFromCacheEvent extends WelcomeEvent {
  const LoadPlansFromCacheEvent();

  @override
  List<Object?> get props => [];
}
