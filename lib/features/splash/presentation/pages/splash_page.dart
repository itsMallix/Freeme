import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRouter.onboarding,
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDarkPurple,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Spacer(),
          const SizedBox(height: 100),
          Center(
            child: Container(
              padding: const EdgeInsets.all(8.0),
              height: 200,
              width: 200,
              child: SvgPicture.asset(
                "assets/images/logo_app_full.svg",
              ),
            ),
          ),
          const Spacer(),
          SafeArea(
            child: SizedBox(
              height: 30,
              child: Text(
                "Alright Reserved By Freeme",
                style: AppTypography.caption.copyWith(
                  color: AppColors.neutralMetallicSilver,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
