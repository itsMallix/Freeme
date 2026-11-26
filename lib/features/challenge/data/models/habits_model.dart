enum HabitType { positive, negative, both }

enum ChallengeDifficulty {
  aman('Aman', 5, 2, 5),
  lumayan('Lumayan', 10, 5, 10),
  susah('Susah', 18, 10, 15),
  berani('Berani', 30, 18, 25);

  final String label;
  final int rewardExp;
  final int rewardCoin;
  final int hpPenalty;

  const ChallengeDifficulty(
    this.label,
    this.rewardExp,
    this.rewardCoin,
    this.hpPenalty,
  );
}

enum ResetPeriod {
  daily('Harian'),
  weekly('Mingguan'),
  monthly('Bulanan');

  final String label;
  const ResetPeriod(this.label);
}

class HabitsData {
  final String id;
  final String title;
  final String description;
  final HabitType type;
  final ChallengeDifficulty difficulty;
  final ResetPeriod resetPeriod;
  final int positiveCount;
  final int negativeCount;
  final int dailyRewardCount;

  const HabitsData({
    required this.id,
    required this.title,
    required this.description,
    this.type = HabitType.both,
    this.difficulty = ChallengeDifficulty.aman,
    this.resetPeriod = ResetPeriod.daily,
    this.positiveCount = 0,
    this.negativeCount = 0,
    this.dailyRewardCount = 0,
  });

  bool get allowPositive =>
      type == HabitType.positive || type == HabitType.both;
  bool get allowNegative =>
      type == HabitType.negative || type == HabitType.both;

  HabitsData copyWith({
    String? title,
    String? description,
    HabitType? type,
    ChallengeDifficulty? difficulty,
    ResetPeriod? resetPeriod,
    int? positiveCount,
    int? negativeCount,
    int? dailyRewardCount,
  }) {
    return HabitsData(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      difficulty: difficulty ?? this.difficulty,
      resetPeriod: resetPeriod ?? this.resetPeriod,
      positiveCount: positiveCount ?? this.positiveCount,
      negativeCount: negativeCount ?? this.negativeCount,
      dailyRewardCount: dailyRewardCount ?? this.dailyRewardCount,
    );
  }
}
