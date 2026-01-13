import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/bait_model.dart';
import '../../data/models/timer_model.dart';
import 'calendar_picker.dart';

class BaitTimerTab extends ConsumerStatefulWidget {
  final BaitModel bait;

  const BaitTimerTab({
    super.key,
    required this.bait,
  });

  @override
  ConsumerState<BaitTimerTab> createState() => _BaitTimerTabState();
}

class _BaitTimerTabState extends ConsumerState<BaitTimerTab> {
  int _selectedPeriod = 30;
  DateTime? _selectedDate;
  bool _showActiveTimers = true;

  // Mock data - cronômetros ativos e histórico
  List<TimerModel> get _mockTimers {
    final now = DateTime.now();
    return [
      // Cronômetros ativos
      TimerModel(
        id: '1',
        baitId: widget.bait.id,
        startDate: now.subtract(const Duration(days: 15)),
        periodDays: 30,
        status: TimerStatus.active,
      ),
      TimerModel(
        id: '2',
        baitId: widget.bait.id,
        startDate: now.subtract(const Duration(days: 5)),
        periodDays: 45,
        status: TimerStatus.active,
      ),
      // Cronômetros completos
      TimerModel(
        id: '3',
        baitId: widget.bait.id,
        startDate: now.subtract(const Duration(days: 60)),
        periodDays: 30,
        endDate: now.subtract(const Duration(days: 30)),
        status: TimerStatus.completed,
      ),
      TimerModel(
        id: '4',
        baitId: widget.bait.id,
        startDate: now.subtract(const Duration(days: 90)),
        periodDays: 45,
        endDate: now.subtract(const Duration(days: 45)),
        status: TimerStatus.completed,
      ),
    ];
  }

  List<TimerModel> get _activeTimers =>
      _mockTimers.where((t) => t.status == TimerStatus.active).toList();

  List<TimerModel> get _completedTimers =>
      _mockTimers.where((t) => t.status == TimerStatus.completed).toList();

  int _getRemainingDays(TimerModel timer) {
    final endDate = timer.startDate.add(Duration(days: timer.periodDays));
    final remaining = endDate.difference(DateTime.now()).inDays;
    return remaining > 0 ? remaining : 0;
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd/MM/yyyy');

    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // Tabs para alternar entre ativos e histórico
          Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.lightGray,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _showActiveTimers = true),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      bottomLeft: Radius.circular(12),
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _showActiveTimers
                            ? AppColors.primaryGreen
                            : Colors.transparent,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          bottomLeft: Radius.circular(12),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Ativos (${_activeTimers.length})',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: _showActiveTimers
                                ? Colors.white
                                : Colors.black87,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _showActiveTimers = false),
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(12),
                      bottomRight: Radius.circular(12),
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: !_showActiveTimers
                            ? AppColors.primaryGreen
                            : Colors.transparent,
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(12),
                          bottomRight: Radius.circular(12),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Histórico (${_completedTimers.length})',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: !_showActiveTimers
                                ? Colors.white
                                : Colors.black87,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Lista de cronômetros ou calendário
          Expanded(
            child: _showActiveTimers && _activeTimers.isNotEmpty
                ? ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _activeTimers.length,
                    itemBuilder: (context, index) {
                      final timer = _activeTimers[index];
                      final remaining = _getRemainingDays(timer);
                      final progress = 1.0 - (remaining / timer.periodDays);

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.primaryGreen.withOpacity(0.3),
                            width: 2,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Cronômetro ${timer.periodDays} dias',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryGreen.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '$remaining dias restantes',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryGreen,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Iniciado em: ${dateFormat.format(timer.startDate)}',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 8),
                            LinearProgressIndicator(
                              value: progress,
                              backgroundColor: AppColors.lightGray,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.primaryGreen,
                              ),
                              minHeight: 6,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ],
                        ),
                      );
                    },
                  )
                : _showActiveTimers
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.timer_off,
                              size: 64,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Nenhum cronômetro ativo',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 32),
                            // Seletor de período e calendário
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Criar novo cronômetro',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  const Text(
                                    'Selecione um período',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [30, 45, 60].map((period) {
                                      final isSelected =
                                          _selectedPeriod == period;
                                      return Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 4),
                                          child: InkWell(
                                            onTap: () {
                                              setState(() {
                                                _selectedPeriod = period;
                                              });
                                            },
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(
                                                  vertical: 12),
                                              decoration: BoxDecoration(
                                                color: isSelected
                                                    ? AppColors.primaryGreen
                                                    : AppColors.lightGreen
                                                        .withOpacity(0.2),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: Text(
                                                period.toString(),
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  color: isSelected
                                                      ? Colors.white
                                                      : Colors.black87,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: CalendarPicker(
                                initialDate: _selectedDate ?? DateTime.now(),
                                onDateSelected: (date) {
                                  setState(() {
                                    _selectedDate = date;
                                  });
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton(
                                    onPressed: () {
                                      setState(() {
                                        _selectedDate = null;
                                      });
                                    },
                                    style: TextButton.styleFrom(
                                      foregroundColor: AppColors.primaryGreen,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 12,
                                      ),
                                    ),
                                    child: const Text('Cancelar'),
                                  ),
                                  const SizedBox(width: 12),
                                  ElevatedButton(
                                    onPressed: _selectedDate != null
                                        ? () {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'Cronômetro iniciado para ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year} por $_selectedPeriod dias',
                                                ),
                                              ),
                                            );
                                          }
                                        : null,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primaryGreen,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 12,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: const Text('Iniciar'),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    : _completedTimers.isEmpty
                        ? const Center(
                            child: Text('Nenhum cronômetro concluído'),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: _completedTimers.length,
                            itemBuilder: (context, index) {
                              final timer = _completedTimers[index];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.grey[300]!,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Cronômetro ${timer.periodDays} dias',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.primaryGreen
                                                .withOpacity(0.1),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: const Text(
                                            'Concluído',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.primaryGreen,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Iniciado: ${dateFormat.format(timer.startDate)}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    if (timer.endDate != null)
                                      Text(
                                        'Concluído: ${dateFormat.format(timer.endDate!)}',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                  ],
                                ),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}
