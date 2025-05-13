import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gym_subscriptions/gym_plans/domain/usecases/usecases.dart';

part 'welcome_event.dart';
part 'welcome_state.dart';

class WelcomeBloc extends Bloc<WelcomeEvent, WelcomeState> {
  final GymPlansUseCases gymPlansUseCases;

  WelcomeBloc({required this.gymPlansUseCases})
    : super(WelcomeState.initial()) {
    on<NextStepEvent>((event, emit) {
      if (state.currentIndex < state.welcomeSteps.length - 1) {
        emit(
          state.copyWith(
            currentIndex: state.currentIndex + 1,
            status: WelcomeStatus.loaded,
          ),
        );
      } else {
        emit(state.copyWith(status: WelcomeStatus.success));
      }
    });

    on<PreviousStepEvent>((event, emit) {
      if (state.currentIndex > 0) {
        emit(
          state.copyWith(
            currentIndex: state.currentIndex - 1,
            status: WelcomeStatus.loaded,
          ),
        );
      } else {
        emit(state.copyWith(status: WelcomeStatus.initial));
      }
    });

    on<validateInputEvent>((event, emit) {
      if (event.inputText.isEmpty) {
        emit(
          state.copyWith(
            status: WelcomeStatus.error,
            errorMessage: 'Input cannot be empty',
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: WelcomeStatus.loaded,
            inputText: event.inputText,
          ),
        );
      }
    });

    on<SaveInputEvent>((event, emit) {
      emit(state.copyWith(status: WelcomeStatus.loading));

      if (event.inputText.isEmpty) {
        emit(
          state.copyWith(
            status: WelcomeStatus.error,
            errorMessage: 'Escriba un correo',
          ),
        );
        return;
      }

      emit(
        state.copyWith(
          status: WelcomeStatus.success,
          inputText: event.inputText,
        ),
      );
    });
  }
}
