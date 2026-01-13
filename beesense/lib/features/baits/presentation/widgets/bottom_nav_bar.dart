import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

enum BottomNavItem { home, baits, profile }

class CustomBottomNavBar extends StatelessWidget {
  final BottomNavItem currentItem;
  final Function(BottomNavItem) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentItem,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentItem.index,
      onTap: (index) => onTap(BottomNavItem.values[index]),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Início',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.sensors),
          label: 'Isca',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Perfil',
        ),
      ],
      selectedItemColor: AppColors.primaryGreen,
      unselectedItemColor: Colors.grey,
    );
  }
}
