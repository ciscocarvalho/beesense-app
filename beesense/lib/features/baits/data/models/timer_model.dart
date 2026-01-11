import 'package:freezed_annotation/freezed_annotation.dart';

part 'timer_model.freezed.dart';
part 'timer_model.g.dart';

enum TimerStatus {
  @JsonValue('active')
  active,
  @JsonValue('completed')
  completed,
  @JsonValue('cancelled')
  cancelled,
}

@freezed
class TimerModel with _$TimerModel {
  const factory TimerModel({
    required String id,
    required String baitId,
    required DateTime startDate,
    required int periodDays,
    DateTime? endDate,
    @Default(TimerStatus.active) TimerStatus status,
  }) = _TimerModel;

  factory TimerModel.fromJson(Map<String, dynamic> json) =>
      _$TimerModelFromJson(json);
}
