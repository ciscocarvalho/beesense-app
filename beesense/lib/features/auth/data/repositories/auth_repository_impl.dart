import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_model.dart';

/// Implementação do repositório de autenticação
class AuthRepositoryImpl implements IAuthRepository {
  AuthRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
    this._networkInfo,
  );

  final IAuthRemoteDataSource _remoteDataSource;
  final IAuthLocalDataSource _localDataSource;
  final INetworkInfo _networkInfo;

  @override
  Future<Result<UserEntity>> login({
    required String email,
    required String password,
  }) async {
    if (!await _networkInfo.isConnected) {
      return const Left(Failure.network(message: 'No internet connection'));
    }

    final result = await _remoteDataSource.login(
      email: email,
      password: password,
    );

    return result.fold((failure) => Left(failure), (authResponse) async {
      // Salvar token e usuário localmente
      final tokenResult = await _localDataSource.saveToken(authResponse.token);
      if (tokenResult.isFailure) {
        return Left(
          tokenResult.fold(
            (l) => l,
            (r) => const Failure.unknown(message: 'Failed to save token'),
          ),
        );
      }

      final userResult = await _localDataSource.saveUser(authResponse.user);
      if (userResult.isFailure) {
        return Left(
          userResult.fold(
            (l) => l,
            (r) => const Failure.unknown(message: 'Failed to save user'),
          ),
        );
      }

      return Right(authResponse.user.toEntity());
    });
  }

  @override
  Future<Result<void>> logout() async {
    final result = await _remoteDataSource.logout();

    return result.fold((failure) => Left(failure), (_) async {
      // Limpar dados locais
      await _localDataSource.deleteUser();
      await _localDataSource.deleteToken();
      return const Right(null);
    });
  }

  @override
  Future<Result<UserEntity?>> getCurrentUser() async {
    final result = await _localDataSource.getUser();
    return result.fold(
      (failure) => Left(failure),
      (user) => Right(user?.toEntity()),
    );
  }

  @override
  Future<Result<bool>> isAuthenticated() async {
    final tokenResult = await _localDataSource.getToken();
    return tokenResult.fold(
      (failure) => Left(failure),
      (token) => Right(token != null && token.isNotEmpty),
    );
  }

  @override
  Future<Result<UserEntity>> register({
    required String email,
    required String password,
    required String name,
  }) async {
    if (!await _networkInfo.isConnected) {
      return const Left(Failure.network(message: 'No internet connection'));
    }

    final result = await _remoteDataSource.register(
      email: email,
      password: password,
      name: name,
    );

    return result.fold((failure) => Left(failure), (authResponse) async {
      // Salvar token e usuário localmente
      final tokenResult = await _localDataSource.saveToken(authResponse.token);
      if (tokenResult.isFailure) {
        return Left(
          tokenResult.fold(
            (l) => l,
            (r) => const Failure.unknown(message: 'Failed to save token'),
          ),
        );
      }

      final userResult = await _localDataSource.saveUser(authResponse.user);
      if (userResult.isFailure) {
        return Left(
          userResult.fold(
            (l) => l,
            (r) => const Failure.unknown(message: 'Failed to save user'),
          ),
        );
      }

      return Right(authResponse.user.toEntity());
    });
  }
}
