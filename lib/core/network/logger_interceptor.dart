import 'package:dio/dio.dart';
import 'package:code_frame/core/services/log_service.dart';
import 'package:code_frame/core/utils/print_utils.dart';

/// Dio interceptor for detailed API logging
/// Logs all requests, responses, and errors with formatted output
class LoggerInterceptor extends Interceptor {
  final log = LogService.instance;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    log.info('➡️ [REQUEST] => ${options.method} ${options.path}');
    log.debug('Headers: ${options.headers}');

    if (options.queryParameters.isNotEmpty) {
      log.debug('Query Parameters: ${options.queryParameters}');
    }

    if (options.data != null) {
      PrintUtils.printWrapped('Body: ${options.data}');
    }

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    log.info(
      '✅ [RESPONSE] => ${response.statusCode} ${response.requestOptions.path}',
    );

    if (response.data != null) {
      PrintUtils.printWrapped('Data: ${response.data}');
    }

    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    log.error('❌ [ERROR] => ${err.requestOptions.path}');
    log.warning('Message: ${err.message}');

    if (err.response?.data != null) {
      log.warning('Error Body: ${err.response?.data}');
    }

    if (err.response?.statusCode != null) {
      log.warning('Status Code: ${err.response?.statusCode}');
    }

    super.onError(err, handler);
  }
}
