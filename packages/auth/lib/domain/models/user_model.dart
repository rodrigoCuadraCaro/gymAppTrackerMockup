import 'package:auth/data/entities/user_entity.dart';
import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String address;
  final String profilePictureUrl;
  final String role;
  final String? token;
  final String? refreshToken;
  final DateTime? tokenExpiration;
  final DateTime? refreshTokenExpiration;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.profilePictureUrl,
    required this.role,
    this.token,
    this.refreshToken,
    this.tokenExpiration,
    this.refreshTokenExpiration,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? address,
    String? profilePictureUrl,
    String? role,
    String? token,
    String? refreshToken,
    DateTime? tokenExpiration,
    DateTime? refreshTokenExpiration,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      profilePictureUrl: profilePictureUrl ?? this.profilePictureUrl,
      role: role ?? this.role,
      token: token ?? this.token,
      refreshToken: refreshToken ?? this.refreshToken,
      tokenExpiration: tokenExpiration ?? this.tokenExpiration,
      refreshTokenExpiration:
          refreshTokenExpiration ?? this.refreshTokenExpiration,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      address: json['address'],
      profilePictureUrl: json['profile_picture_url'],
      role: json['role'],
      token: json['token'],
      refreshToken: json['refresh_token'],
      tokenExpiration: DateTime.parse(json['token_expiration']),
      refreshTokenExpiration: DateTime.parse(json['refresh_token_expiration']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'profile_picture_url': profilePictureUrl,
      'role': role,
      'token': token,
      'refresh_token': refreshToken,
      'token_expiration': tokenExpiration?.toIso8601String(),
      'refresh_token_expiration': refreshTokenExpiration?.toIso8601String(),
    };
  }

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      phone: entity.phone,
      address: entity.address,
      profilePictureUrl: entity.profilePictureUrl,
      role: entity.role,
      token: entity.token,
      refreshToken: entity.refreshToken,
      tokenExpiration: entity.tokenExpiration,
      refreshTokenExpiration: entity.refreshTokenExpiration,
    );
  }

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      name: name,
      email: email,
      phone: phone,
      address: address,
      profilePictureUrl: profilePictureUrl,
      role: role,
      token: token,
      refreshToken: refreshToken,
      tokenExpiration: tokenExpiration,
      refreshTokenExpiration: refreshTokenExpiration,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    phone,
    address,
    profilePictureUrl,
    role,
    token,
    refreshToken,
    tokenExpiration,
    refreshTokenExpiration,
  ];
}
