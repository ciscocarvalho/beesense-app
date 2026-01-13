enum TimerStatus {
  active('active'),
  completed('completed'),
  cancelled('cancelled');

  final String value;
  const TimerStatus(this.value);

  static TimerStatus fromJson(String value) {
    return TimerStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => TimerStatus.active,
    );
  }

  String toJson() => value;
}

class TimerModel {
  final String id;
  final String baitId;
  final DateTime startDate;
  final int periodDays;
  final DateTime? endDate;
  final TimerStatus status;

  const TimerModel({
    required this.id,
    required this.baitId,
    required this.startDate,
    required this.periodDays,
    this.endDate,
    this.status = TimerStatus.active,
  });

  factory TimerModel.fromJson(Map<String, dynamic> json) {
    return TimerModel(
      id: json['id'] as String,
      baitId: json['baitId'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      periodDays: json['periodDays'] as int,
      endDate: json['endDate'] != null
          ? DateTime.parse(json['endDate'] as String)
          : null,
      status: json['status'] != null
          ? TimerStatus.fromJson(json['status'] as String)
          : TimerStatus.active,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'baitId': baitId,
      'startDate': startDate.toIso8601String(),
      'periodDays': periodDays,
      if (endDate != null) 'endDate': endDate!.toIso8601String(),
      'status': status.toJson(),
    };
  }

  TimerModel copyWith({
    String? id,
    String? baitId,
    DateTime? startDate,
    int? periodDays,
    DateTime? endDate,
    TimerStatus? status,
  }) {
    return TimerModel(
      id: id ?? this.id,
      baitId: baitId ?? this.baitId,
      startDate: startDate ?? this.startDate,
      periodDays: periodDays ?? this.periodDays,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
    );
  }
}
