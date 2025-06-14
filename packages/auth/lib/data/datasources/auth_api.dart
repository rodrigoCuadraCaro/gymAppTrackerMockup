import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:shared/shared.dart';

class AuthDataSource {
  final Dio _dio;

  AuthDataSource(this._dio);

  Future<Either<Failure, Map<String, dynamic>>> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final response = await simulatedApiCall();
      return response.fold(
        (failure) => left(failure),
        (data) =>
            data['token'] != null
                ? right(data)
                : left(Failure('Failed to login')),
      );
    } on DioException catch (e) {
      return left(Failure('Network error', e.stackTrace));
    }
  }

  Future<Either<Failure, bool>> searchEmail(String email) async {
    try {
      // final response = await _dio.get('/search-email', queryParameters: {'email': email});
      // Simulating a network call
      var response = await simulatedApiCall();
      if (response != null) {
        // Simulated response
        return right(true);
      }
      return right(false);
    } on DioException catch (e) {
      return left(Failure('Error Desconocido', e.stackTrace));
    }
  }

  Future<Either<Failure, Map<String, dynamic>>> simulatedApiCall() async {
    await Future.delayed(Duration(seconds: 5));
    Map<String, dynamic> jsonResponse = {
      "id": "1",
      "name": "John Doe",
      "email": "johndoe@mail.com",
      "phone": "1234567890",
      "address": "123 Main St",
      "profile_picture_url": "https://example.com/profile.jpg",
      "role": "user",
      "token": "auth-token",
      "refresh_token": "refresh-token",
      "token_expiration": "2023-10-01T00:00:00Z",
      "refresh_token_expiration": "2023-10-01T00:00:00Z",
    };
    return right(jsonResponse);
  }
}
