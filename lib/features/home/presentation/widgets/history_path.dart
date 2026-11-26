import 'package:flutter/material.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/home/presentation/providers/streak_provider.dart';
import 'package:provider/provider.dart';

class BuildHistory extends StatelessWidget {
  final StreakSession? session;

  const BuildHistory({
    super.key,
    this.session,
  });

  String _formatDateTime(DateTime dt) {
    final d = dt.day.toString().padLeft(2, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final y = dt.year.toString();
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    return '$d-$m-$y | $hh:$mm';
  }

  @override
  Widget build(BuildContext context) {
    final history = context.watch<StreakProvider>().history;
    final targetSession = session ?? (history.isNotEmpty ? history.first : null);

    if (targetSession == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(
            color: AppColors.primaryElectricIndigo.withOpacity(0.6),
          ),
        ),
        child: Column(
          children: [
            const Icon(
              Icons.history_rounded,
              color: AppColors.neutralMetallicSilver,
              size: 36,
            ),
            const SizedBox(height: 8),
            Text(
              'Belum ada riwayat perjalanan',
              style: AppTypography.subtitle3.copyWith(
                color: AppColors.neutralWhite,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Mulai Set Goals untuk mencatat perjalanan pertamamu.',
              style: AppTypography.caption.copyWith(
                color: AppColors.neutralMetallicSilver,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    final isCompleted = targetSession.status == StreakSessionStatus.completed;
    final statusColor = isCompleted
        ? AppColors.secondaryUfoGreen
        : AppColors.negativeFieryRose;
    final statusLabel = isCompleted ? 'Berhasil' : 'Relapse';

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(
          color: AppColors.primaryElectricIndigo,
        ),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.track_changes_rounded,
                          color: statusColor,
                          size: 20,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${targetSession.targetDays} Hari',
                          style: AppTypography.subtitle3.copyWith(
                            color: AppColors.neutralWhite,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.18),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: statusColor),
                          ),
                          child: Text(
                            statusLabel,
                            style: AppTypography.caption.copyWith(
                              color: statusColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.access_time_filled_rounded,
                          color: AppColors.negativeFieryRose,
                          size: 20,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _formatDateTime(targetSession.startedAt),
                                style: AppTypography.caption.copyWith(
                                  color: AppColors.neutralWhite,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (targetSession.endedAt != null)
                                Text(
                                  _formatDateTime(targetSession.endedAt!),
                                  style: AppTypography.caption.copyWith(
                                    color: AppColors.neutralMetallicSilver,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.note_rounded,
                          color: AppColors.primaryPastelOrange,
                          size: 20,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            targetSession.note,
                            style: AppTypography.caption.copyWith(
                              color: AppColors.neutralWhite,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: 100,
              alignment: Alignment.center,
              padding: const EdgeInsets.all(10.0),
              decoration: BoxDecoration(
                color: AppColors.primaryElectricIndigo.withOpacity(0.2),
                borderRadius: const BorderRadius.horizontal(
                  right: Radius.circular(10.0),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 24,
                    width: 64,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.primaryElectricIndigo,
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Text(
                      "Hadiah",
                      style: AppTypography.caption.copyWith(
                        color: AppColors.neutralWhite,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: AppColors.primaryPastelOrange,
                        size: 18,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${targetSession.rewardExp}',
                        style: AppTypography.subtitle3.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: Image.asset(
                      targetSession.badgeAsset ??
                          'assets/images/component/badge/badge_0.png',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
