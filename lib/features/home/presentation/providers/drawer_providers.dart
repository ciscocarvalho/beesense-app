import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Enum para os itens do drawer
enum DrawerItem { notifications, favorites, team, contact }

/// Provider para o item selecionado no drawer
class SelectedDrawerItemNotifier extends Notifier<DrawerItem> {
  @override
  DrawerItem build() => DrawerItem.notifications; // Padrão: Notificações

  void selectItem(DrawerItem item) {
    state = item;
  }
}

final selectedDrawerItemProvider = NotifierProvider<SelectedDrawerItemNotifier, DrawerItem>(
  () => SelectedDrawerItemNotifier(),
);

/// Provider para o estado do dark mode
class DarkModeNotifier extends Notifier<bool> {
  @override
  bool build() => false; // Padrão: modo claro

  void toggle() {
    state = !state;
  }

  void setDarkMode(bool isDark) {
    state = isDark;
  }
}

final darkModeProvider = NotifierProvider<DarkModeNotifier, bool>(
  () => DarkModeNotifier(),
);
