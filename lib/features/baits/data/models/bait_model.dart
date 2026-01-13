enum BaitStatus {
  noReturn('no_return'),
  presenceDetected('presence_detected'),
  beeDetected('bee_detected'),
  invaderDetected('invader_detected');

  final String value;
  const BaitStatus(this.value);

  static BaitStatus fromJson(String value) {
    return BaitStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => BaitStatus.noReturn,
    );
  }

  String toJson() => value;
}

enum EventType {
  presence('presence'),
  bee('bee'),
  invader('invader');

  final String value;
  const EventType(this.value);

  static EventType fromJson(String value) {
    return EventType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => EventType.presence,
    );
  }

  String toJson() => value;
}

class BaitEventModel {
  final String id;
  final String baitId;
  final EventType type;
  final DateTime timestamp;
  final String title;
  final String? subtitle;
  final bool analysisCompleted;

  const BaitEventModel({
    required this.id,
    required this.baitId,
    required this.type,
    required this.timestamp,
    required this.title,
    this.subtitle,
    this.analysisCompleted = false,
  });

  factory BaitEventModel.fromJson(Map<String, dynamic> json) {
    return BaitEventModel(
      id: json['id'] as String,
      baitId: json['baitId'] as String,
      type: EventType.fromJson(json['type'] as String),
      timestamp: DateTime.parse(json['timestamp'] as String),
      title: json['title'] as String,
      subtitle: json['subtitle'] as String?,
      analysisCompleted: json['analysisCompleted'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'baitId': baitId,
      'type': type.toJson(),
      'timestamp': timestamp.toIso8601String(),
      'title': title,
      if (subtitle != null) 'subtitle': subtitle,
      'analysisCompleted': analysisCompleted,
    };
  }

  BaitEventModel copyWith({
    String? id,
    String? baitId,
    EventType? type,
    DateTime? timestamp,
    String? title,
    String? subtitle,
    bool? analysisCompleted,
  }) {
    return BaitEventModel(
      id: id ?? this.id,
      baitId: baitId ?? this.baitId,
      type: type ?? this.type,
      timestamp: timestamp ?? this.timestamp,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      analysisCompleted: analysisCompleted ?? this.analysisCompleted,
    );
  }
}

class BaitModel {
  final String id;
  final String name;
  final BaitStatus status;
  final double distanceKm;
  final int totalDays;
  final String imageUrl;
  final List<BaitEventModel>? events;

  const BaitModel({
    required this.id,
    required this.name,
    required this.status,
    required this.distanceKm,
    required this.totalDays,
    required this.imageUrl,
    this.events,
  });

  factory BaitModel.fromJson(Map<String, dynamic> json) {
    return BaitModel(
      id: json['id'] as String,
      name: json['name'] as String,
      status: BaitStatus.fromJson(json['status'] as String),
      distanceKm: (json['distanceKm'] as num).toDouble(),
      totalDays: json['totalDays'] as int,
      imageUrl: json['imageUrl'] as String,
      events: json['events'] != null
          ? (json['events'] as List)
              .map((e) => BaitEventModel.fromJson(e as Map<String, dynamic>))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'status': status.toJson(),
      'distanceKm': distanceKm,
      'totalDays': totalDays,
      'imageUrl': imageUrl,
      if (events != null)
        'events': events!.map((e) => e.toJson()).toList(),
    };
  }

  BaitModel copyWith({
    String? id,
    String? name,
    BaitStatus? status,
    double? distanceKm,
    int? totalDays,
    String? imageUrl,
    List<BaitEventModel>? events,
  }) {
    return BaitModel(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      distanceKm: distanceKm ?? this.distanceKm,
      totalDays: totalDays ?? this.totalDays,
      imageUrl: imageUrl ?? this.imageUrl,
      events: events ?? this.events,
    );
  }
}
