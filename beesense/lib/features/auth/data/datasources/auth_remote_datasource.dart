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
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        final authResponse = AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
        return Right(authResponse);
      } else {
        return Left(
          Failure.server(
            message: 'Login failed',
            statusCode: response.statusCode,
          ),
        );
      }
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(
        Failure.unknown(message: 'Unexpected error: ${e.toString()}'),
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
        data: {
          'email': email,
          'password': password,
          'name': name,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final authResponse = AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
        return Right(authResponse);
      } else {
        return Left(
          Failure.server(
            message: 'Registration failed',
            statusCode: response.statusCode,
          ),
        );
      }
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(
        Failure.unknown(message: 'Unexpected error: ${e.toString()}'),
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
        Failure.unknown(message: 'Unexpected error: ${e.toString()}'),
      );
    }
  }

  Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Failure.network(message: 'Connection timeout');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        if (statusCode == 401) {
          return Failure.unauthorized(message: 'Unauthorized');
        } else if (statusCode == 404) {
          return Failure.notFound(message: 'Not found');
        } else {
          return Failure.server(
            message: error.response?.data['message'] ?? 'Server error',
            statusCode: statusCode,
          );
        }
      case DioExceptionType.cancel:
        return Failure.network(message: 'Request cancelled');
      case DioExceptionType.unknown:
        return Failure.network(message: 'No internet connection');
      default:
        return Failure.unknown(message: error.message ?? 'Unknown error');
    }
  }
}
