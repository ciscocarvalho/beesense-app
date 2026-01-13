import 'user_model.dart';

class AuthResponseModel {
  final UserModel user;
  final String token;

  const AuthResponseModel({
    required this.user,
    required this.token,
  });
  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    final normalizedJson = _normalizeJson(json);
    return AuthResponseModel(
      user: UserModel.fromJson(normalizedJson['user'] as Map<String, dynamic>),
      token: normalizedJson['token'] as String,
    );
  }
}

Map<String, dynamic> _normalizeJson(Map<String, dynamic> json) {
  final normalized = Map<String, dynamic>.from(json);
  if (normalized.containsKey('token')) {
    normalized['token'] = json['token'];
  } else if (normalized.containsKey('accessToken')) {
    normalized['token'] = json['accessToken'];
  }
  return normalized;
}
