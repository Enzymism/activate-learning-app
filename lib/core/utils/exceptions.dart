class AppException implements Exception {
  final String message;
  final int? statusCode;
  final String? stackTrace;

  AppException({
    required this.message,
    this.statusCode,
    this.stackTrace,
  });

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  NetworkException({
    String message = 'Network error occurred',
    int? statusCode,
    String? stackTrace,
  }) : super(message: message, statusCode: statusCode, stackTrace: stackTrace);
}

class ServerException extends AppException {
  ServerException({
    String message = 'Server error occurred',
    int? statusCode,
    String? stackTrace,
  }) : super(message: message, statusCode: statusCode, stackTrace: stackTrace);
}

class AuthenticationException extends AppException {
  AuthenticationException({
    String message = 'Authentication failed',
    int? statusCode,
    String? stackTrace,
  }) : super(message: message, statusCode: statusCode, stackTrace: stackTrace);
}

class ValidationException extends AppException {
  ValidationException({
    String message = 'Validation failed',
    int? statusCode,
    String? stackTrace,
  }) : super(message: message, statusCode: statusCode, stackTrace: stackTrace);
}

class NotFoundException extends AppException {
  NotFoundException({
    String message = 'Resource not found',
    int? statusCode,
    String? stackTrace,
  }) : super(message: message, statusCode: statusCode, stackTrace: stackTrace);
}

class CacheException extends AppException {
  CacheException({
    String message = 'Cache error occurred',
    int? statusCode,
    String? stackTrace,
  }) : super(message: message, statusCode: statusCode, stackTrace: stackTrace);
}
