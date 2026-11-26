import 'package:flutter/material.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/challenge/data/models/routine_model.dart';
import 'package:freeme/features/challenge/presentation/providers/challenge_provider.dart';
import 'package:freeme/features/home/presentation/providers/user_stats_provider.dart';
import 'package:provider/provider.dart';

class BuildRoutineChallenge extends StatelessWidget {
  const BuildRoutineChallenge({
    super.key,
  });

  void _showFeedback(BuildContext context, HabitActionFeedback? feedback) {
    if (feedback == null) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          backgroundColor: AppColors.secondaryGrapePurple,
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

  void _showChecklistSheet(BuildContext context, String routineId) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.primaryDarkPurple,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return Consumer<ChallengeProvider>(
          builder: (_, challenge, __) {
            final routine = challenge.routines.firstWhere(
              (r) => r.id == routineId,
              orElse: () => const RoutineData(
                id: '',
                title: '',
                description: '',
              ),
            );
            if (routine.id.isEmpty) return const SizedBox.shrink();

            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    routine.title,
                    style: AppTypography.heading2.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Checklist (${routine.completedCount}/${routine.totalCount}) • +${routine.difficulty.rewardExp} EXP, +${routine.difficulty.rewardCoin} Coin',
                    style: AppTypography.caption.copyWith(
                      color: AppColors.primaryPastelOrange,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (routine.checklist.isEmpty)
                    Text(
                      'Tidak ada sub-checklist. Gunakan checkbox di kartu untuk menyelesaikan rutinitas.',
                      style: AppTypography.bodyText2.copyWith(
                        color: AppColors.neutralMetallicSilver,
                      ),
                    )
                  else
                    ...routine.checklist.map(
                      (item) => CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        activeColor: AppColors.secondaryAztecGold,
                        checkColor: AppColors.neutralWhite,
                        title: Text(
                          item.label,
                          style: AppTypography.bodyText2.copyWith(
                            color: AppColors.neutralWhite,
                            decoration: item.isDone
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        value: item.isDone,
                        onChanged: (_) {
                          final feedback = context
                              .read<ChallengeProvider>()
                              .toggleRoutineChecklistItem(
                                routine.id,
                                item.id,
                                context.read<UserStatsProvider>(),
                              );
                          _showFeedback(context, feedback);
                        },
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final routineData = context.watch<ChallengeProvider>().routines;

    if (routineData.isEmpty) {
      return Center(
        child: Text(
          'Belum ada rutinitas. Tekan tombol + untuk menambahkan!',
          style: AppTypography.bodyText2.copyWith(
            color: AppColors.neutralMetallicSilver,
          ),
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 15.0, bottom: 80.0),
      itemCount: routineData.length,
      itemBuilder: (context, index) {
        final routine = routineData[index];

        return Container(
          constraints: const BoxConstraints(minHeight: 120),
          margin: const EdgeInsets.symmetric(vertical: 6.0),
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(
              color: routine.isCompleted
                  ? AppColors.secondaryUfoGreen
                  : AppColors.secondaryGrapePurple,
            ),
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 58,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.horizontal(
                      left: Radius.circular(9.0),
                    ),
                    color: routine.isCompleted
                        ? AppColors.secondaryUfoGreen
                        : AppColors.secondaryRajah,
                  ),
                  child: Transform.scale(
                    scale: 1.5,
                    child: Checkbox(
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(2.0),
                        ),
                        side: BorderSide(
                          color: Colors.white,
                          width: 1.0,
                        ),
                      ),
                      checkColor: AppColors.neutralWhite,
                      fillColor: MaterialStateProperty.all(
                        routine.isCompleted
                            ? AppColors.primaryDarkPurple
                            : AppColors.secondaryAztecGold,
                      ),
                      value: routine.isCompleted,
                      onChanged: (_) {
                        final feedback = context
                            .read<ChallengeProvider>()
                            .toggleRoutineComplete(
                              routine.id,
                              context.read<UserStatsProvider>(),
                            );
                        _showFeedback(context, feedback);
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () => _showChecklistSheet(context, routine.id),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            routine.title,
                            style: AppTypography.subtitle2.copyWith(
                              color: AppColors.neutralWhite,
                              decoration: routine.isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            routine.description,
                            style: AppTypography.caption.copyWith(
                              color: AppColors.neutralWhite.withOpacity(0.85),
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${routine.difficulty.label} • ${routine.schedule.label}${routine.checklist.isNotEmpty ? ' • Tap checklist' : ''}',
                            style: AppTypography.caption.copyWith(
                              color: AppColors.primaryPastelOrange,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  width: 58,
                  padding: const EdgeInsets.symmetric(
                    vertical: 20.0,
                    horizontal: 10.0,
                  ),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.horizontal(
                      right: Radius.circular(9.0),
                    ),
                    color: AppColors.primaryDarkPurple,
                  ),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 6,
                        horizontal: 8,
                      ),
                      decoration: BoxDecoration(
                        color: routine.isCompleted
                            ? AppColors.secondaryUfoGreen
                            : AppColors.secondaryRajah,
                        borderRadius: BorderRadius.circular(6.0),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${routine.completedCount}',
                            style: AppTypography.subtitle2.copyWith(
                              color: AppColors.neutralWhite,
                            ),
                          ),
                          const SizedBox(
                            width: 18,
                            child: Divider(
                              thickness: 2,
                              height: 4,
                              color: AppColors.neutralWhite,
                            ),
                          ),
                          Text(
                            '${routine.totalCount}',
                            style: AppTypography.subtitle2.copyWith(
                              color: AppColors.neutralWhite,
                            ),
                          ),
                        ],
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
