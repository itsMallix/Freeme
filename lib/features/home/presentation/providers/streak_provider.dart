import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:freeme/features/home/data/models/milestone_streak_model.dart';
import 'package:freeme/features/home/presentation/providers/user_stats_provider.dart';

enum StreakSessionStatus { active, completed, relapsed }

class StreakSession {
  final String id;
  final StreakSessionStatus status;
  final int targetDays;
  final String note;
  final DateTime startedAt;
  final DateTime? endedAt;
  final int durationSeconds;
  final int rewardExp;
  final int rewardCoin;
  final String? badgeAsset;

  const StreakSession({
    required this.id,
    required this.status,
    required this.targetDays,
    required this.note,
    required this.startedAt,
    this.endedAt,
    required this.durationSeconds,
    this.rewardExp = 0,
    this.rewardCoin = 0,
    this.badgeAsset,
  });
}

class StreakProvider extends ChangeNotifier {
  static const int relapseHpPenalty = 25;

  Timer? _ticker;
  DateTime _now = DateTime.now();
  StreakSession? _activeSession;
  final List<StreakSession> _history = [];
  int _longestStreakSeconds = 0;
  int _totalRelapses = 0;
  StreakSession? _pendingCompletedSession;
  UserStatsProvider? _statsProvider;

  final List<MilestoneStreak> _milestones = const [
    MilestoneStreak(
      id: 'warrior',
      unlockedImagePath: 'assets/images/component/badge/badge_1.png',
      title: 'Warrior',
      requiredDays: 3,
      rewardCoin: 20,
      rewardGem: 1,
    ),
    MilestoneStreak(
      id: 'prodigy',
      unlockedImagePath: 'assets/images/component/badge/badge_2.png',
      title: 'Prodigy',
      requiredDays: 7,
      rewardCoin: 50,
      rewardGem: 2,
    ),
    MilestoneStreak(
      id: 'virtuoso',
      unlockedImagePath: 'assets/images/component/badge/badge_3.png',
      title: 'Virtuoso',
      requiredDays: 30,
      rewardCoin: 150,
      rewardGem: 5,
    ),
    MilestoneStreak(
      id: 'supreme',
      unlockedImagePath: 'assets/images/component/badge/badge_4.png',
      title: 'Supreme',
      requiredDays: 90,
      rewardCoin: 300,
      rewardGem: 10,
    ),
    MilestoneStreak(
      id: 'godlike',
      unlockedImagePath: 'assets/images/component/badge/badge_5.png',
      title: 'Godlike',
      requiredDays: 120,
      rewardCoin: 500,
      rewardGem: 15,
    ),
    MilestoneStreak(
      id: 'ascendant',
      unlockedImagePath: 'assets/images/component/badge/badge_6.png',
      title: 'Ascendant',
      requiredDays: 365,
      rewardCoin: 1000,
      rewardGem: 30,
    ),
  ].toList();

  StreakProvider() {
    _startTicker();
  }

  void attachStatsProvider(UserStatsProvider statsProvider) {
    _statsProvider = statsProvider;
  }

  StreakSession? get activeSession => _activeSession;
  bool get isGoalActive => _activeSession != null;
  List<StreakSession> get history => List.unmodifiable(_history);
  List<MilestoneStreak> get milestones => List.unmodifiable(_milestones);
  int get totalRelapses => _totalRelapses;
  StreakSession? get pendingCompletedSession => _pendingCompletedSession;

  Duration get elapsedDuration {
    if (_activeSession == null) return Duration.zero;
    final diff = _now.difference(_activeSession!.startedAt);
    return diff.isNegative ? Duration.zero : diff;
  }

  /// Counts calendar days elapsed since the active session started,
  /// incrementing automatically at local midnight (00:00).
  int get currentStreakDays {
    if (_activeSession == null) return 0;
    final startDay = DateTime(
      _activeSession!.startedAt.year,
      _activeSession!.startedAt.month,
      _activeSession!.startedAt.day,
    );
    final today = DateTime(_now.year, _now.month, _now.day);
    return math.max(0, today.difference(startDay).inDays);
  }

  /// Wall-clock 24-hour progress (00:00:00 -> 23:59:59) when a goal is active.
  double get dailyProgressPercent {
    if (_activeSession == null) return 0.0;
    final secondsElapsedToday =
        (_now.hour * 3600) + (_now.minute * 60) + _now.second;
    return (secondsElapsedToday / 86400.0).clamp(0.0, 1.0);
  }

  int get effectiveLongestStreakSeconds =>
      math.max(_longestStreakSeconds, elapsedDuration.inSeconds);

  String get formattedElapsedTime {
    final d = elapsedDuration;
    final days = d.inDays;
    final hours = d.inHours % 24;
    final minutes = d.inMinutes % 60;
    final seconds = d.inSeconds % 60;
    return '$days Hari $hours Jam $minutes Menit $seconds Detik';
  }

  String get formattedLongestStreak {
    final totalSeconds = effectiveLongestStreakSeconds;
    final days = totalSeconds ~/ 86400;
    final hours = (totalSeconds % 86400) ~/ 3600;
    return '$days Hari $hours Jam';
  }

  void startGoal({
    required int targetDays,
    required String note,
  }) {
    _now = DateTime.now();
    _activeSession = StreakSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      status: StreakSessionStatus.active,
      targetDays: targetDays,
      note: note.trim().isEmpty
          ? 'Memulai perjalanan baru tanpa PMO!'
          : note.trim(),
      startedAt: _now,
      durationSeconds: 0,
    );
    notifyListeners();
  }

  PenaltyResult? relapse() {
    if (_activeSession == null) return null;

    final endedAt = DateTime.now();
    final durationSecs =
        math.max(0, endedAt.difference(_activeSession!.startedAt).inSeconds);

    if (durationSecs > _longestStreakSeconds) {
      _longestStreakSeconds = durationSecs;
    }

    final closedSession = StreakSession(
      id: _activeSession!.id,
      status: StreakSessionStatus.relapsed,
      targetDays: _activeSession!.targetDays,
      note: _activeSession!.note,
      startedAt: _activeSession!.startedAt,
      endedAt: endedAt,
      durationSeconds: durationSecs,
      rewardExp: 0,
      rewardCoin: 0,
      badgeAsset: _highestUnlockedBadgeAsset,
    );

    _history.insert(0, closedSession);
    _totalRelapses += 1;
    _activeSession = null;

    final penaltyResult = _statsProvider?.applyHpPenalty(relapseHpPenalty);
    notifyListeners();
    return penaltyResult;
  }

  void clearPendingCompletedSession() {
    if (_pendingCompletedSession == null) return;
    _pendingCompletedSession = null;
    notifyListeners();
  }

  String? get _highestUnlockedBadgeAsset {
    for (int i = _milestones.length - 1; i >= 0; i--) {
      if (_milestones[i].isUnlocked) {
        return _milestones[i].unlockedImagePath;
      }
    }
    return null;
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      _now = DateTime.now();
      if (_activeSession != null) {
        _checkMilestonesAndCompletion();
        notifyListeners();
      }
    });
  }

  void _checkMilestonesAndCompletion() {
    if (_activeSession == null) return;

    final days = currentStreakDays;

    for (int i = 0; i < _milestones.length; i++) {
      final milestone = _milestones[i];
      if (!milestone.isUnlocked && days >= milestone.requiredDays) {
        _milestones[i] = milestone.copyWith(isUnlocked: true);
        _statsProvider?.addReward(
          exp: milestone.requiredDays * 5,
          coin: milestone.rewardCoin,
          gem: milestone.rewardGem,
        );
      }
    }

    if (days >= _activeSession!.targetDays) {
      final endedAt = _now;
      final durationSecs =
          math.max(0, endedAt.difference(_activeSession!.startedAt).inSeconds);
      if (durationSecs > _longestStreakSeconds) {
        _longestStreakSeconds = durationSecs;
      }

      final bonusExp = _activeSession!.targetDays * 10;
      final bonusCoin = _activeSession!.targetDays * 5;
      final bonusGem = math.max(1, _activeSession!.targetDays ~/ 7);

      _statsProvider?.addReward(
        exp: bonusExp,
        coin: bonusCoin,
        gem: bonusGem,
      );

      final completedSession = StreakSession(
        id: _activeSession!.id,
        status: StreakSessionStatus.completed,
        targetDays: _activeSession!.targetDays,
        note: _activeSession!.note,
        startedAt: _activeSession!.startedAt,
        endedAt: endedAt,
        durationSeconds: durationSecs,
        rewardExp: bonusExp,
        rewardCoin: bonusCoin,
        badgeAsset: _highestUnlockedBadgeAsset ??
            'assets/images/component/badge/badge_1.png',
      );

      _history.insert(0, completedSession);
      _pendingCompletedSession = completedSession;
      _activeSession = null;
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}
