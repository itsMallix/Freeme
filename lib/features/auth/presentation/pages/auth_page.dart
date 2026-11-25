import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'dart:math' as math;

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.primaryDarkPurple,
        body: Stack(
          children: [
            Center(
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                child: SvgPicture.asset(
                  "assets/images/bg_app_login.svg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Center(
              child: Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: AppColors.tertiaryErieBlack.withOpacity(0.5),
                ),
              ),
            ),
            Center(
              child: Column(
                children: [
                  const SizedBox(height: 150),
                  SizedBox(
                    width: 200,
                    child: SvgPicture.asset("assets/images/logo_app_white.svg"),
                  ),
                  const SizedBox(height: 50),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, AppRouter.signIn);
                    },
                    child: Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationZ(math.pi / 4),
                      child: DecoratedBox(
                        decoration: const BoxDecoration(
                          color: AppColors.primaryDarkPurple,
                          border: Border.fromBorderSide(
                            BorderSide(
                              color: AppColors.primaryDarkPurple,
                              width: 5,
                            ),
                          ),
                          gradient: AppColors.gradientIcterineBeer,
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: AppColors.primaryPastelOrange),
                          ),
                          child: Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.rotationZ(-math.pi / 4),
                            child: Text(
                              "Sign In",
                              style: AppTypography.subtitle1.copyWith(
                                color: AppColors.primaryDarkPurple,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 100),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, AppRouter.signUp);
                    },
                    child: Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationZ(math.pi / 4),
                      child: DecoratedBox(
                        decoration: const BoxDecoration(
                          color: AppColors.primaryDarkPurple,
                          border: Border.fromBorderSide(
                            BorderSide(
                              color: AppColors.primaryDarkPurple,
                              width: 5,
                            ),
                          ),
                          gradient: AppColors.gradientIcterineBeer,
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: AppColors.primaryPastelOrange),
                          ),
                          child: Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.rotationZ(-math.pi / 4),
                            child: Text(
                              "Sign Up",
                              style: AppTypography.subtitle1.copyWith(
                                color: AppColors.primaryDarkPurple,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ));
  }
}
