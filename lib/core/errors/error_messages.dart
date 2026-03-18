/// Centralized user-friendly error messages for production app
/// This class provides user-friendly error messages instead of technical codes
class ErrorMessages {
  // Network & Connection Errors
  static const String noInternet =
      'No internet connection. Please check your network and try again.';
  static const String connectionTimeout =
      'Connection timeout. Please check your internet connection.';
  static const String requestTimeout =
      'Request is taking too long. Please try again.';
  static const String serverNotReachable =
      'Unable to reach server. Please try again later.';

  // Authentication Errors
  static const String sessionExpired =
      'Your session has expired. Please login again.';
  static const String unauthorized =
      'You are not authorized to perform this action.';
  static const String invalidCredentials = 'Invalid username or password.';
  static const String accountLocked =
      'Your account has been locked. Please contact support.';
  static const String sslCertificateError =
      'SSL certificate error. Please check your network or contact support.';

  // Server Errors
  static const String serverError =
      'Something went wrong on our end. Please try again later.';
  static const String serviceUnavailable =
      'Service is temporarily unavailable. Please try again later.';
  static const String maintenanceMode =
      'We are currently under maintenance. Please check back soon.';

  // Data Errors
  static const String dataNotFound =
      'The requested information could not be found.';
  static const String invalidData = 'Invalid data received. Please try again.';
  static const String dataLoadFailed = 'Failed to load data. Please try again.';

  // Request Errors
  static const String badRequest =
      'Invalid request. Please check your input and try again.';
  static const String requestCancelled = 'Request was cancelled.';
  static const String tooManyRequests =
      'Too many requests. Please wait a moment and try again.';

  // Generic Errors
  static const String unknownError =
      'An unexpected error occurred. Please try again.';
  static const String operationFailed = 'Operation failed. Please try again.';

  // Feature-specific Errors
  static const String loginFailed =
      'Login failed. Please check your credentials and try again.';
  static const String logoutFailed = 'Logout failed. Please try again.';
  static const String registrationFailed =
      'Registration failed. Please try again.';
  static const String orderSubmitFailed =
      'Failed to submit order. Please try again.';
  static const String cartLoadFailed = 'Failed to load cart. Please try again.';
  static const String profileLoadFailed =
      'Failed to load profile. Please try again.';
  static const String passwordChangeFailed =
      'Failed to change password. Please try again.';
  static const String accountDeleteFailed =
      'Failed to delete account. Please try again.';

  /// Get user-friendly message based on HTTP status code
  static String getMessageForStatusCode(int? statusCode) {
    if (statusCode == null) return unknownError;

    switch (statusCode) {
      case 400:
        return badRequest;
      case 401:
        return sessionExpired;
      case 403:
        return unauthorized;
      case 404:
        return dataNotFound;
      case 408:
        return requestTimeout;
      case 429:
        return tooManyRequests;
      case 500:
        return serverError;
      case 502:
      case 503:
        return serviceUnavailable;
      case 504:
        return connectionTimeout;
      default:
        if (statusCode >= 500) {
          return serverError;
        } else if (statusCode >= 400) {
          return badRequest;
        }
        return unknownError;
    }
  }

  /// Get user-friendly message for specific error scenarios
  static String getMessageForScenario(String scenario, {String? details}) {
    switch (scenario) {
      case 'network':
        return noInternet;
      case 'timeout':
        return connectionTimeout;
      case 'server':
        return serverError;
      case 'auth':
        return sessionExpired;
      case 'data':
        return dataLoadFailed;
      default:
        return details ?? unknownError;
    }
  }
}
