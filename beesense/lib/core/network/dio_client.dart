import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../constants/app_constants.dart';
import 'interceptors/auth_interceptor.dart';

/// Cliente HTTP configurado com Dio
class DioClient {
  DioClient({
    required this.logger,
    AuthInterceptor? authInterceptor,
    String? baseUrl,
  })  : _dio = Dio(
          BaseOptions(
            baseUrl: baseUrl ?? AppConstants.baseUrl,
            connectTimeout: AppConstants.connectTimeout,
            receiveTimeout: AppConstants.receiveTimeout,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        ),
        _authInterceptor = authInterceptor {
    _setupInterceptors();
  }

  final Dio _dio;
  final Logger logger;
  final AuthInterceptor? _authInterceptor;

  Dio get dio => _dio;

  void _setupInterceptors() {
    // Interceptor de autenticação (deve ser o primeiro)
    if (_authInterceptor != null) {
      _dio.interceptors.add(_authInterceptor ?? InterceptorsWrapper());
    }

    // Interceptor de logs (deve ser o último para capturar tudo)
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          logger.d('REQUEST[${options.method}] => PATH: ${options.path}');
          logger.d('Headers: ${options.headers}');
          logger.d('Data: ${options.data}');
          logger.d('QueryParameters: ${options.queryParameters}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          logger.d(
            'RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
          );
          logger.d('Data: ${response.data}');
          return handler.next(response);
        },
        onError: (error, handler) {
          logger.e(
            'ERROR[${error.response?.statusCode}] => PATH: ${error.requestOptions.path}',
          );
          logger.e('Message: ${error.message}');
          logger.e('Error: ${error.error}');
          return handler.next(error);
        },
      ),
    );
  }

  /// Atualiza o token no interceptor de autenticação
  void updateAuthToken(String? token) {
    _authInterceptor?.updateToken(token);
  }

  /// Limpa o token do interceptor de autenticação
  void clearAuthToken() {
    _authInterceptor?.clearToken();
  }
}
