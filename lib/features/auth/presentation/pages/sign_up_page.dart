import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.primaryDarkPurple,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.neutralWhite,
          ),
        ),
        backgroundColor: AppColors.primaryDarkPurple,
        title: Text(
          "Sign Up Account",
          style: AppTypography.heading2.copyWith(
            color: AppColors.neutralWhite,
          ),
        ),
      ),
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
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                Center(
                  child: SizedBox(
                    width: 200,
                    child: SvgPicture.asset("assets/images/logo_app_white.svg"),
                  ),
                ),
                const SizedBox(height: 50),
                Form(
                  child: Column(
                    children: [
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
                          focusColor: AppColors.neutralMetallicSilver,
                          hintText: "Username",
                          hintStyle: AppTypography.bodyText1.copyWith(
                              color: AppColors.neutralMetallicSilver),
                          contentPadding: const EdgeInsets.only(top: 10.0),
                          suffixIcon: const Icon(
                            Icons.person,
                            color: AppColors.neutralMetallicSilver,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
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
                          focusColor: AppColors.neutralMetallicSilver,
                          hintText: "Alamat Email",
                          hintStyle: AppTypography.bodyText1.copyWith(
                              color: AppColors.neutralMetallicSilver),
                          contentPadding: const EdgeInsets.only(top: 10.0),
                          suffixIcon: const Icon(
                            Icons.email_rounded,
                            color: AppColors.neutralMetallicSilver,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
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
                          focusColor: AppColors.neutralMetallicSilver,
                          hintText: "Kata Sandi",
                          hintStyle: AppTypography.bodyText1.copyWith(
                              color: AppColors.neutralMetallicSilver),
                          contentPadding: const EdgeInsets.only(top: 10.0),
                          suffixIcon: const Icon(
                            Icons.lock_rounded,
                            color: AppColors.neutralMetallicSilver,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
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
                          focusColor: AppColors.neutralMetallicSilver,
                          hintText: "Konfirmasi Kata Sandi",
                          hintStyle: AppTypography.bodyText1.copyWith(
                              color: AppColors.neutralMetallicSilver),
                          contentPadding: const EdgeInsets.only(top: 10.0),
                          suffixIcon: const Icon(
                            Icons.lock_rounded,
                            color: AppColors.neutralMetallicSilver,
                          ),
                        ),
                      ),
                      const SizedBox(height: 50),
                      Container(
                        height: 50,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          gradient: AppColors.gradientIcterineBeer,
                        ),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              AppRouter.diagnoseName,
                              (route) => false,
                            );
                          },
                          child: Text(
                            "Sign Up",
                            style: AppTypography.subtitle2.copyWith(
                              color: AppColors.neutralWhite,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          const Expanded(child: Divider()),
                          const SizedBox(width: 10),
                          Text(
                            "Atau",
                            style: AppTypography.subtitle3.copyWith(
                                color: AppColors.neutralMetallicSilver),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(child: Divider()),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        height: 50,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          color: Colors.transparent,
                          border: Border.all(
                            color: AppColors.primaryElectricIndigo,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.g_mobiledata_rounded,
                              color: AppColors.neutralWhite,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              "Daftar dengan Google",
                              style: AppTypography.subtitle3.copyWith(
                                color: AppColors.neutralWhite,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
