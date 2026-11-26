class MilestoneStreak {
  final String id;
  final String unlockedImagePath;
  final String lockedImagePath;
  final String title;
  final int requiredDays;
  final int rewardCoin;
  final int rewardGem;
  final bool isUnlocked;

  const MilestoneStreak({
    required this.id,
    required this.unlockedImagePath,
    this.lockedImagePath = 'assets/images/component/badge/badge_0.png',
    required this.title,
    required this.requiredDays,
    required this.rewardCoin,
    required this.rewardGem,
    this.isUnlocked = false,
  });

  String get imagePath => isUnlocked ? unlockedImagePath : lockedImagePath;
  String get description => '$requiredDays Hari Streak';

  MilestoneStreak copyWith({bool? isUnlocked}) {
    return MilestoneStreak(
      id: id,
      unlockedImagePath: unlockedImagePath,
      lockedImagePath: lockedImagePath,
      title: title,
      requiredDays: requiredDays,
      rewardCoin: rewardCoin,
      rewardGem: rewardGem,
      isUnlocked: isUnlocked ?? this.isUnlocked,
    );
  }
}
