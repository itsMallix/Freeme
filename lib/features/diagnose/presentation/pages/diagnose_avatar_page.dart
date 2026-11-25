import 'package:flutter/material.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';

class DiagnoseAvatarPage extends StatelessWidget {
  const DiagnoseAvatarPage({super.key});

  @override
  Widget build(BuildContext context) {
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
                  Container(
                    height: 230,
                    width: MediaQuery.of(context).size.width * 0.44,
                    decoration: BoxDecoration(
                      color: AppColors.primaryDarkPurple,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.female_rounded,
                          color: AppColors.neutralWhite,
                          size: 100,
                        ),
                        Text(
                          "Perempuan",
                          style: AppTypography.subtitle2
                              .copyWith(color: AppColors.neutralWhite),
                        )
                      ],
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 230,
                    width: MediaQuery.of(context).size.width * 0.44,
                    decoration: BoxDecoration(
                      color: AppColors.primaryDarkPurple,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.male_rounded,
                          color: AppColors.neutralWhite,
                          size: 100,
                        ),
                        Text(
                          "Laki-laki",
                          style: AppTypography.subtitle2.copyWith(
                            color: AppColors.neutralWhite,
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryPastelOrange,
        onPressed: () {
          Navigator.pushNamed(context, AppRouter.diagnoseInfo);
        },
        child: const Icon(
          Icons.navigate_next_rounded,
        ),
      ),
    );
  }
}
