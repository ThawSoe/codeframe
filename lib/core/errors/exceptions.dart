import 'package:code_frame/core/errors/api_error.dart';

class ServerException implements Exception {
  final String message;
  final int? statusCode;
  final ApiError? apiError;

  ServerException({
    this.message = 'Server error occurred',
    this.statusCode,
    this.apiError,
  });

  @override
  String toString() => 'ServerException: $message (Status: $statusCode)';
}

class CacheException implements Exception {
  final String message;

  CacheException([this.message = 'Cache error occurred']);

  @override
  String toString() => 'CacheException: $message';
}

class NetworkException implements Exception {
  final String message;

  NetworkException([this.message = 'Network error occurred']);

  @override
  String toString() => 'NetworkException: $message';
}

class ValidationException implements Exception {
  final String message;
  final Map<String, dynamic>? errors;
  final ApiError? apiError;

  ValidationException({
    this.message = 'Validation error occurred',
    this.errors,
    this.apiError,
  });

  @override
  String toString() => 'ValidationException: $message';
}

class UnauthorizedException implements Exception {
  final String message;
  final ApiError? apiError;

  UnauthorizedException({this.message = 'Unauthorized', this.apiError});

  @override
  String toString() => 'UnauthorizedException: $message';
}

class NotFoundException implements Exception {
  final String message;
  final ApiError? apiError;

  NotFoundException({this.message = 'Resource not found', this.apiError});

  @override
  String toString() => 'NotFoundException: $message';
}

class ForbiddenException implements Exception {
  final String message;
  final ApiError? apiError;

  ForbiddenException({this.message = 'Access forbidden', this.apiError});

  @override
  String toString() => 'ForbiddenException: $message';
}

class BadRequestException implements Exception {
  final String message;
  final ApiError? apiError;

  BadRequestException({this.message = 'Bad request', this.apiError});

  @override
  String toString() => 'BadRequestException: $message';
}
