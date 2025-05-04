import 'package:dartz/dartz.dart';

import '../models/gym_plan_model.dart';

abstract class GymPlanRepository {
  Future<Either<Fail, List<GymPlanModel>>> getPlans();
  Future<void> createPlan(GymPlanModel model);
}
