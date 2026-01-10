import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';
import '../widgets/app_drawer.dart';
import '../providers/drawer_providers.dart';

/// View de Home seguindo MVVM
class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authViewModelProvider);
    final selectedDrawerItem = ref.watch(selectedDrawerItemProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(_getTitleForDrawerItem(selectedDrawerItem)),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          // Avatar do usuário
          if (authState.user != null)
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: Text(
                  authState.user!.name[0].toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final viewModel = ref.read(authViewModelProvider.notifier);
              final result = await viewModel.logout();
              
              result.fold(
                (failure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(failure.message),
                      backgroundColor: Colors.red,
                    ),
                  );
                },
                (_) {
                  context.go(AppConstants.loginRoute);
                },
              );
            },
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (authState.user != null) ...[
              const Icon(
                Icons.person,
                size: 80,
                color: Colors.deepPurple,
              ),
              const SizedBox(height: 16),
              Text(
                'Welcome, ${authState.user!.name}!',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                authState.user!.email,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
            ] else
              const CircularProgressIndicator(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // TODO: Navegar para perfil
        },
        icon: const Icon(Icons.person),
        label: const Text('Perfil'),
      ),
    );
  }

  String _getTitleForDrawerItem(DrawerItem? item) {
    switch (item) {
      case DrawerItem.notifications:
        return 'Notificações';
      case DrawerItem.favorites:
        return 'Favoritos';
      case DrawerItem.team:
        return 'Equipe';
      case DrawerItem.contact:
        return 'Contato';
      default:
        return 'BeeSense';
    }
  }
}
