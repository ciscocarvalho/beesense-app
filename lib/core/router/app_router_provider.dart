import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/presentation/views/home_view.dart';
import '../../features/home/presentation/views/article_detail_view.dart';
import '../../features/baits/presentation/views/baits_list_view.dart';
import '../../features/baits/presentation/views/bait_detail_view.dart';
import '../constants/app_constants.dart';
import 'splash_view.dart';

/// Provider do GoRouter
final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppConstants.splashRoute,
    routes: [
      GoRoute(
        path: AppConstants.splashRoute,
        name: 'splash',
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: AppConstants.homeRoute,
        name: 'home',
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: '/article/:id',
        name: 'article-detail',
        builder: (context, state) {
          final articleId = state.pathParameters['id']!;
          return ArticleDetailView(articleId: articleId);
        },
      ),
      GoRoute(
        path: '/baits',
        name: 'baits',
        builder: (context, state) => const BaitsListView(),
      ),
      GoRoute(
        path: '/bait/:id',
        name: 'bait-detail',
        builder: (context, state) {
          final baitId = state.pathParameters['id']!;
          return BaitDetailView(baitId: baitId);
        },
      ),
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => Scaffold(
          appBar: AppBar(title: const Text('Perfil')),
          body: const Center(child: Text('Tela de Perfil')),
        ),
      ),
    ],
    redirect: (context, state) {
      final location = state.matchedLocation;

      // Se está na splash, aguarda um pouco e redireciona para home
      if (location == AppConstants.splashRoute) {
        // O SplashView vai fazer o redirecionamento após o delay
        return null;
      }

      return null;
    },
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Error: ${state.error}'))),
  );

  return router;
});
