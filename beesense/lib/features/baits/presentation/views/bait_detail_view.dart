import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/bait_model.dart';
import '../widgets/bait_history_tab.dart';
import '../widgets/bait_timer_tab.dart';

class BaitDetailView extends ConsumerStatefulWidget {
  final String baitId;

  const BaitDetailView({
    super.key,
    required this.baitId,
  });

  @override
  ConsumerState<BaitDetailView> createState() => _BaitDetailViewState();
}

class _BaitDetailViewState extends ConsumerState<BaitDetailView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Mock data - em produção viria de um provider
    final now = DateTime.now();
    final baitName = widget.baitId == '1' ? 'Isca 1' : 'Isca 2';
    
    // Eventos mockados para Isca 1
    final eventsIsca1 = [
      BaitEventModel(
        id: '1',
        baitId: widget.baitId,
        type: EventType.presence,
        timestamp: now.subtract(const Duration(days: 5, hours: 3)),
        title: '$baitName - Presença detectada',
      ),
      BaitEventModel(
        id: '2',
        baitId: widget.baitId,
        type: EventType.presence,
        timestamp: now.subtract(const Duration(days: 8, hours: 12)),
        title: '$baitName - Presença detectada',
      ),
      BaitEventModel(
        id: '3',
        baitId: widget.baitId,
        type: EventType.presence,
        timestamp: now.subtract(const Duration(days: 12, hours: 8)),
        title: '$baitName - Presença detectada',
      ),
      BaitEventModel(
        id: '4',
        baitId: widget.baitId,
        type: EventType.presence,
        timestamp: now.subtract(const Duration(days: 15, hours: 20)),
        title: '$baitName - Presença detectada',
      ),
    ];

    // Eventos mockados para Isca 2
    final eventsIsca2 = [
      BaitEventModel(
        id: '1',
        baitId: widget.baitId,
        type: EventType.bee,
        timestamp: now.subtract(const Duration(days: 2, hours: 4)),
        title: '$baitName - Abelha',
        subtitle: 'Análise concluída',
        analysisCompleted: true,
      ),
      BaitEventModel(
        id: '2',
        baitId: widget.baitId,
        type: EventType.presence,
        timestamp: now.subtract(const Duration(days: 3, hours: 9)),
        title: '$baitName - Presença detectada',
      ),
      BaitEventModel(
        id: '3',
        baitId: widget.baitId,
        type: EventType.invader,
        timestamp: now.subtract(const Duration(days: 5, hours: 2)),
        title: '$baitName - Invasor - limpeza necessária',
        subtitle: 'Análise concluída',
        analysisCompleted: true,
      ),
      BaitEventModel(
        id: '4',
        baitId: widget.baitId,
        type: EventType.presence,
        timestamp: now.subtract(const Duration(days: 6, hours: 14)),
        title: '$baitName - Presença detectada',
      ),
      BaitEventModel(
        id: '5',
        baitId: widget.baitId,
        type: EventType.bee,
        timestamp: now.subtract(const Duration(days: 8, hours: 7)),
        title: '$baitName - Abelha',
        subtitle: 'Análise concluída',
        analysisCompleted: true,
      ),
      BaitEventModel(
        id: '6',
        baitId: widget.baitId,
        type: EventType.presence,
        timestamp: now.subtract(const Duration(days: 10, hours: 11)),
        title: '$baitName - Presença detectada',
      ),
    ];

    final bait = BaitModel(
      id: widget.baitId,
      name: baitName,
      status: widget.baitId == '1'
          ? BaitStatus.noReturn
          : BaitStatus.presenceDetected,
      distanceKm: widget.baitId == '1' ? 1.2 : 1.1,
      totalDays: widget.baitId == '1' ? 32 : 24,
      imageUrl: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=800',
      events: widget.baitId == '1' ? eventsIsca1 : eventsIsca2,
    );

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return [
            // AppBar com imagem de fundo
            SliverAppBar(
              expandedHeight: 200,
              pinned: true,
              leading: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.lightGreen.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => context.pop(),
                ),
              ),
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      bait.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.image, size: 64),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.5),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                title: Text(
                  bait.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            // Informações da isca
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: _InfoCard(
                        icon: Icons.calendar_today,
                        text: '${bait.totalDays} dias totais',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _InfoCard(
                        icon: Icons.directions_walk,
                        text: '${bait.distanceKm}km de distância',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Tabs
            SliverPersistentHeader(
              pinned: true,
              delegate: _TabBarDelegate(
                TabBar(
                  controller: _tabController,
                  indicatorColor: AppColors.primaryGreen,
                  labelColor: AppColors.primaryGreen,
                  unselectedLabelColor: Colors.grey,
                  tabs: const [
                    Tab(
                      icon: Icon(Icons.history),
                      text: 'Histórico',
                    ),
                    Tab(
                      icon: Icon(Icons.timer),
                      text: 'Cronômetro',
                    ),
                  ],
                ),
              ),
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: [
            BaitHistoryTab(bait: bait),
            BaitTimerTab(bait: bait),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoCard({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryGreen, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _TabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(_TabBarDelegate oldDelegate) {
    return false;
  }
}
