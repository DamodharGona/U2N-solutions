import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../constants/app_constants.dart';

class DioClient {
  DioClient._internal() {
    _logger = Logger();
    _dio = Dio();
    _setupInterceptors();
  }
  static DioClient? _instance;
  late Dio _dio;
  late Logger _logger;

  static DioClient get instance {
    _instance ??= DioClient._internal();
    return _instance!;
  }

  Dio get dio => _dio;

  void _setupInterceptors() {
    _dio.options.baseUrl = AppConstants.baseUrl;
    _dio.options.connectTimeout = const Duration(
      milliseconds: AppConstants.apiTimeout,
    );
    _dio.options.receiveTimeout = const Duration(
      milliseconds: AppConstants.apiTimeout,
    );
    _dio.options.sendTimeout = const Duration(
      milliseconds: AppConstants.apiTimeout,
    );

    // Request Interceptor
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (final options, final handler) {
          _logger.i('🚀 REQUEST[${options.method}] => PATH: ${options.path}');
          _logger.i('Headers: ${options.headers}');
          if (options.data != null) {
            _logger.i('Data: ${options.data}');
          }
          if (options.queryParameters.isNotEmpty) {
            _logger.i('Query Parameters: ${options.queryParameters}');
          }
          handler.next(options);
        },
        onResponse: (final response, final handler) {
          _logger.i(
            '✅ RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
          );
          _logger.i('Data: ${response.data}');
          handler.next(response);
        },
        onError: (final error, final handler) {
          _logger.e(
            '❌ ERROR[${error.response?.statusCode}] => PATH: ${error.requestOptions.path}',
          );
          _logger.e('Message: ${error.message}');
          if (error.response?.data != null) {
            _logger.e('Error Data: ${error.response?.data}');
          }
          handler.next(error);
        },
      ),
    );

    // Log Interceptor for detailed logging
    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        logPrint: (final obj) => _logger.d(obj),
      ),
    );
  }
}
