import 'package:flutter/material.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/diagnose/presentation/providers/diagnose_provider.dart';
import 'package:provider/provider.dart';

class DiagnoseAvatarPage extends StatelessWidget {
  const DiagnoseAvatarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final diagnose = context.watch<DiagnoseProvider>();
    final isFemale = diagnose.gender == CharacterGender.female;
    final isMale = diagnose.gender == CharacterGender.male;
    final canProceed = diagnose.isGenderSelected;

    return Scaffold(
      backgroundColor: AppColors.primaryDarkPurple,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AppColors.neutralWhite,
          ),
        ),
        backgroundColor: AppColors.primaryDarkPurple,
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 16.0),
        child: Center(
          child: Column(
            children: [
              Text(
                "Berikan Preferensi",
                style: AppTypography.heading2.copyWith(
                  color: AppColors.neutralWhite,
                  fontWeight: FontWeight.normal,
                ),
              ),
              Text(
                "Pilih Jenis Karaktermu",
                style: AppTypography.heading2.copyWith(
                  color: AppColors.neutralWhite,
                ),
              ),
              const SizedBox(height: 50),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => context
                          .read<DiagnoseProvider>()
                          .setGender(CharacterGender.female),
                      borderRadius: BorderRadius.circular(15),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        height: 230,
                        decoration: BoxDecoration(
                          color: isFemale
                              ? AppColors.negativeFieryRose.withOpacity(0.18)
                              : AppColors.primaryDarkPurple,
                          gradient: isFemale
                              ? LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    AppColors.negativeFieryRose
                                        .withOpacity(0.32),
                                    const Color(0xffff60e6).withOpacity(0.15),
                                  ],
                                )
                              : null,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: isFemale
                                ? AppColors.negativeFieryRose
                                : AppColors.primaryElectricIndigo,
                            width: isFemale ? 2.0 : 1.0,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.female_rounded,
                              color: isFemale
                                  ? AppColors.negativeFieryRose
                                  : AppColors.neutralWhite,
                              size: 100,
                            ),
                            Text(
                              "Perempuan",
                              style: AppTypography.subtitle2.copyWith(
                                color: isFemale
                                    ? AppColors.negativeFieryRose
                                    : AppColors.neutralWhite,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: InkWell(
                      onTap: () => context
                          .read<DiagnoseProvider>()
                          .setGender(CharacterGender.male),
                      borderRadius: BorderRadius.circular(15),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        height: 230,
                        decoration: BoxDecoration(
                          color: isMale
                              ? AppColors.secondaryCyanCornflower
                                  .withOpacity(0.18)
                              : AppColors.primaryDarkPurple,
                          gradient: isMale
                              ? LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    const Color(0xff5adbed).withOpacity(0.28),
                                    AppColors.secondaryCyanCornflower
                                        .withOpacity(0.2),
                                  ],
                                )
                              : null,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: isMale
                                ? AppColors.secondaryCyanCornflower
                                : AppColors.primaryElectricIndigo,
                            width: isMale ? 2.0 : 1.0,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.male_rounded,
                              color: isMale
                                  ? const Color(0xff5adbed)
                                  : AppColors.neutralWhite,
                              size: 100,
                            ),
                            Text(
                              "Laki-laki",
                              style: AppTypography.subtitle2.copyWith(
                                color: isMale
                                    ? const Color(0xff5adbed)
                                    : AppColors.neutralWhite,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: canProceed
            ? AppColors.primaryPastelOrange
            : AppColors.neutralMetallicSilver.withOpacity(0.4),
        onPressed: canProceed
            ? () {
                Navigator.pushNamed(context, AppRouter.diagnoseInfo);
              }
            : null,
        child: Icon(
          Icons.navigate_next_rounded,
          color: canProceed
              ? AppColors.primaryDarkPurple
              : AppColors.neutralWhite.withOpacity(0.6),
        ),
      ),
    );
  }
}
