import 'package:flutter/material.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';

class DiagnoseNamePage extends StatelessWidget {
  const DiagnoseNamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDarkPurple,
      appBar: AppBar(backgroundColor: AppColors.primaryDarkPurple),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16.0,
        ),
        child: Center(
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
              ),
              const SizedBox(height: 50),
              TextField(
                style: AppTypography.bodyText1
                    .copyWith(color: AppColors.neutralWhite),
                cursorColor: AppColors.primaryPastelOrange,
                decoration: InputDecoration(
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: AppColors.primaryPastelOrange,
                    ),
                  ),
                  hintText: "Display Name",
                  hintStyle: AppTypography.bodyText1.copyWith(
                    color: AppColors.neutralMetallicSilver,
                  ),
                  suffixIcon: const Icon(
                    Icons.waving_hand_rounded,
                    color: AppColors.neutralMetallicSilver,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Shadow Hunter",
                        style: AppTypography.bodyText1.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Gilgamesh",
                        style: AppTypography.bodyText1.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Kusabimaru",
                        style: AppTypography.bodyText1.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Voyager 2",
                        style: AppTypography.bodyText1.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "This Flamingo",
                        style: AppTypography.bodyText1.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Lunar Eclipse",
                        style: AppTypography.bodyText1.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Mystic Breau",
                        style: AppTypography.bodyText1.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Emerald Enfoncer 3",
                        style: AppTypography.bodyText1.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "C_Tyz",
                        style: AppTypography.bodyText1.copyWith(
                          color: AppColors.neutralWhite,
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
        backgroundColor: AppColors.primaryPastelOrange,
        onPressed: () {
          Navigator.pushNamed(context, AppRouter.diagnoseAvatar);
        },
        child: const Icon(
          Icons.navigate_next_rounded,
        ),
      ),
    );
  }
}
