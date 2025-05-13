import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class AuthDataSource {
  final Dio _dio;

  AuthDataSource(this._dio);

  Future<Either<Fail, Map<String, dynamic>>> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      // final response = await _dio.post(
      //   '/login',
      //   data: {'email': email, 'password': password},
      // );
      // Simulating a network call
      var response = await simulatedApiCall();
      // Simulated response
      response.fold((fail) => left(fail), (data) {
        if (data['auth-token'] == null) {
          return left(Fail('Failed to login'));
        }
        return right(data);
      });
      return left(Fail('Failed to login'));
      // if (response.statusCode == 200) {
      //   return right(response.data);
      // } else {
      //   return left(Fail('Failed to login'));
      // }
    } on DioException catch (e) {
      return left(Fail(e.stackTrace));
    }
  }

  Future<Either<Fail, bool>> searchEmail(String email) async {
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
      return left(Fail(e.stackTrace));
    }
  }

  Future<Either<Fail, Map<String, dynamic>>> simulatedApiCall() async {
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
