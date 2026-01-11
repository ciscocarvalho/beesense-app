import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../providers/drawer_providers.dart';

/// Drawer customizado da aplicação
class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedItem = ref.watch(selectedDrawerItemProvider);
    final isDarkMode = ref.watch(darkModeProvider);

    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            // Header "Menu"
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Menu',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
            const Divider(height: 1),

            // Itens de navegação
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _DrawerTile(
                    icon: Icons
                        .article_outlined, // Ícone similar ao do design (documento/artigo)
                    title: 'Notificações',
                    isSelected: selectedItem == DrawerItem.notifications,
                    badge: '24',
                    onTap: () {
                      ref
                          .read(selectedDrawerItemProvider.notifier)
                          .selectItem(DrawerItem.notifications);
                      Navigator.pop(context);
                      // TODO: Navegar para tela de notificações
                    },
                  ),
                  _DrawerTile(
                    icon: Icons.bookmark_outline,
                    title: 'Favoritos',
                    isSelected: selectedItem == DrawerItem.favorites,
                    onTap: () {
                      ref
                          .read(selectedDrawerItemProvider.notifier)
                          .selectItem(DrawerItem.favorites);
                      Navigator.pop(context);
                      // TODO: Navegar para tela de favoritos
                    },
                  ),
                  _DrawerTile(
                    icon: Icons.people_outline,
                    title: 'Equipe',
                    isSelected: selectedItem == DrawerItem.team,
                    onTap: () {
                      ref
                          .read(selectedDrawerItemProvider.notifier)
                          .selectItem(DrawerItem.team);
                      Navigator.pop(context);
                      // TODO: Navegar para tela de equipe
                    },
                  ),
                  _DrawerTile(
                    icon: Icons
                        .mail_outline, // Ícone de envelope/pessoa como no design
                    title: 'Contato',
                    isSelected: selectedItem == DrawerItem.contact,
                    onTap: () {
                      ref
                          .read(selectedDrawerItemProvider.notifier)
                          .selectItem(DrawerItem.contact);
                      Navigator.pop(context);
                      // TODO: Navegar para tela de contato
                    },
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            // Switch de Modo Escuro
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Modo escuro',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  Switch(
                    value: isDarkMode,
                    onChanged: (value) {
                      ref.read(darkModeProvider.notifier).setDarkMode(value);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Item do drawer
class _DrawerTile extends StatelessWidget {
  const _DrawerTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isSelected = false,
    this.badge,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isSelected;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    // Cor verde pastel para item selecionado
    const selectedColor = AppColors.selectedGreen; // Verde pastel como no design
    const textColorSelected = AppColors.selectedTextGreen; // Texto escuro para contraste

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? selectedColor : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected
              ? textColorSelected
              : Theme.of(context).iconTheme.color,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected
                ? textColorSelected
                : Theme.of(context).textTheme.bodyLarge?.color,
            fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
          ),
        ),
        trailing: badge != null
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isSelected
                      ? textColorSelected.withValues(alpha: 0.2)
                      : Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  badge!,
                  style: TextStyle(
                    color: isSelected ? textColorSelected : Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            : null,
        selected: isSelected,
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }
}
