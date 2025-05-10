import 'package:dartz/dartz.dart';
import 'package:gym_subscriptions/gym_plans/domain/models/models.dart';
import 'package:gym_subscriptions/gym_plans/domain/repositories/repositories.dart';

class GymPlansUseCases {
  final GymPlanRepository repository;

  GymPlansUseCases(this.repository);

  Future<Either<Fail, List<GymPlanModel>>> call() => repository.getPlans();
}
