import '../../../../core/utils/result.dart';
import '../entities/user_entity.dart';

/// Repositório de autenticação (interface)
abstract class IAuthRepository {
  /// Faz login do usuário
  Future<Result<UserEntity>> login({
    required String email,
    required String password,
  });

  /// Faz logout do usuário
  Future<Result<void>> logout();

  /// Obtém o usuário atual
  Future<Result<UserEntity?>> getCurrentUser();

  /// Verifica se o usuário está autenticado
  Future<Result<bool>> isAuthenticated();

  /// Registra um novo usuário
  Future<Result<UserEntity>> register({
    required String email,
    required String password,
    required String name,
  });
}
