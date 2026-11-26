import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/diagnose/presentation/providers/diagnose_provider.dart';
import 'package:freeme/features/home/presentation/providers/streak_provider.dart';
import 'package:freeme/features/home/presentation/providers/user_stats_provider.dart';
import 'package:provider/provider.dart';

class SetGoalsDialog extends StatefulWidget {
  const SetGoalsDialog({super.key});

  @override
  State<SetGoalsDialog> createState() => _SetGoalsDialogState();
}

class _SetGoalsDialogState extends State<SetGoalsDialog> {
  late final TextEditingController _daysController;
  final TextEditingController _noteController = TextEditingController();
  String? _errorText;

  @override
  void initState() {
    super.initState();
    final recommended = context.read<DiagnoseProvider>().recommendedGoalDays;
    _daysController = TextEditingController(text: recommended.toString());
  }

  @override
  void dispose() {
    _daysController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _submit() {
    final parsed = int.tryParse(_daysController.text.trim());
    if (parsed == null || parsed <= 0 || parsed > 3650) {
      setState(() {
        _errorText = 'Masukkan target hari yang valid (1 - 3650).';
      });
      return;
    }

    context.read<StreakProvider>().startGoal(
          targetDays: parsed,
          note: _noteController.text,
        );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final characterAsset = context.read<UserStatsProvider>().characterAsset;
    final recommendedDays =
        context.read<DiagnoseProvider>().recommendedGoalDays;

    return AlertDialog(
      backgroundColor: AppColors.secondaryGrapePurple,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      contentPadding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Stack(
                  children: [
                    Positioned(
                      bottom: 1,
                      child: Container(
                        height: 40,
                        width: 50,
                        decoration: BoxDecoration(
                          gradient: AppColors.gradientCrayolaBlue,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 50,
                      width: 50,
                      child: SvgPicture.asset(characterAsset),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.close_rounded,
                    color: AppColors.neutralWhite,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              "Tetapkan Tujuan Perjalanan Tanpa PMO!",
              style: AppTypography.subtitle3.copyWith(
                color: AppColors.neutralWhite,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Rekomendasi target awalmu: $recommendedDays Hari. Mari kita lawan!",
              style: AppTypography.caption.copyWith(
                color: AppColors.neutralMetallicSilver,
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _daysController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (_) {
                if (_errorText != null) {
                  setState(() => _errorText = null);
                }
              },
              style: AppTypography.bodyText1
                  .copyWith(color: AppColors.neutralWhite),
              cursorColor: AppColors.neutralWhite,
              decoration: InputDecoration(
                errorText: _errorText,
                errorStyle: AppTypography.caption.copyWith(
                  color: AppColors.primaryPastelOrange,
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColors.neutralWhite,
                  ),
                ),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColors.neutralWhite.withOpacity(0.5),
                  ),
                ),
                hintText: "Set Goals (Hari)",
                hintStyle: AppTypography.bodyText1.copyWith(
                  color: AppColors.neutralMetallicSilver,
                ),
                suffixIcon: const Icon(
                  Icons.radar,
                  color: AppColors.neutralMetallicSilver,
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _noteController,
              style: AppTypography.bodyText1
                  .copyWith(color: AppColors.neutralWhite),
              cursorColor: AppColors.neutralWhite,
              decoration: InputDecoration(
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColors.neutralWhite,
                  ),
                ),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColors.neutralWhite.withOpacity(0.5),
                  ),
                ),
                hintText: "Catatan Petualangan",
                hintStyle: AppTypography.bodyText1.copyWith(
                  color: AppColors.neutralMetallicSilver,
                ),
                suffixIcon: const Icon(
                  Icons.edit_square,
                  color: AppColors.neutralMetallicSilver,
                ),
              ),
            ),
            const SizedBox(height: 22),
            Container(
              height: 50,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: AppColors.gradientCrayolaBlue,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shadowColor: AppColors.transparent,
                  backgroundColor: AppColors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                onPressed: _submit,
                child: Text(
                  "Set Goals",
                  style: AppTypography.subtitle3.copyWith(
                    color: AppColors.neutralWhite,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
