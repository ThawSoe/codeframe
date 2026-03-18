class ApiError {
  final int? statusCode;
  final String message;
  final dynamic data;
  final String? errorCode;

  ApiError({
    this.statusCode,
    required this.message,
    this.data,
    this.errorCode,
  });

  factory ApiError.fromResponse(int? statusCode, dynamic responseData) {
    String message = 'An error occurred';
    String? errorCode;
    dynamic data;

    if (responseData is Map<String, dynamic>) {
      message = responseData['message'] ?? 
                responseData['error'] ?? 
                responseData['msg'] ?? 
                message;
      errorCode = responseData['error_code']?.toString() ?? 
                  responseData['code']?.toString();
      data = responseData['data'];
    } else if (responseData is String) {
      message = responseData;
    }

    return ApiError(
      statusCode: statusCode,
      message: message,
      data: data,
      errorCode: errorCode,
    );
  }

  bool get isBadRequest => statusCode == 400;
  bool get isUnauthorized => statusCode == 401;
  bool get isForbidden => statusCode == 403;
  bool get isNotFound => statusCode == 404;
  bool get isValidationError => statusCode == 422;
  bool get isServerError => statusCode != null && statusCode! >= 500;
  bool get isClientError => statusCode != null && statusCode! >= 400 && statusCode! < 500;

  @override
  String toString() {
    return 'ApiError(statusCode: $statusCode, message: $message, errorCode: $errorCode)';
  }
}
