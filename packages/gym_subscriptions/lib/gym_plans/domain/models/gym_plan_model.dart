import 'package:equatable/equatable.dart';

import '../../data/entities/entities.dart';
import 'plan_conditions.dart';

class GymPlanModel extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final String duration;
  final String imageUrl;
  final List<PlanConditionsModel> conditions;

  const GymPlanModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
    required this.imageUrl,
    required this.conditions,
  });

  factory GymPlanModel.fromJson(Map<String, dynamic> json) {
    return GymPlanModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      duration: json['duration'],
      imageUrl: json['image_url'],
      conditions:
          (json['conditions'] as List)
              .map((condition) => PlanConditionsModel.fromJson(condition))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'duration': duration,
      'image_url': imageUrl,
      'conditions': conditions.map((condition) => condition.toJson()).toList(),
    };
  }

  factory GymPlanModel.fromEntity(GymPlanEntity entity) {
    return GymPlanModel(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      price: entity.price,
      duration: entity.duration,
      imageUrl: entity.imageUrl,
      conditions:
          entity.conditions
              .map((condition) => PlanConditionsModel.fromEntity(condition))
              .toList(),
    );
  }

  Map<String, dynamic> toEntity() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'duration': duration,
      'image_url': imageUrl,
      'conditions':
          conditions.map((condition) => condition.toEntity()).toList(),
    };
  }

  @override
  List<Object?> get props => [id, name, description, price, duration, imageUrl];
}
