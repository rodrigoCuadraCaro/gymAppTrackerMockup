import 'package:equatable/equatable.dart';

import '../../data/entities/entities.dart';

class PlanConditionsModel extends Equatable {
  final String id;
  final int? discountPercentage;
  final DateTime? startsAt;
  final DateTime? endsAt;
  final List<String>? usersAllowed;

  const PlanConditionsModel({
    required this.id,
    required this.discountPercentage,
    required this.startsAt,
    required this.endsAt,
    required this.usersAllowed,
  });

  factory PlanConditionsModel.fromJson(Map<String, dynamic> json) {
    return PlanConditionsModel(
      id: json['id'],
      discountPercentage: json['discount_percentage'],
      startsAt:
          json['starts_at'] != null ? DateTime.parse(json['starts_at']) : null,
      endsAt: json['ends_at'] != null ? DateTime.parse(json['ends_at']) : null,
      usersAllowed:
          (json['users_allowed'] as List?)?.map((e) => e.toString()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'discount_percentage': discountPercentage,
      'starts_at': startsAt?.toIso8601String(),
      'ends_at': endsAt?.toIso8601String(),
      'users_allowed': usersAllowed,
    };
  }

  factory PlanConditionsModel.fromEntity(PlanConditionsEntity entity) {
    return PlanConditionsModel(
      id: entity.id,
      discountPercentage: entity.discountPercentage,
      startsAt: entity.startsAt,
      endsAt: entity.endsAt,
      usersAllowed: entity.usersAllowed,
    );
  }

  Map<String, dynamic> toEntity() {
    return {
      'id': id,
      'discount_percentage': discountPercentage,
      'starts_at': startsAt?.toIso8601String(),
      'ends_at': endsAt?.toIso8601String(),
      'users_allowed': usersAllowed,
    };
  }

  @override
  List<Object?> get props => [
    id,
    discountPercentage,
    startsAt,
    endsAt,
    usersAllowed,
  ];
}
