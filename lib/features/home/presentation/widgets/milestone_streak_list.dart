import 'package:flutter/material.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/home/presentation/providers/streak_provider.dart';
import 'package:provider/provider.dart';

class BuildMilestone extends StatelessWidget {
  const BuildMilestone({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final milestones = context.watch<StreakProvider>().milestones;

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: milestones.length,
      itemBuilder: (context, index) {
        final milestone = milestones[index];
        return Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: Column(
            children: [
              Container(
                height: 95,
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                ),
                child: Opacity(
                  opacity: milestone.isUnlocked ? 1.0 : 0.75,
                  child: Image.asset(
                    milestone.imagePath,
                  ),
                ),
              ),
              Text(
                milestone.title,
                style: AppTypography.subtitle3.copyWith(
                  color: milestone.isUnlocked
                      ? AppColors.primaryPastelOrange
                      : AppColors.neutralWhite,
                ),
              ),
              Text(
                milestone.description,
                style: AppTypography.caption.copyWith(
                  color: AppColors.neutralMetallicSilver,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
