import 'package:equatable/equatable.dart';

class PlanConditionsEntity extends Equatable {
  final String id;
  final int? discountPercentage;
  final DateTime? startsAt;
  final DateTime? endsAt;
  final List<String>? usersAllowed;

  const PlanConditionsEntity({
    required this.id,
    required this.discountPercentage,
    required this.startsAt,
    required this.endsAt,
    required this.usersAllowed,
  });

  PlanConditionsEntity copyWith({
    String? id,
    int? discountPercentage,
    DateTime? startsAt,
    DateTime? endsAt,
    List<String>? usersAllowed,
  }) {
    return PlanConditionsEntity(
      id: id ?? this.id,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
      usersAllowed: usersAllowed ?? this.usersAllowed,
    );
  }

  factory PlanConditionsEntity.fromJson(Map<String, dynamic> json) {
    return PlanConditionsEntity(
      id: json['id'],
      discountPercentage: json['discount_percentage'],
      startsAt:
          json['starts_at'] != null ? DateTime.parse(json['starts_at']) : null,
      endsAt: json['ends_at'] != null ? DateTime.parse(json['ends_at']) : null,
      usersAllowed:
          (json['users_allowed'] as List?)?.map((e) => e.toString()).toList(),
    );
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
