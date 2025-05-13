import 'package:auth/domain/models/models.dart';
import 'package:auth/domain/repositories/AuthRepository.dart';
import 'package:dartz/dartz.dart';

class AuthUseCases {
  final AuthRepository repository;

  AuthUseCases(this.repository);

  Future<Either<Fail, UserModel>> signInWithEmailAndPassword(
    String email,
    String password,
  ) => repository.signInWithEmailAndPassword(email, password);

  Future<Either<Fail, bool>> searchEmail(String email) =>
      repository.searchEmail(email);

  Future<void> signUpWithEmailAndPassword(String email, String password) =>
      repository.signUpWithEmailAndPassword(email, password);

  Future<void> signOut() => repository.signOut();

  Future<void> resetPassword(String email) => repository.resetPassword(email);
}
