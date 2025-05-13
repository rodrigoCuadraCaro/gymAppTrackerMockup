import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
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

  const UserEntity({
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

  UserEntity copyWith({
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
    return UserEntity(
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
