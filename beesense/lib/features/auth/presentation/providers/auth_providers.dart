import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/interceptors/auth_interceptor.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/utils/logger.dart';
import '../../data/datasources/auth_local_datasource.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';

part 'auth_providers.g.dart';

/// Provider do AuthInterceptor
@riverpod
Future<AuthInterceptor> authInterceptor(AuthInterceptorRef ref) async {
  final localDataSource = await ref.watch(authLocalDataSourceProvider.future);
  return AuthInterceptor(localDataSource);
}

/// Provider do DioClient
@riverpod
Future<DioClient> dioClient(DioClientRef ref) async {
  final authInterceptor = await ref.watch(authInterceptorProvider.future);
  return DioClient(
    logger: appLogger,
    authInterceptor: authInterceptor,
  );
}

/// Provider do Dio
@riverpod
Future<Dio> dio(DioRef ref) async {
  final dioClient = await ref.watch(dioClientProvider.future);
  return dioClient.dio;
}

/// Provider do FlutterSecureStorage
@riverpod
FlutterSecureStorage secureStorage(SecureStorageRef ref) {
  return const FlutterSecureStorage();
}

/// Provider do SharedPreferences
@riverpod
Future<SharedPreferences> sharedPreferences(SharedPreferencesRef ref) async {
  return SharedPreferences.getInstance();
}

/// Provider do NetworkInfo
@riverpod
INetworkInfo networkInfo(NetworkInfoRef ref) {
  return NetworkInfo(Connectivity());
}

/// Provider do AuthRemoteDataSource
@riverpod
Future<IAuthRemoteDataSource> authRemoteDataSource(
  AuthRemoteDataSourceRef ref,
) async {
  final dio = await ref.watch(dioProvider.future);
  return AuthRemoteDataSource(dio);
}

/// Provider do AuthLocalDataSource
@riverpod
Future<IAuthLocalDataSource> authLocalDataSource(
  AuthLocalDataSourceRef ref,
) async {
  return AuthLocalDataSource(
    ref.watch(secureStorageProvider),
    await ref.watch(sharedPreferencesProvider.future),
  );
}

/// Provider do AuthRepository
@riverpod
Future<IAuthRepository> authRepository(AuthRepositoryRef ref) async {
  return AuthRepositoryImpl(
    await ref.watch(authRemoteDataSourceProvider.future),
    await ref.watch(authLocalDataSourceProvider.future),
    ref.watch(networkInfoProvider),
  );
}
