import 'package:dio/dio.dart';
import 'package:code_frame/core/config/env_config.dart';
import 'package:code_frame/core/constants/storage_keys.dart';
import 'package:code_frame/core/errors/api_error.dart';
import 'package:code_frame/core/errors/error_messages.dart';
import 'package:code_frame/core/errors/exceptions.dart';
import 'package:code_frame/core/network/logger_interceptor.dart';
import 'package:code_frame/core/services/local_service.dart';
import 'package:code_frame/core/services/log_service.dart';

class ApiClient {
  late final Dio _dio;
  final LocalService _localService = LocalService.instance;
  final LogService _logService = LogService.instance;

  // Singleton pattern
  static final ApiClient _instance = ApiClient._internal();
  static ApiClient get instance => _instance;

  ApiClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: FlavorConfig.baseUrl,
        connectTimeout: FlavorConfig.connectTimeout,
        receiveTimeout: FlavorConfig.receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add logger interceptor for detailed logging
    if (FlavorConfig.enableLogging) {
      _dio.interceptors.add(LoggerInterceptor());
    }

    // Add auth and error interceptor
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: _onRequest,
        onResponse: _onResponse,
        onError: _onError,
      ),
    );
  }

  /// Update authorization token
  void updateToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
    _logService.info(' Token updated');
  }

  void _onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add auth token if available
    final token = _localService.getString(StorageKeys.accessToken);
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  void _onResponse(Response response, ResponseInterceptorHandler handler) {
    handler.next(response);
  }

  Future<void> _onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    _logService.error(
      'ERROR[${error.response?.statusCode}] => PATH: ${error.requestOptions.path}',
    );
    _logService.error('Message: ${error.message}');
    _logService.error('Data: ${error.response?.data}');

    handler.next(error);
  }

  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException error) {
    _logService.error('DioException occurred', error);

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException(ErrorMessages.connectionTimeout);
      case DioExceptionType.badResponse:
        return _handleStatusCode(error);
      case DioExceptionType.cancel:
        return ServerException(message: ErrorMessages.requestCancelled);
      case DioExceptionType.connectionError:
        return NetworkException(ErrorMessages.noInternet);
      default:
        return ServerException(message: ErrorMessages.unknownError);
    }
  }

  Exception _handleStatusCode(DioException error) {
    final statusCode = error.response?.statusCode;
    final responseData = error.response?.data;
    final apiError = ApiError.fromResponse(statusCode, responseData);

    // Log the actual API error for debugging
    _logService.error(
      'API Error - Status: $statusCode, Message: ${apiError.message}',
      error,
    );

    // Get user-friendly message based on status code
    final userMessage = ErrorMessages.getMessageForStatusCode(statusCode);

    switch (statusCode) {
      case 400:
        return BadRequestException(message: userMessage, apiError: apiError);
      case 401:
        return UnauthorizedException(message: userMessage, apiError: apiError);
      case 403:
        return ForbiddenException(message: userMessage, apiError: apiError);
      case 404:
        return NotFoundException(message: userMessage, apiError: apiError);
      case 422:
        Map<String, dynamic>? validationErrors;
        if (responseData is Map<String, dynamic>) {
          validationErrors = responseData['errors'] as Map<String, dynamic>?;
        }
        // For validation errors, show the actual validation message if available
        final validationMessage =
            validationErrors != null && validationErrors.isNotEmpty
            ? _formatValidationErrors(validationErrors)
            : userMessage;
        return ValidationException(
          message: validationMessage,
          errors: validationErrors,
          apiError: apiError,
        );
      case 500:
      case 502:
      case 503:
      case 504:
        return ServerException(
          message: userMessage,
          statusCode: statusCode,
          apiError: apiError,
        );
      default:
        if (statusCode != null && statusCode >= 500) {
          return ServerException(
            message: ErrorMessages.serverError,
            statusCode: statusCode,
            apiError: apiError,
          );
        }
        return ServerException(
          message: userMessage,
          statusCode: statusCode,
          apiError: apiError,
        );
    }
  }

  /// Format validation errors into a user-friendly message
  String _formatValidationErrors(Map<String, dynamic> errors) {
    final messages = <String>[];
    errors.forEach((field, value) {
      if (value is List) {
        messages.addAll(value.map((e) => e.toString()));
      } else {
        messages.add(value.toString());
      }
    });
    return messages.isNotEmpty ? messages.first : ErrorMessages.invalidData;
  }
}
