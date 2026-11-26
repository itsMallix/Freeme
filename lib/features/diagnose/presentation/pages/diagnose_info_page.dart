import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/diagnose/presentation/providers/diagnose_provider.dart';
import 'package:provider/provider.dart';

class DiagnoseInfoPage extends StatelessWidget {
  const DiagnoseInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final diagnose = context.watch<DiagnoseProvider>();
    final isFemale = diagnose.gender == CharacterGender.female;
    final availableCharId = isFemale ? 'char_2' : 'char_1';
    final availableCharName = isFemale ? 'Valkyrie' : 'Ksatria';
    final accentColor = isFemale
        ? AppColors.negativeFieryRose
        : AppColors.secondaryCyanCornflower;

    return Scaffold(
      backgroundColor: AppColors.primaryDarkPurple,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDarkPurple,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.neutralWhite,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            children: [
              Text(
                "Jadilah Pejuang",
                style: AppTypography.heading2.copyWith(
                  color: AppColors.neutralWhite,
                  fontWeight: FontWeight.normal,
                ),
              ),
              Text(
                "Pilih Karakter Favoritmu",
                style: AppTypography.heading2.copyWith(
                  color: AppColors.neutralWhite,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                height: 300,
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      accentColor.withOpacity(0.18),
                      AppColors.primaryDarkPurple,
                    ],
                  ),
                  border: Border.all(
                    color: accentColor,
                    width: 1.5,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: SvgPicture.asset(
                        diagnose.characterAssetPath,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      availableCharName,
                      style: AppTypography.subtitle1.copyWith(
                        color: AppColors.neutralWhite,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: 6,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      final isSelected =
                          diagnose.selectedCharacterId == availableCharId;
                      return InkWell(
                        onTap: () => context
                            .read<DiagnoseProvider>()
                            .selectCharacter(availableCharId),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? accentColor.withOpacity(0.2)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primaryPastelOrange
                                  : AppColors.primaryElectricIndigo,
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: SvgPicture.asset(
                            'assets/images/character/$availableCharId.svg',
                            fit: BoxFit.contain,
                          ),
                        ),
                      );
                    }

                    return Container(
                      decoration: BoxDecoration(
                        color: AppColors.tertiaryGunMetal.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color:
                              AppColors.primaryElectricIndigo.withOpacity(0.4),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.lock_rounded,
                            color: AppColors.neutralMetallicSilver
                                .withOpacity(0.7),
                            size: 26,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Segera",
                            style: AppTypography.caption.copyWith(
                              color: AppColors.neutralMetallicSilver
                                  .withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryPastelOrange,
        onPressed: () {
          Navigator.pushNamed(context, AppRouter.diagnoseDetail);
        },
        child: const Icon(
          Icons.navigate_next_rounded,
          color: AppColors.primaryDarkPurple,
        ),
      ),
    );
  }
}
