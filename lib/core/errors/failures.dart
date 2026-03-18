import 'package:equatable/equatable.dart';
import 'package:code_frame/core/errors/error_messages.dart';

abstract class Failure extends Equatable {
  final String message;
  final int? statusCode;
  final String? errorCode;

  const Failure({required this.message, this.statusCode, this.errorCode});

  @override
  List<Object?> get props => [message, statusCode, errorCode];
}

class ServerFailure extends Failure {
  const ServerFailure({
    super.message = ErrorMessages.serverError,
    super.statusCode,
    super.errorCode,
  });
}

class CacheFailure extends Failure {
  const CacheFailure({super.message = ErrorMessages.dataLoadFailed});
}

class NetworkFailure extends Failure {
  const NetworkFailure({super.message = ErrorMessages.noInternet});
}

class ValidationFailure extends Failure {
  final Map<String, dynamic>? errors;

  const ValidationFailure({
    super.message = ErrorMessages.invalidData,
    super.statusCode,
    super.errorCode,
    this.errors,
  });

  @override
  List<Object?> get props => [message, statusCode, errorCode, errors];
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({
    super.message = ErrorMessages.sessionExpired,
    super.statusCode,
    super.errorCode,
  });
}

class NotFoundFailure extends Failure {
  const NotFoundFailure({
    super.message = ErrorMessages.dataNotFound,
    super.statusCode,
    super.errorCode,
  });
}

class ForbiddenFailure extends Failure {
  const ForbiddenFailure({
    super.message = ErrorMessages.unauthorized,
    super.statusCode,
    super.errorCode,
  });
}

class BadRequestFailure extends Failure {
  const BadRequestFailure({
    super.message = ErrorMessages.badRequest,
    super.statusCode,
    super.errorCode,
  });
}

class UnknownFailure extends Failure {
  const UnknownFailure({
    super.message = ErrorMessages.unknownError,
    super.statusCode,
    super.errorCode,
  });
}
