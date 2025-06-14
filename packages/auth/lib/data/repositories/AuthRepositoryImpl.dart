import 'package:auth/data/datasources/auth_api.dart';
import 'package:auth/domain/models/models.dart';
import 'package:auth/domain/repositories/AuthRepository.dart';
import 'package:dartz/dartz.dart';
import 'package:shared/shared.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource authDataSource;

  AuthRepositoryImpl({required this.authDataSource});

  @override
  Future<Either<Failure, UserModel>> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    final response = await authDataSource.signInWithEmailAndPassword(
      email,
      password,
    );
    return response.fold(
      (fail) {
        return left(fail);
      },
      (user) {
        return right(UserModel.fromJson(user));
      },
    );
  }

  @override
  Future<Either<Failure, bool>> searchEmail(String email) async {
    final response = await authDataSource.searchEmail(email);
    return response.fold(
      (fail) {
        return left(fail);
      },
      (response) {
        return right(response);
      },
    );
  }

  @override
  Future<Either<Failure, void>> resetPassword(String email) {
    // TODO: implement resetPassword
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> signOut() {
    // TODO: implement signOut
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> signUpWithEmailAndPassword(
    String email,
    String password,
  ) {
    // TODO: implement signUpWithEmailAndPassword
    throw UnimplementedError();
  }
}
