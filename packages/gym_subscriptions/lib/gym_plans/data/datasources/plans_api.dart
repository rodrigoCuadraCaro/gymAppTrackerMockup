import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gym_subscriptions/gym_plans/data/entities/gym_plan.dart';

class GymPlansDataSource {
  final Dio _dio;

  GymPlansDataSource(this._dio);

  // Future<Either<Fail, List<GymPlanEntity>>> getAllPlans() async {
  //   try {
  //     final response = await _dio.get('/gym_plans');
  //     if (response.statusCode == 200) {
  //       List<GymPlanEntity> plans = (response.data as List)
  //           .map((plan) => GymPlanEntity.fromJson(plan))
  //           .toList();
  //       return right(plans);
  //     } else {
  //       return left(Fail('Failed to load gym plans'));
  //     }
  //   } on DioException catch (e) {
  //     return left(Fail(e.stackTrace));
  //   }
  // }

  Future<Either<Fail, List<GymPlanEntity>>> getAllPlans() async {
    await Future.delayed(Duration(seconds: 5));
    var response = await simmulatedApiCall();
    return response;
  }

  Future<Either<Fail, List<GymPlanEntity>>> simmulatedApiCall() async {
    var json = [
      {
        "id": "1",
        "name": "Basic Plan",
        "description": "Access to gym facilities",
        "price": 29.99,
        "duration": "1 month",
        "image_url": "https://example.com/basic_plan.jpg",
        "conditions": [
          {
            "id": "1",
            "discount_percentage": 10,
            "starts_at": null,
            "ends_at": null,
            "users_allowed": ["user1", "user2"],
          },
        ],
      },
      {
        "id": "2",
        "name": "Premium Plan",
        "description": "Access to gym facilities and classes",
        "price": 49.99,
        "duration": "1 month",
        "image_url": "https://example.com/premium_plan.jpg",
        "conditions": [
          {
            "id": "2",
            "discount_percentage": 20,
            "starts_at": null,
            "ends_at": null,
            "users_allowed": ["user3", "user4"],
          },
        ],
      },
      {
        "id": "2",
        "name": "Premium Plan",
        "description": "Access to gym facilities and classes",
        "price": 49.99,
        "duration": "1 month",
        "image_url": "https://example.com/premium_plan.jpg",
        "conditions": [
          {
            "id": "2",
            "discount_percentage": 20,
            "starts_at": null,
            "ends_at": null,
            "users_allowed": ["user3", "user4"],
          },
        ],
      },
      {
        "id": "2",
        "name": "Premium Plan",
        "description": "Access to gym facilities and classes",
        "price": 49.99,
        "duration": "1 month",
        "image_url": "https://example.com/premium_plan.jpg",
        "conditions": [
          {
            "id": "2",
            "discount_percentage": 20,
            "starts_at": null,
            "ends_at": null,
            "users_allowed": ["user3", "user4"],
          },
        ],
      },
      {
        "id": "2",
        "name": "Premium Plan",
        "description": "Access to gym facilities and classes",
        "price": 49.99,
        "duration": "1 month",
        "image_url": "https://example.com/premium_plan.jpg",
        "conditions": [
          {
            "id": "2",
            "discount_percentage": 20,
            "starts_at": null,
            "ends_at": null,
            "users_allowed": ["user3", "user4"],
          },
        ],
      },
      {
        "id": "2",
        "name": "Premium Plan",
        "description": "Access to gym facilities and classes",
        "price": 49.99,
        "duration": "1 month",
        "image_url": "https://example.com/premium_plan.jpg",
        "conditions": [
          {
            "id": "2",
            "discount_percentage": 20,
            "starts_at": null,
            "ends_at": null,
            "users_allowed": ["user3", "user4"],
          },
        ],
      },
      {
        "id": "2",
        "name": "Premium Plan",
        "description": "Access to gym facilities and classes",
        "price": 49.99,
        "duration": "1 month",
        "image_url": "https://example.com/premium_plan.jpg",
        "conditions": [
          {
            "id": "2",
            "discount_percentage": 20,
            "starts_at": null,
            "ends_at": null,
            "users_allowed": ["user3", "user4"],
          },
        ],
      },
      {
        "id": "2",
        "name": "Premium Plan",
        "description": "Access to gym facilities and classes",
        "price": 49.99,
        "duration": "1 month",
        "image_url": "https://example.com/premium_plan.jpg",
        "conditions": [
          {
            "id": "2",
            "discount_percentage": 20,
            "starts_at": null,
            "ends_at": null,
            "users_allowed": ["user3", "user4"],
          },
        ],
      },
      {
        "id": "2",
        "name": "Premium Plan",
        "description": "Access to gym facilities and classes",
        "price": 49.99,
        "duration": "1 month",
        "image_url": "https://example.com/premium_plan.jpg",
        "conditions": [
          {
            "id": "2",
            "discount_percentage": 20,
            "starts_at": null,
            "ends_at": null,
            "users_allowed": ["user3", "user4"],
          },
        ],
      },
      {
        "id": "2",
        "name": "Premium Plan",
        "description": "Access to gym facilities and classes",
        "price": 49.99,
        "duration": "1 month",
        "image_url": "https://example.com/premium_plan.jpg",
        "conditions": [
          {
            "id": "2",
            "discount_percentage": 20,
            "starts_at": null,
            "ends_at": null,
            "users_allowed": ["user3", "user4"],
          },
        ],
      },
    ];

    try {
      List<GymPlanEntity> plans =
          json.map((plan) => GymPlanEntity.fromJson(plan)).toList();
      return right(plans);
    } catch (e) {
      return left(Fail(e.toString()));
    }
  }
}
