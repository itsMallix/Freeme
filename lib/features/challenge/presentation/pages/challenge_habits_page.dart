import 'package:flutter/material.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/challenge/data/models/habits_model.dart';
import 'package:freeme/features/challenge/presentation/providers/challenge_provider.dart';
import 'package:provider/provider.dart';

class ChallengeHabitsPage extends StatefulWidget {
  const ChallengeHabitsPage({super.key});

  @override
  State<ChallengeHabitsPage> createState() => _ChallengeHabitsPageState();
}

class _ChallengeHabitsPageState extends State<ChallengeHabitsPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  bool _isPositive = true;
  bool _isNegative = true;
  ChallengeDifficulty _difficulty = ChallengeDifficulty.aman;
  ResetPeriod _resetPeriod = ResetPeriod.daily;

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _saveHabit() {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Judul Habits wajib diisi!')),
      );
      return;
    }

    if (!_isPositive && !_isNegative) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih minimal satu jenis habit!')),
      );
      return;
    }

    final HabitType type;
    if (_isPositive && _isNegative) {
      type = HabitType.both;
    } else if (_isPositive) {
      type = HabitType.positive;
    } else {
      type = HabitType.negative;
    }

    context.read<ChallengeProvider>().addHabit(
          title: _titleController.text,
          description: _notesController.text,
          type: type,
          difficulty: _difficulty,
          resetPeriod: _resetPeriod,
        );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.tertiaryErieBlack,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDarkPurple,
        leading: const BackButton(
          color: AppColors.neutralWhite,
        ),
        title: Text(
          "Tambah Habits",
          style: AppTypography.heading2.copyWith(
            color: AppColors.neutralWhite,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _saveHabit,
            child: Text(
              "Simpan",
              style: AppTypography.subtitle3.copyWith(
                color: AppColors.primaryPastelOrange,
              ),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 16.0),
              decoration:
                  const BoxDecoration(color: AppColors.primaryDarkPurple),
              width: double.infinity,
              child: Column(
                children: [
                  TextField(
                    controller: _titleController,
                    style: AppTypography.bodyText1.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                    cursorColor: AppColors.primaryPastelOrange,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: const Color(0xff37225A),
                      hintText: "Judul Habits",
                      hintStyle: AppTypography.bodyText1.copyWith(
                        color: AppColors.neutralMetallicSilver,
                      ),
                      border: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 160,
                    child: TextField(
                      controller: _notesController,
                      maxLines: 5,
                      style: AppTypography.bodyText1.copyWith(
                        color: AppColors.neutralWhite,
                      ),
                      cursorColor: AppColors.primaryPastelOrange,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xff37225A),
                        hintText: "Catatan",
                        hintStyle: AppTypography.bodyText1.copyWith(
                          color: AppColors.neutralMetallicSilver,
                        ),
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16.0),
              color: AppColors.tertiaryErieBlack,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Jenis Habits",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => setState(() => _isPositive = !_isPositive),
                        child: Column(
                          children: [
                            Icon(
                              Icons.add_circle_outline_outlined,
                              size: 50,
                              color: _isPositive
                                  ? AppColors.secondaryUfoGreen
                                  : AppColors.tertiaryPaleViolet
                                      .withOpacity(0.4),
                            ),
                            Text(
                              "Positif",
                              style: AppTypography.subtitle3.copyWith(
                                color: _isPositive
                                    ? AppColors.secondaryUfoGreen
                                    : AppColors.tertiaryPaleViolet
                                        .withOpacity(0.5),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 40),
                      GestureDetector(
                        onTap: () => setState(() => _isNegative = !_isNegative),
                        child: Column(
                          children: [
                            Icon(
                              Icons.remove_circle_outline_outlined,
                              size: 50,
                              color: _isNegative
                                  ? AppColors.negativeFieryRose
                                  : AppColors.tertiaryPaleViolet
                                      .withOpacity(0.4),
                            ),
                            Text(
                              "Negatif",
                              style: AppTypography.subtitle3.copyWith(
                                color: _isNegative
                                    ? AppColors.negativeFieryRose
                                    : AppColors.tertiaryPaleViolet
                                        .withOpacity(0.5),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    "Tingkat Kesulitan",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '+${_difficulty.rewardExp} EXP • +${_difficulty.rewardCoin} Coin • -${_difficulty.hpPenalty} HP',
                    style: AppTypography.caption.copyWith(
                      color: AppColors.primaryPastelOrange,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: ChallengeDifficulty.values.map((diff) {
                      final isSelected = _difficulty == diff;
                      return GestureDetector(
                        onTap: () => setState(() => _difficulty = diff),
                        child: Column(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 160),
                              height: 52,
                              width: 52,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primaryPastelOrange
                                        .withOpacity(0.25)
                                    : AppColors.tertiaryGunMetal,
                                borderRadius: BorderRadius.circular(8.0),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.primaryPastelOrange
                                      : Colors.transparent,
                                  width: 2,
                                ),
                              ),
                              child: Icon(
                                Icons.bolt_rounded,
                                color: isSelected
                                    ? AppColors.primaryPastelOrange
                                    : AppColors.tertiaryPaleViolet,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              diff.label,
                              style: AppTypography.subtitle3.copyWith(
                                color: isSelected
                                    ? AppColors.primaryPastelOrange
                                    : AppColors.tertiaryPaleViolet,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    "Setel Ulang Penghitung",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: ResetPeriod.values.map((period) {
                      final isSelected = _resetPeriod == period;
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: period == ResetPeriod.monthly ? 0 : 8.0,
                          ),
                          child: InkWell(
                            onTap: () => setState(() => _resetPeriod = period),
                            borderRadius: BorderRadius.circular(6.0),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 160),
                              height: 48,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primaryPastelOrange
                                        .withOpacity(0.22)
                                    : AppColors.tertiaryGunMetal,
                                borderRadius: BorderRadius.circular(6.0),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.primaryPastelOrange
                                      : Colors.transparent,
                                  width: 1.5,
                                ),
                              ),
                              child: Text(
                                period.label,
                                style: AppTypography.subtitle3.copyWith(
                                  color: isSelected
                                      ? AppColors.primaryPastelOrange
                                      : AppColors.tertiaryPaleViolet,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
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
