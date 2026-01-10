import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'drawer_providers.g.dart';

/// Enum para os itens do drawer
enum DrawerItem {
  notifications,
  favorites,
  team,
  contact,
}

/// Provider para o item selecionado no drawer
@riverpod
class SelectedDrawerItem extends _$SelectedDrawerItem {
  @override
  DrawerItem? build() => DrawerItem.notifications; // Padrão: Notificações

  void selectItem(DrawerItem item) {
    state = item;
  }
}

/// Provider para o estado do dark mode
@riverpod
class DarkMode extends _$DarkMode {
  @override
  bool build() => false; // Padrão: modo claro

  void toggle() {
    state = !state;
  }

  void setDarkMode(bool isDark) {
    state = isDark;
  }
}
