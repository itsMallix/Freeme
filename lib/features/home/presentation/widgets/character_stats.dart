import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/home/presentation/providers/user_stats_provider.dart';
import 'package:provider/provider.dart';

class CharacterStats extends StatelessWidget {
  const CharacterStats({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<UserStatsProvider>();

    return SizedBox(
      height: 110,
      width: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 10, left: 4),
            child: SizedBox(
              height: 96,
              width: 96,
              child: SvgPicture.asset(
                stats.characterAsset,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _StatBarRow(
                  icon: Icons.favorite_rounded,
                  color: AppColors.negativeFieryRose,
                  percent: stats.hpPercent,
                  valueText: '${stats.hp}/${stats.maxHp}',
                  labelText: 'Nyawa',
                ),
                const SizedBox(height: 10),
                _StatBarRow(
                  icon: Icons.star_rounded,
                  color: AppColors.primaryPastelOrange,
                  percent: stats.expPercent,
                  valueText: '${stats.exp}/${stats.expToNextLevel}',
                  labelText: 'Exp',
                ),
                const SizedBox(height: 10),
                _StatBarRow(
                  icon: Icons.diamond_rounded,
                  color: AppColors.secondaryCyanCornflower,
                  percent: stats.gem > 0 ? stats.gemPercent.clamp(0.1, 1.0) : 0,
                  valueText: '${stats.gem}',
                  labelText: 'Gem',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBarRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double percent;
  final String valueText;
  final String labelText;

  const _StatBarRow({
    required this.icon,
    required this.color,
    required this.percent,
    required this.valueText,
    required this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          icon,
          color: color,
          size: 22,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  return Container(
                    height: 10,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: AppColors.neutralWhite.withOpacity(0.18),
                    ),
                    alignment: Alignment.centerLeft,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: constraints.maxWidth * percent.clamp(0.0, 1.0),
                      height: 10,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: color,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    valueText,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  Text(
                    labelText,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
