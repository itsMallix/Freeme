import 'package:flutter/material.dart';

class RewardResult {
  final int expGained;
  final int coinGained;
  final int gemGained;
  final bool leveledUp;
  final int newLevel;

  const RewardResult({
    required this.expGained,
    required this.coinGained,
    this.gemGained = 0,
    required this.leveledUp,
    required this.newLevel,
  });
}

class PenaltyResult {
  final int hpLost;
  final bool exhausted;
  final int coinLost;
  final bool levelDropped;

  const PenaltyResult({
    required this.hpLost,
    required this.exhausted,
    this.coinLost = 0,
    this.levelDropped = false,
  });
}

class UserStatsProvider extends ChangeNotifier {
  String _displayName = 'Pejuang';
  String _characterAsset = 'assets/images/character/char_1.svg';
  int _hp = 100;
  final int _maxHp = 100;
  int _level = 1;
  int _exp = 0;
  int _expToNextLevel = 100;
  int _coin = 0;
  int _gem = 0;
  int _totalPositiveHabits = 0;
  int _totalRoutinesCompleted = 0;
  final DateTime _joinedAt = DateTime.now();

  String get displayName => _displayName;
  String get characterAsset => _characterAsset;
  int get hp => _hp;
  int get maxHp => _maxHp;
  int get level => _level;
  int get exp => _exp;
  int get expToNextLevel => _expToNextLevel;
  int get coin => _coin;
  int get gem => _gem;
  int get totalPositiveHabits => _totalPositiveHabits;
  int get totalRoutinesCompleted => _totalRoutinesCompleted;
  DateTime get joinedAt => _joinedAt;

  double get hpPercent => (_hp / _maxHp).clamp(0.0, 1.0);
  double get expPercent =>
      _expToNextLevel > 0 ? (_exp / _expToNextLevel).clamp(0.0, 1.0) : 0.0;
  double get gemPercent => ((_gem % 50) / 50.0).clamp(0.0, 1.0);

  void initializeFromDiagnose({
    required String displayName,
    required String characterAsset,
  }) {
    final trimmed = displayName.trim();
    _displayName = trimmed.isNotEmpty ? trimmed : 'Pejuang';
    _characterAsset = characterAsset;
    _hp = _maxHp;
    _level = 1;
    _exp = 0;
    _expToNextLevel = 100;
    _coin = 0;
    _gem = 0;
    notifyListeners();
  }

  RewardResult addReward({
    required int exp,
    required int coin,
    int gem = 0,
  }) {
    final previousLevel = _level;
    _exp += exp;
    _coin += coin;
    _gem += gem;

    while (_exp >= _expToNextLevel) {
      _exp -= _expToNextLevel;
      _level += 1;
      _expToNextLevel = 100 * _level;
    }

    notifyListeners();
    return RewardResult(
      expGained: exp,
      coinGained: coin,
      gemGained: gem,
      leveledUp: _level > previousLevel,
      newLevel: _level,
    );
  }

  PenaltyResult applyHpPenalty(int penalty) {
    _hp = (_hp - penalty).clamp(0, _maxHp);

    if (_hp <= 0) {
      // Healthy Game-Over Rule ("Kelelahan"):
      // Restore HP to 100 with a light penalty, WITHOUT resetting PMO streak.
      _hp = _maxHp;
      int coinLost = 0;
      bool levelDropped = false;

      if (_coin > 0) {
        coinLost = (_coin * 0.15).ceil();
        _coin = (_coin - coinLost).clamp(0, _coin);
      } else if (_level > 1) {
        _level -= 1;
        _expToNextLevel = 100 * _level;
        _exp = _exp.clamp(0, _expToNextLevel - 1);
        levelDropped = true;
      }

      notifyListeners();
      return PenaltyResult(
        hpLost: penalty,
        exhausted: true,
        coinLost: coinLost,
        levelDropped: levelDropped,
      );
    }

    notifyListeners();
    return PenaltyResult(
      hpLost: penalty,
      exhausted: false,
    );
  }

  void updateDisplayName(String displayName) {
    final trimmed = displayName.trim();
    if (trimmed.length < 3 || trimmed.length > 20) return;
    _displayName = trimmed;
    notifyListeners();
  }

  void incrementPositiveHabits() {
    _totalPositiveHabits += 1;
    notifyListeners();
  }

  void incrementRoutinesCompleted() {
    _totalRoutinesCompleted += 1;
    notifyListeners();
  }
}
