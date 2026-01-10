import 'package:dio/dio.dart';
import '../../../features/auth/data/datasources/auth_local_datasource.dart';

/// Interceptor que adiciona automaticamente o token de autenticação nas requisições
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._localDataSource);

  final IAuthLocalDataSource _localDataSource;
  String? _cachedToken;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Não adiciona token em rotas públicas
    if (_isPublicRoute(options.path)) {
      return handler.next(options);
    }

    // Busca token do cache ou do storage
    final token = _cachedToken ?? await _getTokenFromStorage();

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
      _cachedToken = token; // Cache do token
    }

    return handler.next(options);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Se recebeu 401, tenta limpar o token e redirecionar para login
    if (err.response?.statusCode == 401) {
      _cachedToken = null;
      await _localDataSource.deleteToken();
    }

    return handler.next(err);
  }

  /// Verifica se a rota é pública (não precisa de autenticação)
  bool _isPublicRoute(String path) {
    const publicRoutes = [
      '/auth/login',
      '/auth/register',
      '/auth/forgot-password',
    ];
    return publicRoutes.any((route) => path.contains(route));
  }

  /// Busca token do storage local
  Future<String?> _getTokenFromStorage() async {
    final result = await _localDataSource.getToken();
    return result.fold(
      (failure) => null,
      (token) => token,
    );
  }

  /// Atualiza o token em cache (usado após login)
  void updateToken(String? token) {
    _cachedToken = token;
  }

  /// Limpa o token do cache (usado após logout)
  void clearToken() {
    _cachedToken = null;
  }
}
