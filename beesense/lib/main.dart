import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/router/app_router_provider.dart';
import 'core/theme/app_theme.dart';
import 'features/home/presentation/providers/drawer_providers.dart';

void main() {
  runApp(
    const ProviderScope(
      child: BeeSenseApp(),
    ),
  );
}

class BeeSenseApp extends ConsumerWidget {
  const BeeSenseApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final isDarkMode = ref.watch(darkModeProvider);
    
    return MaterialApp.router(
      title: 'BeeSense',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      routerConfig: router,
    );
  }
}
