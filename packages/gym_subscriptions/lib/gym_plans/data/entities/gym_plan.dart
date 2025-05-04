import 'package:equatable/equatable.dart';

import 'entities.dart';

class GymPlanEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final String duration;
  final String imageUrl;
  final List<PlanConditionsEntity> conditions;

  const GymPlanEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
    required this.imageUrl,
    required this.conditions,
  });

  GymPlanEntity copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? duration,
    String? imageUrl,
    List<PlanConditionsEntity>? conditions,
  }) {
    return GymPlanEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      duration: duration ?? this.duration,
      imageUrl: imageUrl ?? this.imageUrl,
      conditions: conditions ?? this.conditions,
    );
  }

  factory GymPlanEntity.fromJson(Map<String, dynamic> json) {
    return GymPlanEntity(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      duration: json['duration'],
      imageUrl: json['image_url'],
      conditions:
          (json['conditions'] as List)
              .map((condition) => PlanConditionsEntity.fromJson(condition))
              .toList(),
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    price,
    duration,
    imageUrl,
    conditions,
  ];
}
