import 'package:dartz/dartz.dart';
import 'package:gym_subscriptions/gym_plans/domain/models/models.dart';

abstract class GymPlanRepository {
  Future<Either<Fail, List<GymPlanModel>>> getPlans();
  Future<void> createPlan(GymPlanModel model);
}
