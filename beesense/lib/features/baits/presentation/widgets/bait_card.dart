import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../data/models/bait_model.dart';

class BaitCard extends StatelessWidget {
  final BaitModel bait;
  final VoidCallback? onTap;

  const BaitCard({
    super.key,
    required this.bait,
    this.onTap,
  });

  String _getStatusText() {
    switch (bait.status) {
      case BaitStatus.noReturn:
        return 'Nenhum retorno';
      case BaitStatus.presenceDetected:
        return 'Presença detectada';
      case BaitStatus.beeDetected:
        return 'Abelha detectada';
      case BaitStatus.invaderDetected:
        return 'Invasor detectado';
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Row(
          children: [
            // Ícone
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.lightGreen.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.sensors,
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(width: 12),
            // Informações
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${bait.name} - ${_getStatusText()}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${bait.distanceKm}km',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            // Imagem
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                bait.imageUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 60,
                  height: 60,
                  color: Colors.grey[300],
                  child: const Icon(Icons.image),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
