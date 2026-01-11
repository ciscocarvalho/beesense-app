import 'package:freezed_annotation/freezed_annotation.dart';

part 'bait_model.freezed.dart';
part 'bait_model.g.dart';

enum BaitStatus {
  @JsonValue('no_return')
  noReturn,
  @JsonValue('presence_detected')
  presenceDetected,
  @JsonValue('bee_detected')
  beeDetected,
  @JsonValue('invader_detected')
  invaderDetected,
}

enum EventType {
  @JsonValue('presence')
  presence,
  @JsonValue('bee')
  bee,
  @JsonValue('invader')
  invader,
}

@freezed
class BaitEventModel with _$BaitEventModel {
  const factory BaitEventModel({
    required String id,
    required String baitId,
    required EventType type,
    required DateTime timestamp,
    required String title,
    String? subtitle,
    @Default(false) bool analysisCompleted,
  }) = _BaitEventModel;

  factory BaitEventModel.fromJson(Map<String, dynamic> json) =>
      _$BaitEventModelFromJson(json);
}

@freezed
class BaitModel with _$BaitModel {
  const factory BaitModel({
    required String id,
    required String name,
    required BaitStatus status,
    required double distanceKm,
    required int totalDays,
    required String imageUrl,
    List<BaitEventModel>? events,
  }) = _BaitModel;

  factory BaitModel.fromJson(Map<String, dynamic> json) =>
      _$BaitModelFromJson(json);
}
