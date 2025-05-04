import 'package:dartz/dartz.dart';

import '../../data/repositories/gym_plan_repository.dart';
import '../models/gym_plan_model.dart';

class GetAllGymPlansUseCase {
  final GymPlanRepository repository;

  GetAllGymPlansUseCase(this.repository);

  Future<Either<Fail, List<GymPlanModel>>> call() => repository.getPlans();
}
