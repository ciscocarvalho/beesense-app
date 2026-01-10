import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../features/auth/presentation/views/login_view.dart';
import '../../features/home/presentation/views/home_view.dart';
import '../constants/app_constants.dart';
import 'splash_view.dart';

/// Provider do GoRouter com redirects baseados em autenticação
final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authViewModelProvider);
  
  final router = GoRouter(
    initialLocation: AppConstants.splashRoute,
    routes: [
      GoRoute(
        path: AppConstants.splashRoute,
        name: 'splash',
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: AppConstants.loginRoute,
        name: 'login',
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: AppConstants.homeRoute,
        name: 'home',
        builder: (context, state) => const HomeView(),
      ),
    ],
    redirect: (context, state) {
      final location = state.matchedLocation;
      final isAuthenticated = authState.isAuthenticated;
      final isLoading = authState.isLoading;

      // Se está carregando na splash, aguarda
      if (isLoading && location == AppConstants.splashRoute) {
        return null;
      }

      // Se não está autenticado e não está na tela de login/splash
      if (!isAuthenticated &&
          location != AppConstants.loginRoute &&
          location != AppConstants.splashRoute) {
        return AppConstants.loginRoute;
      }

      // Se está autenticado e está na tela de login
      if (isAuthenticated && location == AppConstants.loginRoute) {
        return AppConstants.homeRoute;
      }

      // Se está autenticado e está na splash, vai para home
      if (isAuthenticated && location == AppConstants.splashRoute && !isLoading) {
        return AppConstants.homeRoute;
      }

      // Se não está autenticado e está na splash (após carregar), vai para login
      if (!isAuthenticated && location == AppConstants.splashRoute && !isLoading) {
        return AppConstants.loginRoute;
      }

      return null;
    },
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Error: ${state.error}'),
      ),
    ),
  );

  // Observa mudanças no estado de autenticação para forçar rebuild do router
  ref.listen<AuthState>(
    authViewModelProvider,
    (previous, next) {
      if (previous?.isAuthenticated != next.isAuthenticated) {
        // Força avaliação dos redirects através de navegação condicional
        final currentLocation = router.routerDelegate.currentConfiguration.uri.path;
        if (next.isAuthenticated && currentLocation == AppConstants.loginRoute) {
          router.go(AppConstants.homeRoute);
        } else if (!next.isAuthenticated && currentLocation != AppConstants.loginRoute && currentLocation != AppConstants.splashRoute) {
          router.go(AppConstants.loginRoute);
        }
      }
    },
  );

  return router;
});
