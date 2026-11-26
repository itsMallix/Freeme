import 'package:flutter/material.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/diagnose/presentation/providers/diagnose_provider.dart';
import 'package:provider/provider.dart';

class DiagnoseNamePage extends StatefulWidget {
  const DiagnoseNamePage({super.key});

  @override
  State<DiagnoseNamePage> createState() => _DiagnoseNamePageState();
}

class _DiagnoseNamePageState extends State<DiagnoseNamePage> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    final initialName = context.read<DiagnoseProvider>().displayName;
    _nameController = TextEditingController(text: initialName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _selectRecommendedName(String name) {
    _nameController.text = name;
    _nameController.selection = TextSelection.fromPosition(
      TextPosition(offset: name.length),
    );
    context.read<DiagnoseProvider>().setDisplayName(name);
  }

  @override
  Widget build(BuildContext context) {
    final diagnose = context.watch<DiagnoseProvider>();
    final isValid = diagnose.isNameValid;

    return Scaffold(
      backgroundColor: AppColors.primaryDarkPurple,
      appBar: AppBar(backgroundColor: AppColors.primaryDarkPurple),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Text(
              "Halo Pejuang!",
              style: AppTypography.heading1.copyWith(
                color: AppColors.neutralWhite,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Kami harus memanggilmu siapa?",
              style: AppTypography.heading2.copyWith(
                color: AppColors.neutralWhite,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _nameController,
              maxLength: 20,
              onChanged: (value) =>
                  context.read<DiagnoseProvider>().setDisplayName(value),
              style: AppTypography.bodyText1
                  .copyWith(color: AppColors.neutralWhite),
              cursorColor: AppColors.primaryPastelOrange,
              decoration: InputDecoration(
                counterStyle: AppTypography.caption.copyWith(
                  color: AppColors.neutralMetallicSilver,
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColors.primaryPastelOrange,
                  ),
                ),
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColors.neutralMetallicSilver,
                  ),
                ),
                hintText: "Display Name (3-20 karakter)",
                hintStyle: AppTypography.bodyText1.copyWith(
                  color: AppColors.neutralMetallicSilver,
                ),
                suffixIcon: const Icon(
                  Icons.waving_hand_rounded,
                  color: AppColors.neutralMetallicSilver,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Atau pilih rekomendasi nama:",
                style: AppTypography.caption.copyWith(
                  color: AppColors.neutralMetallicSilver,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: DiagnoseProvider.recommendedNames.map((name) {
                final isSelected = diagnose.displayName.trim() == name;
                return InkWell(
                  onTap: () => _selectRecommendedName(name),
                  borderRadius: BorderRadius.circular(10),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: isSelected
                          ? AppColors.primaryPastelOrange.withOpacity(0.18)
                          : Colors.transparent,
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primaryPastelOrange
                            : AppColors.primaryElectricIndigo,
                        width: isSelected ? 1.8 : 1.0,
                      ),
                    ),
                    child: Text(
                      name,
                      style: AppTypography.bodyText2.copyWith(
                        color: isSelected
                            ? AppColors.primaryPastelOrange
                            : AppColors.neutralWhite,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: isValid
            ? AppColors.primaryPastelOrange
            : AppColors.neutralMetallicSilver.withOpacity(0.4),
        onPressed: isValid
            ? () {
                Navigator.pushNamed(context, AppRouter.diagnoseAvatar);
              }
            : null,
        child: Icon(
          Icons.navigate_next_rounded,
          color: isValid
              ? AppColors.primaryDarkPurple
              : AppColors.neutralWhite.withOpacity(0.6),
        ),
      ),
    );
  }
}
