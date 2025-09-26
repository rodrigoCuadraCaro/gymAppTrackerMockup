import 'package:dartz/dartz.dart';
import 'package:gym_subscriptions/gym_plans/data/datasources/plans_api.dart';
import 'package:gym_subscriptions/gym_plans/domain/models/gym_plan_model.dart';
import 'package:gym_subscriptions/gym_plans/domain/repositories/gym_plan_repository.dart';

class GymPlanRepositoryImpl implements GymPlanRepository {
  final GymPlansDataSource gymPlansDataSource;
  GymPlanRepositoryImpl({required this.gymPlansDataSource});

  @override
  Future<Either<Fail, List<GymPlanModel>>> getPlans() async {
    final response = await gymPlansDataSource.getAllPlans();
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

  @override
  Future<void> createPlan(GymPlanModel model) {
    // TODO: implement createPlan
    throw UnimplementedError();
  }
}
