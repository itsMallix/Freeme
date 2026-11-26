import 'package:flutter/material.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/home/presentation/providers/streak_provider.dart';
import 'package:freeme/features/home/presentation/providers/user_stats_provider.dart';
import 'package:freeme/features/home/presentation/widgets/banner_objective.dart';
import 'package:freeme/features/home/presentation/widgets/character_stats.dart';
import 'package:freeme/features/home/presentation/widgets/history_path.dart';
import 'package:freeme/features/home/presentation/widgets/milestone_streak_list.dart';
import 'package:freeme/features/home/presentation/widgets/set_goals_dialog.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _showRelapseConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.secondaryGrapePurple,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          "Yakin ingin reset?",
          style: AppTypography.heading2.copyWith(
            color: AppColors.neutralWhite,
          ),
        ),
        content: Text(
          "Jangan menyerah dulu! Jika kamu relapse, sesi saat ini akan dicatat di Riwayat Perjalanan dan nyawamu akan berkurang ${StreakProvider.relapseHpPenalty} HP.",
          style: AppTypography.bodyText2.copyWith(
            color: AppColors.neutralWhite.withOpacity(0.9),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              "Batal",
              style: AppTypography.subtitle3.copyWith(
                color: AppColors.neutralMetallicSilver,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.negativeFieryRose,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              final penalty = context.read<StreakProvider>().relapse();
              Navigator.pop(dialogContext);

              if (penalty != null) {
                final msg = penalty.exhausted
                    ? 'Karakter Kelelahan! HP pulih ke 100. Tetap bangkit dan mulai lagi!'
                    : 'Sesi dicatat ke Riwayat (-${penalty.hpLost} HP). Tetap semangat!';
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(msg),
                    backgroundColor: AppColors.negativeFieryRose,
                  ),
                );
              }
            },
            child: Text(
              "Ya, Saya Relapse",
              style: AppTypography.subtitle3.copyWith(
                color: AppColors.neutralWhite,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showCompletionCelebration(
    BuildContext context,
    StreakSession completedSession,
  ) {
    context.read<StreakProvider>().clearPendingCompletedSession();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.secondaryGrapePurple,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          "Target Tercapai!",
          style: AppTypography.heading2.copyWith(
            color: AppColors.primaryPastelOrange,
          ),
        ),
        content: Text(
          "Selamat! Kamu berhasil menyelesaikan target ${completedSession.targetDays} hari tanpa PMO dan memperoleh +${completedSession.rewardExp} EXP & +${completedSession.rewardCoin} Coin!",
          style: AppTypography.bodyText2.copyWith(
            color: AppColors.neutralWhite,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              "Nanti",
              style: AppTypography.subtitle3.copyWith(
                color: AppColors.neutralMetallicSilver,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryPastelOrange,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              Navigator.pop(dialogContext);
              showDialog(
                context: context,
                builder: (_) => const SetGoalsDialog(),
              );
            },
            child: Text(
              "Set Goal Baru",
              style: AppTypography.subtitle3.copyWith(
                color: AppColors.primaryDarkPurple,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAllHistorySheet(BuildContext context) {
    final history = context.read<StreakProvider>().history;
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.primaryDarkPurple,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Semua Riwayat Perjalanan",
              style: AppTypography.heading2.copyWith(
                color: AppColors.neutralWhite,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: history.isEmpty
                  ? const Center(child: BuildHistory())
                  : ListView.separated(
                      itemCount: history.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (_, index) =>
                          BuildHistory(session: history[index]),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<UserStatsProvider>();
    final streak = context.watch<StreakProvider>();

    final completedSession = streak.pendingCompletedSession;
    if (completedSession != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          _showCompletionCelebration(context, completedSession);
        }
      });
    }

    final isGoalActive = streak.isGoalActive;
    final centerCountText = isGoalActive
        ? '${streak.currentStreakDays}/${streak.activeSession!.targetDays}'
        : '0';

    return Scaffold(
      backgroundColor: AppColors.primaryDarkPurple,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const CharacterStats(),
              Row(
                children: [
                  Text(
                    "Level ${stats.level}",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.paid_rounded,
                    color: AppColors.primaryPastelOrange,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "${stats.coin}",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.primaryPastelOrange,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRouter.homeObjective);
                },
                child: const BannerObjective(),
              ),
              const SizedBox(height: 30),
              CircularPercentIndicator(
                backgroundColor: AppColors.neutralWhite.withOpacity(0.2),
                radius: 100,
                animation: true,
                animateFromLastPercent: true,
                animationDuration: 450,
                lineWidth: 25,
                percent: streak.dailyProgressPercent,
                center: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text(
                          centerCountText,
                          style: AppTypography.heading1.copyWith(
                            fontSize: isGoalActive ? 38 : 50,
                            color: AppColors.primaryPastelOrange,
                          ),
                        ),
                      ),
                    ),
                    Text(
                      "Hari",
                      style: AppTypography.subtitle3.copyWith(
                        color: AppColors.neutralWhite,
                      ),
                    ),
                  ],
                ),
                circularStrokeCap: CircularStrokeCap.round,
                progressColor: AppColors.primaryPastelOrange,
              ),
              const SizedBox(height: 30),
              Container(
                height: 70,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusDirectional.circular(15.0),
                  border: Border.all(
                    color: AppColors.primaryElectricIndigo.withOpacity(0.5),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isGoalActive ? "Sedang Berjalan" : "Belum Dimulai",
                        style: AppTypography.subtitle1.copyWith(
                          color: AppColors.primaryPastelOrange,
                        ),
                      ),
                      Text(
                        streak.formattedElapsedTime,
                        style: AppTypography.subtitle3.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: isGoalActive
                      ? AppColors.gradientAwesomePurple
                      : AppColors.gradientCrayolaBlue,
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shadowColor: Colors.transparent,
                    backgroundColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  onPressed: () {
                    if (isGoalActive) {
                      _showRelapseConfirmation(context);
                    } else {
                      showDialog(
                        context: context,
                        builder: (_) => const SetGoalsDialog(),
                      );
                    }
                  },
                  child: Text(
                    isGoalActive ? "Relapse" : "Set Goals",
                    style: AppTypography.heading2.copyWith(
                      color: AppColors.neutralWhite,
                      fontSize: 16.0,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      height: 65,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        border: Border.all(
                          color: AppColors.primaryElectricIndigo,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Streak Terbanyak",
                            style: AppTypography.subtitle2.copyWith(
                              color: AppColors.primaryPastelOrange,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            streak.formattedLongestStreak,
                            style: AppTypography.subtitle3.copyWith(
                              color: AppColors.neutralWhite,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      height: 65,
                      padding: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        border: Border.all(
                          color: AppColors.primaryElectricIndigo,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Relapse",
                            style: AppTypography.subtitle2.copyWith(
                              color: AppColors.primaryPastelOrange,
                            ),
                          ),
                          Text(
                            "${streak.totalRelapses} Kali",
                            style: AppTypography.subtitle3.copyWith(
                              color: AppColors.neutralWhite,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    "Milestone Streak",
                    style: AppTypography.heading2
                        .copyWith(color: AppColors.neutralWhite),
                  ),
                  const Spacer(),
                  Text(
                    "${streak.milestones.where((m) => m.isUnlocked).length}/${streak.milestones.length}",
                    style: AppTypography.caption.copyWith(
                      color: AppColors.primaryPastelOrange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const SizedBox(
                height: 150,
                width: double.infinity,
                child: BuildMilestone(),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    "Riwayat Perjalanan",
                    style: AppTypography.heading2.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => _showAllHistorySheet(context),
                    child: Text(
                      "Lihat Semua",
                      style: AppTypography.caption.copyWith(
                        color: AppColors.primaryPastelOrange,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const BuildHistory(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
