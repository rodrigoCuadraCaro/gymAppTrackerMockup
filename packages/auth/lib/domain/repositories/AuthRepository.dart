import 'package:auth/domain/models/models.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<Fail, UserModel>> signInWithEmailAndPassword(
    String email,
    String password,
  );
  Future<Either<Fail, void>> signUpWithEmailAndPassword(
    String email,
    String password,
  );
  Future<Either<Fail, void>> signOut();
  Future<Either<Fail, void>> resetPassword(String email);
  Future<Either<Fail, bool>> searchEmail(String email);
}
