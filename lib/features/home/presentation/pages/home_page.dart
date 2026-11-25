import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/home/presentation/widgets/banner_objective.dart';
import 'package:freeme/features/home/presentation/widgets/character_stats.dart';
import 'package:freeme/features/home/presentation/widgets/history_path.dart';
import 'package:freeme/features/home/presentation/widgets/milestone_streak_list.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDarkPurple,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const CharacterStats(),
              Row(
                children: [
                  Text(
                    "Level 1",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.paid_rounded,
                    color: AppColors.primaryPastelOrange,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "0",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.primaryPastelOrange,
                    ),
                  )
                ],
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRouter.homeObjective);
                },
                child: const BannerObjective(),
              ),
              const SizedBox(height: 30),
              CircularPercentIndicator(
                backgroundColor: AppColors.neutralWhite.withOpacity(0.2),
                radius: 100,
                animation: true,
                animationDuration: 1200,
                lineWidth: 25,
                percent: 0.0,
                center: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "0",
                      style: AppTypography.heading1.copyWith(
                        fontSize: 50,
                        color: AppColors.primaryPastelOrange,
                      ),
                    ),
                    Text(
                      "Hari",
                      style: AppTypography.subtitle3.copyWith(
                        color: AppColors.neutralWhite,
                      ),
                    )
                  ],
                ),
                circularStrokeCap: CircularStrokeCap.round,
                progressColor: AppColors.primaryPastelOrange,
              ),
              const SizedBox(height: 30),
              Container(
                height: 70,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusDirectional.circular(15.0),
                  border: Border.all(
                    color: AppColors.primaryElectricIndigo.withOpacity(0.5),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Sedang Berjalan",
                        style: AppTypography.subtitle1.copyWith(
                          color: AppColors.primaryPastelOrange,
                        ),
                      ),
                      Text(
                        "0 Hari 0 Jam 0 Menit 0 Detik",
                        style: AppTypography.subtitle3.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: AppColors.gradientCrayolaBlue,
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shadowColor: Colors.transparent,
                    backgroundColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: AppColors.secondaryGrapePurple,
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                const SizedBox(height: 20),
                                Stack(
                                  children: [
                                    Positioned(
                                      bottom: 1,
                                      child: Container(
                                        height: 40,
                                        width: 50,
                                        decoration: BoxDecoration(
                                          gradient:
                                              AppColors.gradientCrayolaBlue,
                                          borderRadius:
                                              BorderRadius.circular(5),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 50,
                                      width: 50,
                                      child: SvgPicture.asset(
                                        "assets/images/character/char_1.svg",
                                      ),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                IconButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  icon: const Icon(
                                    Icons.close_rounded,
                                    color: AppColors.neutralWhite,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Text(
                              "Tetapkan Tujuan Perjalanan Tanpa PMO!",
                              style: AppTypography.subtitle3.copyWith(
                                color: AppColors.neutralWhite,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Mari Kita Lawan!",
                              style: AppTypography.caption.copyWith(
                                color: AppColors.neutralMetallicSilver,
                              ),
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              style: AppTypography.bodyText1
                                  .copyWith(color: AppColors.neutralWhite),
                              cursorColor: AppColors.neutralWhite,
                              decoration: InputDecoration(
                                focusedBorder: const UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.neutralWhite,
                                  ),
                                ),
                                hintText: "Set Goals (Hari)",
                                hintStyle: AppTypography.bodyText1.copyWith(
                                  color: AppColors.neutralMetallicSilver,
                                ),
                                suffixIcon: const Icon(
                                  Icons.radar,
                                  color: AppColors.neutralMetallicSilver,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              style: AppTypography.bodyText1
                                  .copyWith(color: AppColors.neutralWhite),
                              cursorColor: AppColors.neutralWhite,
                              decoration: InputDecoration(
                                focusedBorder: const UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.neutralWhite,
                                  ),
                                ),
                                hintText: "Catatan Petualangan",
                                hintStyle: AppTypography.bodyText1.copyWith(
                                  color: AppColors.neutralMetallicSilver,
                                ),
                                suffixIcon: const Icon(
                                  Icons.edit_square,
                                  color: AppColors.neutralMetallicSilver,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Container(
                              height: 50,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                gradient: AppColors.gradientCrayolaBlue,
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shadowColor: AppColors.transparent,
                                  backgroundColor: AppColors.transparent,
                                ),
                                onPressed: () {},
                                child: Text(
                                  "Set Goals",
                                  style: AppTypography.subtitle3.copyWith(
                                    color: AppColors.neutralWhite,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                  child: Text(
                    "Set Goals",
                    style: AppTypography.heading2.copyWith(
                      color: AppColors.neutralWhite,
                      fontSize: 16.0,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8.0),
                    height: 65,
                    width: MediaQuery.of(context).size.width * 0.44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Streak Terbanyak",
                          style: AppTypography.subtitle2.copyWith(
                            color: AppColors.primaryPastelOrange,
                          ),
                        ),
                        Text(
                          "30 Hari 12 Jam",
                          style: AppTypography.subtitle3.copyWith(
                            color: AppColors.neutralWhite,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 65,
                    width: MediaQuery.of(context).size.width * 0.44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Relapse",
                          style: AppTypography.subtitle2.copyWith(
                            color: AppColors.primaryPastelOrange,
                          ),
                        ),
                        Text(
                          "0 Kali",
                          style: AppTypography.subtitle3.copyWith(
                            color: AppColors.neutralWhite,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    "Milestone Streak",
                    style: AppTypography.heading2
                        .copyWith(color: AppColors.neutralWhite),
                  ),
                  const Spacer(),
                  Text(
                    "Lihat Semua",
                    style: AppTypography.caption.copyWith(
                      color: AppColors.primaryPastelOrange,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const SizedBox(
                height: 150,
                width: double.infinity,
                child: BuildMilestone(),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    "Riwayat Perjalanan",
                    style: AppTypography.heading2.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    "Lihat Semua",
                    style: AppTypography.caption.copyWith(
                      color: AppColors.primaryPastelOrange,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const BuildHistory(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
