import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/user_entity.dart';
import '../providers/auth_providers.dart';

part 'auth_viewmodel.g.dart';

/// Estado da ViewModel de autenticação
class AuthState {
  final bool isLoading;
  final UserEntity? user;
  final Failure? error;
  final bool isAuthenticated;

  const AuthState({
    required this.isLoading,
    this.user,
    this.error,
    required this.isAuthenticated,
  });

  factory AuthState.initial() => const AuthState(
        isLoading: false,
        user: null,
        error: null,
        isAuthenticated: false,
      );

  AuthState copyWith({
    bool? isLoading,
    UserEntity? user,
    Failure? error,
    bool? isAuthenticated,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      error: error ?? this.error,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

/// ViewModel de autenticação usando Riverpod StateNotifier
@riverpod
class AuthViewModel extends _$AuthViewModel {
  @override
  AuthState build() {
    _checkAuthStatus();
    return AuthState.initial();
  }

  /// Verifica o status de autenticação ao inicializar
  Future<void> _checkAuthStatus() async {
    state = state.copyWith(isLoading: true);

    final repository = await ref.read(authRepositoryProvider.future);
    final isAuthResult = await repository.isAuthenticated();
    final userResult = await repository.getCurrentUser();

    final isAuthenticated = isAuthResult.valueOrNull ?? false;
    final user = userResult.valueOrNull;

    // Se autenticado, atualiza o token no DioClient
    if (isAuthenticated && user != null) {
      final localDataSource = await ref.read(
        authLocalDataSourceProvider.future,
      );
      final tokenResult = await localDataSource.getToken();
      final token = tokenResult.valueOrNull;

      if (token != null) {
        final dioClient = await ref.read(dioClientProvider.future);
        dioClient.updateAuthToken(token);
      }
    }

    state = state.copyWith(
      isLoading: false,
      isAuthenticated: isAuthenticated,
      user: user,
    );
  }

  /// Faz login do usuário
  Future<Result<void>> login({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final repository = await ref.read(authRepositoryProvider.future);
    final result = await repository.login(email: email, password: password);

    return result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          error: failure,
          isAuthenticated: false,
        );
        return Left(failure);
      },
      (user) async {
        // Atualiza o token no DioClient após login bem-sucedido
        final localDataSource = await ref.read(
          authLocalDataSourceProvider.future,
        );
        final tokenResult = await localDataSource.getToken();
        final token = tokenResult.valueOrNull;

        if (token != null) {
          final dioClient = await ref.read(dioClientProvider.future);
          dioClient.updateAuthToken(token);
        }

        state = state.copyWith(
          isLoading: false,
          user: user,
          isAuthenticated: true,
          error: null,
        );
        return const Right(null);
      },
    );
  }

  /// Faz logout do usuário
  Future<Result<void>> logout() async {
    state = state.copyWith(isLoading: true, error: null);

    final repository = await ref.read(authRepositoryProvider.future);
    final result = await repository.logout();

    return result.fold(
      (failure) {
        state = state.copyWith(isLoading: false, error: failure);
        return Left(failure);
      },
      (_) async {
        // Limpa o token do DioClient após logout
        final dioClient = await ref.read(dioClientProvider.future);
        dioClient.clearAuthToken();

        state = AuthState.initial();
        return const Right(null);
      },
    );
  }

  /// Registra um novo usuário
  Future<Result<void>> register({
    required String email,
    required String password,
    required String name,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final repository = await ref.read(authRepositoryProvider.future);
    final result = await repository.register(
      email: email,
      password: password,
      name: name,
    );

    return result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          error: failure,
          isAuthenticated: false,
        );
        return Left(failure);
      },
      (user) async {
        // Atualiza o token no DioClient após registro bem-sucedido
        final localDataSource = await ref.read(
          authLocalDataSourceProvider.future,
        );
        final tokenResult = await localDataSource.getToken();
        final token = tokenResult.valueOrNull;

        if (token != null) {
          final dioClient = await ref.read(dioClientProvider.future);
          dioClient.updateAuthToken(token);
        }

        state = state.copyWith(
          isLoading: false,
          user: user,
          isAuthenticated: true,
          error: null,
        );
        return const Right(null);
      },
    );
  }

  /// Limpa o erro atual
  void clearError() {
    state = state.copyWith(error: null);
  }
}
