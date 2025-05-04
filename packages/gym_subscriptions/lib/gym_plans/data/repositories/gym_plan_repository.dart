import 'package:dartz/dartz.dart';
import 'package:gym_subscriptions/gym_plans/data/datasources/plans_api.dart';
import 'package:gym_subscriptions/gym_plans/domain/models/gym_plan_model.dart';

class GymPlanRepository {
  final PlansApi plansApi;
  GymPlanRepository({required this.plansApi});

  Future<Either<Fail, List<GymPlanModel>>> getPlans() async {
    final response = await plansApi.getAllPlans();
    return response.fold(
      (fail) {
        return left(fail);
      },
      (plans) {
        List<GymPlanModel> gymPlans =
            plans.map((plan) => GymPlanModel.fromEntity(plan)).toList();
        return right(gymPlans);
      },
    );
  }
}
