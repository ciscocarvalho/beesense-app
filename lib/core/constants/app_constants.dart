/// Constantes globais da aplicação
class AppConstants {
  AppConstants._();

  // API
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'https://api.example.com',
  );

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user';

  // Routes
  static const String splashRoute = '/';
  static const String loginRoute = '/login';
  static const String baitsRoute = '/baits';
  static const String baitDetailRoute = '/bait';
  static const String profileRoute = '/profile';
}
