import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gym_crm/core/utils/mixins/call_debouncer.dart';
import 'package:gym_crm/core/utils/validators/email_validation.dart';
import 'package:gym_subscriptions/gym_plans/domain/usecases/usecases.dart';

part 'welcome_event.dart';
part 'welcome_state.dart';

class WelcomeBloc extends Bloc<WelcomeEvent, WelcomeState> with CallDebouncer {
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

    on<EmailChangedEvent>((event, emit) {
      if (event.email.error != null) {
        emit(
          state.copyWith(
            email: event.email,
            status: WelcomeStatus.formzError,
            errorMessage:
                event.email.error?.name == 'invalid'
                    ? 'Correo electrónico inválido'
                    : 'Ingrese un correo electrónico',
          ),
        );
        return;
      }
      emit(state.copyWith(email: event.email, status: WelcomeStatus.initial));
    });
  }
}
