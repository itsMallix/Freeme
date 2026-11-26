import 'package:flutter/material.dart';
import 'package:freeme/features/challenge/data/models/habits_model.dart';
import 'package:freeme/features/challenge/data/models/routine_model.dart';
import 'package:freeme/features/home/presentation/providers/user_stats_provider.dart';

class HabitActionFeedback {
  final String message;
  final bool isPositive;
  final bool leveledUp;
  final bool exhausted;

  const HabitActionFeedback({
    required this.message,
    required this.isPositive,
    this.leveledUp = false,
    this.exhausted = false,
  });
}

class ChallengeProvider extends ChangeNotifier {
  static const int maxDailyRewardPerHabit = 5;

  final List<HabitsData> _habits = [
    const HabitsData(
      id: 'h1',
      title: 'Olahraga Teratur',
      description:
          'Luangkan waktu minimal 15-30 menit untuk olahraga agar tubuh bugar dan pikiran lebih fokus.',
      type: HabitType.positive,
      difficulty: ChallengeDifficulty.lumayan,
      resetPeriod: ResetPeriod.daily,
    ),
    const HabitsData(
      id: 'h2',
      title: 'Kurangi Scroll Medsos',
      description:
          'Hindari konten pemicu di media sosial dan alihkan waktu ke aktivitas yang lebih produktif.',
      type: HabitType.both,
      difficulty: ChallengeDifficulty.susah,
      resetPeriod: ResetPeriod.daily,
    ),
    const HabitsData(
      id: 'h3',
      title: 'Tidur Tepat Waktu',
      description:
          'Salah satu pemicu relapse adalah rasa sendiri di malam hari, kurangi begadang.',
      type: HabitType.both,
      difficulty: ChallengeDifficulty.lumayan,
      resetPeriod: ResetPeriod.daily,
    ),
    const HabitsData(
      id: 'h4',
      title: 'Baca Buku',
      description:
          'Baca minimal 10 halaman buku setiap hari untuk membangun kebiasaan baru yang bermanfaat.',
      type: HabitType.positive,
      difficulty: ChallengeDifficulty.aman,
      resetPeriod: ResetPeriod.daily,
    ),
    const HabitsData(
      id: 'h5',
      title: 'Lakukan Journaling',
      description:
          'Catat hal yang dilalui hari ini untuk mengevaluasi pemicu dan progres pemulihan.',
      type: HabitType.positive,
      difficulty: ChallengeDifficulty.aman,
      resetPeriod: ResetPeriod.daily,
    ),
  ];

  final List<RoutineData> _routines = [
    const RoutineData(
      id: 'r1',
      title: 'Workout Pagi',
      description:
          'Olahraga ringan di rumah untuk menjaga energi dan mengurangi stres.',
      difficulty: ChallengeDifficulty.lumayan,
      schedule: ResetPeriod.daily,
      checklist: [
        RoutineChecklistItem(id: 'r1_1', label: 'Pemanasan 5 menit'),
        RoutineChecklistItem(id: 'r1_2', label: 'Push-up 15x'),
        RoutineChecklistItem(id: 'r1_3', label: 'Plank 1 menit'),
      ],
    ),
    const RoutineData(
      id: 'r2',
      title: 'Ibadah & Refleksi',
      description:
          'Menjaga ketenangan hati dan mendekatkan diri untuk memperkuat komitmen.',
      difficulty: ChallengeDifficulty.susah,
      schedule: ResetPeriod.daily,
      checklist: [
        RoutineChecklistItem(id: 'r2_1', label: 'Ibadah tepat waktu'),
        RoutineChecklistItem(id: 'r2_2', label: 'Doa & refleksi malam'),
      ],
    ),
    const RoutineData(
      id: 'r3',
      title: 'Mengatur Pola Makan',
      description:
          'Konsumsi makanan bergizi, perbanyak air putih, dan kurangi gula berlebih.',
      difficulty: ChallengeDifficulty.aman,
      schedule: ResetPeriod.daily,
      checklist: [
        RoutineChecklistItem(id: 'r3_1', label: 'Minum 8 gelas air'),
        RoutineChecklistItem(id: 'r3_2', label: 'Makan sayur/buah'),
      ],
    ),
  ];

  List<HabitsData> get habits => List.unmodifiable(_habits);
  List<RoutineData> get routines => List.unmodifiable(_routines);

  void addHabit({
    required String title,
    required String description,
    required HabitType type,
    required ChallengeDifficulty difficulty,
    required ResetPeriod resetPeriod,
  }) {
    _habits.insert(
      0,
      HabitsData(
        id: 'h_${DateTime.now().millisecondsSinceEpoch}',
        title: title.trim(),
        description: description.trim().isEmpty
            ? 'Tetap konsisten menjalankan kebiasaan ini.'
            : description.trim(),
        type: type,
        difficulty: difficulty,
        resetPeriod: resetPeriod,
      ),
    );
    notifyListeners();
  }

  HabitActionFeedback? logHabitPositive(
    String habitId,
    UserStatsProvider stats,
  ) {
    final index = _habits.indexWhere((h) => h.id == habitId);
    if (index == -1) return null;

    final habit = _habits[index];
    if (!habit.allowPositive) return null;

    final withinSoftCap = habit.dailyRewardCount < maxDailyRewardPerHabit;
    _habits[index] = habit.copyWith(
      positiveCount: habit.positiveCount + 1,
      dailyRewardCount:
          withinSoftCap ? habit.dailyRewardCount + 1 : habit.dailyRewardCount,
    );
    notifyListeners();

    stats.incrementPositiveHabits();

    if (!withinSoftCap) {
      return const HabitActionFeedback(
        message: 'Tercatat! Batas reward harian habit ini (5x) sudah tercapai.',
        isPositive: true,
      );
    }

    final reward = stats.addReward(
      exp: habit.difficulty.rewardExp,
      coin: habit.difficulty.rewardCoin,
    );

    final baseMsg =
        '+${reward.expGained} EXP, +${reward.coinGained} Coin dari "${habit.title}"';
    return HabitActionFeedback(
      message: reward.leveledUp
          ? '$baseMsg — Level Up ke Level ${reward.newLevel}!'
          : baseMsg,
      isPositive: true,
      leveledUp: reward.leveledUp,
    );
  }

  HabitActionFeedback? logHabitNegative(
    String habitId,
    UserStatsProvider stats,
  ) {
    final index = _habits.indexWhere((h) => h.id == habitId);
    if (index == -1) return null;

    final habit = _habits[index];
    if (!habit.allowNegative) return null;

    _habits[index] = habit.copyWith(
      negativeCount: habit.negativeCount + 1,
    );
    notifyListeners();

    final penalty = stats.applyHpPenalty(habit.difficulty.hpPenalty);
    if (penalty.exhausted) {
      final extra = penalty.coinLost > 0
          ? 'Kehilangan ${penalty.coinLost} Coin.'
          : (penalty.levelDropped ? 'Turun 1 Level.' : '');
      return HabitActionFeedback(
        message:
            'Karakter Kelelahan! HP pulih ke 100 (Streak aman). $extra'.trim(),
        isPositive: false,
        exhausted: true,
      );
    }

    return HabitActionFeedback(
      message: '-${penalty.hpLost} HP dari "${habit.title}". Tetap semangat!',
      isPositive: false,
    );
  }

  void addRoutine({
    required String title,
    required String description,
    required List<String> checklistLabels,
    required ChallengeDifficulty difficulty,
    required ResetPeriod schedule,
  }) {
    final nowId = DateTime.now().millisecondsSinceEpoch;
    final items = checklistLabels
        .where((l) => l.trim().isNotEmpty)
        .toList()
        .asMap()
        .entries
        .map(
          (entry) => RoutineChecklistItem(
            id: 'r_${nowId}_${entry.key}',
            label: entry.value.trim(),
          ),
        )
        .toList();

    _routines.insert(
      0,
      RoutineData(
        id: 'r_$nowId',
        title: title.trim(),
        description: description.trim().isEmpty
            ? 'Selesaikan rutinitas ini sesuai jadwal.'
            : description.trim(),
        difficulty: difficulty,
        schedule: schedule,
        checklist: items,
      ),
    );
    notifyListeners();
  }

  /// Toggling a routine grants EXP & Coin when completed.
  /// Per spec: NO HP penalty on Routines even when unchecked/missed.
  HabitActionFeedback? toggleRoutineComplete(
    String routineId,
    UserStatsProvider stats,
  ) {
    final index = _routines.indexWhere((r) => r.id == routineId);
    if (index == -1) return null;

    final routine = _routines[index];
    final nextCompleted = !routine.isCompleted;
    final updatedChecklist = routine.checklist
        .map((item) => item.copyWith(isDone: nextCompleted))
        .toList();

    final shouldAward = nextCompleted && !routine.rewardClaimed;
    _routines[index] = routine.copyWith(
      isCompleted: nextCompleted,
      checklist: updatedChecklist,
      rewardClaimed: routine.rewardClaimed || shouldAward,
    );
    notifyListeners();

    if (shouldAward) {
      stats.incrementRoutinesCompleted();
      final reward = stats.addReward(
        exp: routine.difficulty.rewardExp,
        coin: routine.difficulty.rewardCoin,
      );
      final baseMsg =
          'Rutinitas selesai! +${reward.expGained} EXP, +${reward.coinGained} Coin';
      return HabitActionFeedback(
        message: reward.leveledUp
            ? '$baseMsg — Level Up ke Level ${reward.newLevel}!'
            : baseMsg,
        isPositive: true,
        leveledUp: reward.leveledUp,
      );
    }

    return null;
  }

  HabitActionFeedback? toggleRoutineChecklistItem(
    String routineId,
    String itemId,
    UserStatsProvider stats,
  ) {
    final index = _routines.indexWhere((r) => r.id == routineId);
    if (index == -1) return null;

    final routine = _routines[index];
    final updatedChecklist = routine.checklist
        .map(
          (item) =>
              item.id == itemId ? item.copyWith(isDone: !item.isDone) : item,
        )
        .toList();

    final allDone = updatedChecklist.isNotEmpty &&
        updatedChecklist.every((item) => item.isDone);
    final shouldAward = allDone && !routine.rewardClaimed;

    _routines[index] = routine.copyWith(
      checklist: updatedChecklist,
      isCompleted: allDone,
      rewardClaimed: routine.rewardClaimed || shouldAward,
    );
    notifyListeners();

    if (shouldAward) {
      stats.incrementRoutinesCompleted();
      final reward = stats.addReward(
        exp: routine.difficulty.rewardExp,
        coin: routine.difficulty.rewardCoin,
      );
      final baseMsg =
          'Semua checklist selesai! +${reward.expGained} EXP, +${reward.coinGained} Coin';
      return HabitActionFeedback(
        message: reward.leveledUp
            ? '$baseMsg — Level Up ke Level ${reward.newLevel}!'
            : baseMsg,
        isPositive: true,
        leveledUp: reward.leveledUp,
      );
    }

    return null;
  }
}
