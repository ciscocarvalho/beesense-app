import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/result.dart';
import '../models/auth_response_model.dart';

/// Interface do DataSource remoto de autenticação
abstract class IAuthRemoteDataSource {
  Future<Result<AuthResponseModel>> login({
    required String email,
    required String password,
  });

  Future<Result<AuthResponseModel>> register({
    required String email,
    required String password,
    required String name,
  });

  Future<Result<void>> logout();
}

/// Implementação do DataSource remoto de autenticação
class AuthRemoteDataSource implements IAuthRemoteDataSource {
  AuthRemoteDataSource(this._dio);

  final Dio _dio;

  @override
  Future<Result<AuthResponseModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200) {
        final authResponse = AuthResponseModel.fromJson(
          response.data as Map<String, dynamic>,
        );
        return Right(authResponse);
      } else {
        return Left(
          ServerFailure(
            message: 'Login failed',
            statusCode: response.statusCode,
          ),
        );
      }
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(
        UnknownFailure(message: 'Unexpected error: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<AuthResponseModel>> register({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/register',
        data: {'email': email, 'password': password, 'name': name},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final authResponse = AuthResponseModel.fromJson(
          response.data as Map<String, dynamic>,
        );
        return Right(authResponse);
      } else {
        return Left(
          ServerFailure(
            message: 'Registration failed',
            statusCode: response.statusCode,
          ),
        );
      }
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(
        UnknownFailure(message: 'Unexpected error: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      await _dio.post('/auth/logout');
      // TODO: Remover token do storage seguro
      return const Right(null);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(
        UnknownFailure(message: 'Unexpected error: ${e.toString()}'),
      );
    }
  }

  Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkFailure(message: 'Connection timeout');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        if (statusCode == 401) {
          return UnauthorizedFailure(message: 'Unauthorized');
        } else if (statusCode == 404) {
          return NotFoundFailure(message: 'Not found');
        } else {
          return ServerFailure(
            message: error.response?.data['message'] ?? 'Server error',
            statusCode: statusCode,
          );
        }
      case DioExceptionType.cancel:
        return NetworkFailure(message: 'Request cancelled');
      case DioExceptionType.unknown:
        return NetworkFailure(message: 'No internet connection');
      default:
        return UnknownFailure(message: error.message ?? 'Unknown error');
    }
  }
}
