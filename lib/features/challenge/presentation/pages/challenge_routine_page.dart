import 'package:flutter/material.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/challenge/data/models/habits_model.dart';
import 'package:freeme/features/challenge/presentation/providers/challenge_provider.dart';
import 'package:provider/provider.dart';

class ChallengeRoutinePage extends StatefulWidget {
  const ChallengeRoutinePage({super.key});

  @override
  State<ChallengeRoutinePage> createState() => _ChallengeRoutinePageState();
}

class _ChallengeRoutinePageState extends State<ChallengeRoutinePage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _checklistController = TextEditingController();
  final List<String> _checklistItems = [];

  ChallengeDifficulty _difficulty = ChallengeDifficulty.aman;
  ResetPeriod _schedule = ResetPeriod.daily;

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    _checklistController.dispose();
    super.dispose();
  }

  void _addChecklistItem() {
    final text = _checklistController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _checklistItems.add(text);
      _checklistController.clear();
    });
  }

  void _saveRoutine() {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Judul Rutinitas wajib diisi!')),
      );
      return;
    }

    if (_checklistController.text.trim().isNotEmpty) {
      _checklistItems.add(_checklistController.text.trim());
    }

    context.read<ChallengeProvider>().addRoutine(
          title: _titleController.text,
          description: _notesController.text,
          checklistLabels: _checklistItems,
          difficulty: _difficulty,
          schedule: _schedule,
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
          "Tambah Rutinitas",
          style: AppTypography.heading2.copyWith(
            color: AppColors.neutralWhite,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _saveRoutine,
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
                      hintText: "Judul Rutinitas",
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
                    "Daftar Checklist",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 50,
                    child: TextField(
                      controller: _checklistController,
                      onSubmitted: (_) => _addChecklistItem(),
                      style: AppTypography.contentText.copyWith(
                        color: AppColors.neutralWhite,
                      ),
                      cursorColor: AppColors.primaryPastelOrange,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.tertiaryGunMetal,
                        hintText: "Masukkan daftar periksa baru",
                        hintStyle: AppTypography.contentText.copyWith(
                          color: AppColors.tertiaryPaleViolet,
                        ),
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 3.0),
                        prefixIcon: const Icon(
                          Icons.checklist_rounded,
                          color: AppColors.tertiaryPaleViolet,
                        ),
                        suffixIcon: IconButton(
                          onPressed: _addChecklistItem,
                          icon: const Icon(
                            Icons.add_circle_rounded,
                            color: AppColors.primaryPastelOrange,
                          ),
                        ),
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.all(
                            Radius.circular(10.0),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (_checklistItems.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    ..._checklistItems.asMap().entries.map(
                          (entry) => Container(
                            margin: const EdgeInsets.only(bottom: 6),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.tertiaryGunMetal,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.check_box_outline_blank_rounded,
                                  color: AppColors.primaryPastelOrange,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    entry.value,
                                    style: AppTypography.bodyText2.copyWith(
                                      color: AppColors.neutralWhite,
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _checklistItems.removeAt(entry.key);
                                    });
                                  },
                                  child: const Icon(
                                    Icons.close_rounded,
                                    color: AppColors.negativeFieryRose,
                                    size: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                  ],
                  const SizedBox(height: 24),
                  Text(
                    "Tingkat Kesulitan",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '+${_difficulty.rewardExp} EXP • +${_difficulty.rewardCoin} Coin • Tanpa pengurangan HP',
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
                    "Atur Jadwal",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: ResetPeriod.values.map((period) {
                      final isSelected = _schedule == period;
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: period == ResetPeriod.monthly ? 0 : 8.0,
                          ),
                          child: InkWell(
                            onTap: () => setState(() => _schedule = period),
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
