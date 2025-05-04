import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gym_subscriptions/gym_plans/domain/models/models.dart';
import 'package:gym_subscriptions/gym_plans/domain/usecases/usecases.dart';

part 'welcome_event.dart';
part 'welcome_state.dart';

class WelcomeBloc extends Bloc<WelcomeEvent, WelcomeState> {
  final GetAllGymPlansUseCase getAllGymPlansUseCase;

  WelcomeBloc({required this.getAllGymPlansUseCase})
    : super(WelcomeState.initial()) {
    on<LoadPlansEvent>((event, emit) async {
      emit(WelcomeState.loading());
      //Future.delayed(Duration(seconds: 5));
      var result = await getAllGymPlansUseCase.call();
      result.fold(
        (fail) {
          emit(WelcomeState.error(fail.failure.toString()));
        },
        (plans) {
          if (plans.isEmpty) {
            emit(WelcomeState.empty());
          } else {
            emit(WelcomeState.loaded(plans));
          }
        },
      );
    });
  }
}
