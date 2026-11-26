import 'package:flutter/material.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/challenge/presentation/providers/challenge_provider.dart';
import 'package:freeme/features/home/presentation/providers/user_stats_provider.dart';
import 'package:provider/provider.dart';

class BuildHabitsChallenge extends StatelessWidget {
  const BuildHabitsChallenge({
    super.key,
  });

  void _showFeedback(BuildContext context, HabitActionFeedback? feedback) {
    if (feedback == null) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          backgroundColor: feedback.isPositive
              ? AppColors.secondaryGrapePurple
              : AppColors.negativeFieryRose,
          content: Text(
            feedback.message,
            style: AppTypography.caption.copyWith(
              color: AppColors.neutralWhite,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final habitsData = context.watch<ChallengeProvider>().habits;

    if (habitsData.isEmpty) {
      return Center(
        child: Text(
          'Belum ada habits. Tekan tombol + untuk menambahkan!',
          style: AppTypography.bodyText2.copyWith(
            color: AppColors.neutralMetallicSilver,
          ),
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 15.0, bottom: 80.0),
      itemCount: habitsData.length,
      itemBuilder: (context, index) {
        final habit = habitsData[index];

        return Container(
          constraints: const BoxConstraints(minHeight: 120),
          margin: const EdgeInsets.symmetric(vertical: 6.0),
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.secondaryGrapePurple,
            ),
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                InkWell(
                  onTap: habit.allowNegative
                      ? () {
                          final feedback = context
                              .read<ChallengeProvider>()
                              .logHabitNegative(
                                habit.id,
                                context.read<UserStatsProvider>(),
                              );
                          _showFeedback(context, feedback);
                        }
                      : null,
                  borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(10.0),
                  ),
                  child: Opacity(
                    opacity: habit.allowNegative ? 1.0 : 0.25,
                    child: Container(
                      width: 58,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.horizontal(
                          left: Radius.circular(9.0),
                        ),
                        gradient: AppColors.gradientAwesomePurple,
                      ),
                      child: const Icon(
                        Icons.remove_circle_outlined,
                        size: 38,
                        color: AppColors.primaryDarkPurple,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          habit.title,
                          style: AppTypography.subtitle2.copyWith(
                            color: AppColors.neutralWhite,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          habit.description,
                          style: AppTypography.caption.copyWith(
                            color: AppColors.neutralWhite.withOpacity(0.85),
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            _InfoTag(
                              label: habit.difficulty.label,
                              color: AppColors.primaryPastelOrange,
                            ),
                            _InfoTag(
                              label: habit.resetPeriod.label,
                              color: AppColors.tertiaryPaleViolet,
                            ),
                            if (habit.allowPositive)
                              _InfoTag(
                                label: '+${habit.positiveCount}',
                                color: AppColors.secondaryUfoGreen,
                              ),
                            if (habit.allowNegative)
                              _InfoTag(
                                label: '-${habit.negativeCount}',
                                color: AppColors.negativeFieryRose,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: habit.allowPositive
                      ? () {
                          final feedback = context
                              .read<ChallengeProvider>()
                              .logHabitPositive(
                                habit.id,
                                context.read<UserStatsProvider>(),
                              );
                          _showFeedback(context, feedback);
                        }
                      : null,
                  borderRadius: const BorderRadius.horizontal(
                    right: Radius.circular(10.0),
                  ),
                  child: Opacity(
                    opacity: habit.allowPositive ? 1.0 : 0.25,
                    child: Container(
                      width: 58,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.horizontal(
                          right: Radius.circular(9.0),
                        ),
                        gradient: AppColors.gradientTurquoiseGreen,
                      ),
                      child: const Icon(
                        Icons.add_circle_rounded,
                        size: 38,
                        color: AppColors.primaryDarkPurple,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _InfoTag extends StatelessWidget {
  final String label;
  final Color color;

  const _InfoTag({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.6)),
      ),
      child: Text(
        label,
        style: AppTypography.caption.copyWith(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
