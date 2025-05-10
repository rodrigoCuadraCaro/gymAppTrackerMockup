abstract class AppException implements Exception {
  final String? message;
  final int? statusCode;
  final StackTrace? stackTrace;

  const AppException({this.statusCode, this.message, this.stackTrace});
}

class NetworkException extends AppException {
  const NetworkException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Network error',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class ServerException extends AppException {
  const ServerException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Server error',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class CacheException extends AppException {
  const CacheException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Cache error',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class UnauthorizedException extends AppException {
  const UnauthorizedException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Unauthorized error',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class NotFoundException extends AppException {
  const NotFoundException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Not Found error',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class BadRequestException extends AppException {
  const BadRequestException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Bad Request error',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class ConflictException extends AppException {
  const ConflictException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Conflict error',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class ForbiddenException extends AppException {
  const ForbiddenException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Forbidden error',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class TimeoutException extends AppException {
  const TimeoutException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Timeout error',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class UnknownException extends AppException {
  const UnknownException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Unknown error',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class NoInternetConnectionException extends AppException {
  const NoInternetConnectionException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'No Internet Connection',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class InvalidInputException extends AppException {
  const InvalidInputException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Invalid Input',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class UnauthenticatedException extends AppException {
  const UnauthenticatedException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Unauthenticated',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class RateLimitExceededException extends AppException {
  const RateLimitExceededException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Rate Limit Exceeded',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class ServiceUnavailableException extends AppException {
  const ServiceUnavailableException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Service Unavailable',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class InternalServerErrorException extends AppException {
  const InternalServerErrorException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Internal Server Error',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class PaymentRequiredException extends AppException {
  const PaymentRequiredException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Payment Required',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class NotImplementedException extends AppException {
  const NotImplementedException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Not Implemented',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}

class TooManyRequestsException extends AppException {
  const TooManyRequestsException({
    String? message,
    int? statusCode,
    StackTrace? stackTrace,
  }) : super(
         message: message ?? 'Too Many Requests',
         statusCode: statusCode,
         stackTrace: stackTrace,
       );
}
