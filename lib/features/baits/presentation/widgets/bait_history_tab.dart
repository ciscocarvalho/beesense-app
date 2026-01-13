import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/bait_model.dart';

class BaitHistoryTab extends StatelessWidget {
  final BaitModel bait;

  const BaitHistoryTab({
    super.key,
    required this.bait,
  });

  IconData _getEventIcon(EventType type) {
    switch (type) {
      case EventType.bee:
        return Icons.bug_report;
      case EventType.presence:
        return Icons.sensors;
      case EventType.invader:
        return Icons.warning;
    }
  }

  Color _getEventColor(EventType type) {
    switch (type) {
      case EventType.bee:
        return AppColors.primaryGreen;
      case EventType.presence:
        return AppColors.primaryGreen;
      case EventType.invader:
        return AppColors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (bait.events == null || bait.events!.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.history,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Nenhuma atividade\nDetectada',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      );
    }

    final dateFormat = DateFormat('dd/MM • HH:mm');

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: bait.events!.length,
      itemBuilder: (context, index) {
        final event = bait.events![index];
        final isFirst = index == 0;
        final isBee = event.type == EventType.bee;

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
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
              // Indicador de status (apenas para o primeiro evento se for abelha)
              if (isFirst && isBee)
                Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                )
              else
                const SizedBox(width: 20),
              // Ícone do evento
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _getEventColor(event.type).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _getEventIcon(event.type),
                  color: _getEventColor(event.type),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              // Informações do evento
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (event.subtitle != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        event.subtitle!,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                    const SizedBox(height: 4),
                    Text(
                      dateFormat.format(event.timestamp),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
