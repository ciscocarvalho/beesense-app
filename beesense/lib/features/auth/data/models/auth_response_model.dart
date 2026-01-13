import 'package:freezed_annotation/freezed_annotation.dart';
import 'user_model.dart';

part 'auth_response_model.freezed.dart';
part 'auth_response_model.g.dart';

/// Modelo de resposta de autenticação
@freezed
class AuthResponseModel with _$AuthResponseModel {
  const factory AuthResponseModel({
    required UserModel user,
    required String token,
  }) = _AuthResponseModel;

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseModelFromJson(_normalizeJson(json));
}

/// Normaliza o JSON para suportar tanto 'token' quanto 'accessToken'
Map<String, dynamic> _normalizeJson(Map<String, dynamic> json) {
  final normalized = Map<String, dynamic>.from(json);
  if (normalized.containsKey('token')) {
    normalized['token'] = json['token'];
  } else if (normalized.containsKey('accessToken')) {
    normalized['token'] = json['accessToken'];
  }
  return normalized;
}
