import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';

class ClansPage extends StatelessWidget {
  const ClansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDarkPurple,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 230,
              width: double.infinity,
              child: Stack(
                children: [
                  SizedBox(
                    height: 230,
                    width: double.infinity,
                    child: Image.asset(
                      "assets/images/screen_clans/clans_bg_main.png",
                      fit: BoxFit.fill,
                    ),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.primaryDarkPurple
                        ],
                        stops: [0, .9],
                      ),
                    ),
                  ),
                  Positioned(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: SvgPicture.asset(
                          "assets/images/screen_clans/clans_char.svg"),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 250,
              child: Text(
                "Minta Bantuan Dan Lawan Monster Bersama",
                style: AppTypography.heading2.copyWith(
                  color: AppColors.neutralWhite,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Mintalah pertolongan jika kamu diserang oleh monster dan kalahkan mereka dengan kekuatan kebersamaan",
                style: AppTypography.contentText.copyWith(
                  color: AppColors.neutralWhite,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: AppColors.primaryElectricIndigo,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, AppRouter.clansJoin);
                },
                child: Text(
                  "Gabung Clan",
                  style: AppTypography.heading2.copyWith(
                    color: AppColors.neutralWhite,
                    fontSize: 16.0,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  side: const BorderSide(
                    color: AppColors.primaryElectricIndigo,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  backgroundColor: AppColors.primaryDarkPurple,
                ),
                onPressed: () {},
                child: Text(
                  "Buat Clan",
                  style: AppTypography.heading2.copyWith(
                    color: AppColors.neutralWhite,
                    fontSize: 16.0,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Bergabung atau dirikan clan sendiri untuk saling membantu orang lain demi perubahan yang lebih baik!",
                style: AppTypography.contentText.copyWith(
                  color: AppColors.neutralWhite,
                ),
                textAlign: TextAlign.center,
              ),
            )
          ],
        ),
      ),
    );
  }
}
