import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../data/models/bait_model.dart';
import '../widgets/bait_card.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/pairing_modal.dart';

class BaitsListView extends ConsumerStatefulWidget {
  const BaitsListView({super.key});

  @override
  ConsumerState<BaitsListView> createState() => _BaitsListViewState();
}

class _BaitsListViewState extends ConsumerState<BaitsListView> {
  // Mock data - em produção viria de um provider
  final List<BaitModel> baits = [
    BaitModel(
      id: '1',
      name: 'Isca 1',
      status: BaitStatus.noReturn,
      distanceKm: 1.2,
      totalDays: 32,
      imageUrl: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=200',
    ),
    BaitModel(
      id: '2',
      name: 'Isca 2',
      status: BaitStatus.presenceDetected,
      distanceKm: 1.1,
      totalDays: 24,
      imageUrl: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=200',
    ),
    BaitModel(
      id: '3',
      name: 'Isca 3',
      status: BaitStatus.beeDetected,
      distanceKm: 0.8,
      totalDays: 15,
      imageUrl: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=200',
    ),
  ];

  void _showPairingModal(BuildContext context, BaitModel bait) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => PairingModal(bait: bait),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Iscas'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Barra de busca
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.lightGreen.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: AppColors.primaryGreen),
                const SizedBox(width: 12),
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Buscar iscas...',
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.add, color: AppColors.primaryGreen),
                  onPressed: () {
                    _showPairingModal(context, baits.first);
                  },
                ),
              ],
            ),
          ),
          // Lista de iscas
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: baits.length,
              itemBuilder: (context, index) {
                final bait = baits[index];
                return BaitCard(
                  bait: bait,
                  onTap: () {
                    context.push('/bait/${bait.id}');
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentItem: BottomNavItem.baits,
        onTap: (item) {
          switch (item) {
            case BottomNavItem.home:
              context.go('/home');
              break;
            case BottomNavItem.baits:
              // Já está na tela de iscas
              break;
            case BottomNavItem.profile:
              context.push('/profile');
              break;
          }
        },
      ),
    );
  }
}
