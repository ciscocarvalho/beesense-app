import 'dart:convert';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/result.dart';
import '../models/user_model.dart';

/// Interface do DataSource local de autenticação
abstract class IAuthLocalDataSource {
  Future<Result<void>> saveUser(UserModel user);
  Future<Result<UserModel?>> getUser();
  Future<Result<void>> deleteUser();
  Future<Result<void>> saveToken(String token);
  Future<Result<String?>> getToken();
  Future<Result<void>> deleteToken();
}

/// Implementação do DataSource local de autenticação
class AuthLocalDataSource implements IAuthLocalDataSource {
  AuthLocalDataSource(
    this._secureStorage,
    this._sharedPreferences,
  );

  final FlutterSecureStorage _secureStorage;
  final SharedPreferences _sharedPreferences;

  @override
  Future<Result<void>> saveUser(UserModel user) async {
    try {
      final userJson = jsonEncode(user.toJson());
      await _sharedPreferences.setString(
        AppConstants.userKey,
        userJson,
      );
      return const Right(null);
    } catch (e) {
      return Left(
        Failure.cache(message: 'Failed to save user: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<UserModel?>> getUser() async {
    try {
      final userJson = _sharedPreferences.getString(AppConstants.userKey);
      if (userJson == null) {
        return const Right(null);
      }
      final userMap = jsonDecode(userJson) as Map<String, dynamic>;
      final user = UserModel.fromJson(userMap);
      return Right(user);
    } catch (e) {
      return Left(
        Failure.cache(message: 'Failed to get user: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<void>> deleteUser() async {
    try {
      await _sharedPreferences.remove(AppConstants.userKey);
      return const Right(null);
    } catch (e) {
      return Left(
        Failure.cache(message: 'Failed to delete user: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<void>> saveToken(String token) async {
    try {
      await _secureStorage.write(
        key: AppConstants.accessTokenKey,
        value: token,
      );
      return const Right(null);
    } catch (e) {
      return Left(
        Failure.cache(message: 'Failed to save token: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<String?>> getToken() async {
    try {
      final token = await _secureStorage.read(key: AppConstants.accessTokenKey);
      return Right(token);
    } catch (e) {
      return Left(
        Failure.cache(message: 'Failed to get token: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<void>> deleteToken() async {
    try {
      await _secureStorage.delete(key: AppConstants.accessTokenKey);
      return const Right(null);
    } catch (e) {
      return Left(
        Failure.cache(message: 'Failed to delete token: ${e.toString()}'),
      );
    }
  }
}
