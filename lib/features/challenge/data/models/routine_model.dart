import 'package:freeme/features/challenge/data/models/habits_model.dart';

class RoutineChecklistItem {
  final String id;
  final String label;
  final bool isDone;

  const RoutineChecklistItem({
    required this.id,
    required this.label,
    this.isDone = false,
  });

  RoutineChecklistItem copyWith({
    String? label,
    bool? isDone,
  }) {
    return RoutineChecklistItem(
      id: id,
      label: label ?? this.label,
      isDone: isDone ?? this.isDone,
    );
  }
}

class RoutineData {
  final String id;
  final String title;
  final String description;
  final ChallengeDifficulty difficulty;
  final ResetPeriod schedule;
  final List<RoutineChecklistItem> checklist;
  final bool isCompleted;
  final bool rewardClaimed;

  const RoutineData({
    required this.id,
    required this.title,
    required this.description,
    this.difficulty = ChallengeDifficulty.aman,
    this.schedule = ResetPeriod.daily,
    this.checklist = const [],
    this.isCompleted = false,
    this.rewardClaimed = false,
  });

  int get completedCount {
    if (checklist.isEmpty) return isCompleted ? 1 : 0;
    return checklist.where((item) => item.isDone).length;
  }

  int get totalCount => checklist.isEmpty ? 1 : checklist.length;

  RoutineData copyWith({
    String? title,
    String? description,
    ChallengeDifficulty? difficulty,
    ResetPeriod? schedule,
    List<RoutineChecklistItem>? checklist,
    bool? isCompleted,
    bool? rewardClaimed,
  }) {
    return RoutineData(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      difficulty: difficulty ?? this.difficulty,
      schedule: schedule ?? this.schedule,
      checklist: checklist ?? this.checklist,
      isCompleted: isCompleted ?? this.isCompleted,
      rewardClaimed: rewardClaimed ?? this.rewardClaimed,
    );
  }
}
