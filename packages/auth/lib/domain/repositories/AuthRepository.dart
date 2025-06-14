import 'package:auth/domain/models/models.dart';
import 'package:dartz/dartz.dart';
import 'package:shared/shared.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserModel>> signInWithEmailAndPassword(
    String email,
    String password,
  );
  Future<Either<Failure, void>> signUpWithEmailAndPassword(
    String email,
    String password,
  );
  Future<Either<Failure, void>> signOut();
  Future<Either<Failure, void>> resetPassword(String email);
  Future<Either<Failure, bool>> searchEmail(String email);
}
