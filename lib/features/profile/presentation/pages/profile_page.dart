import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/home/presentation/widgets/milestone_streak_list.dart';
import 'package:freeme/features/profile/data/models/objective_card_model.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<ObjectiveCard> objectiveData = [
      ObjectiveCard(
        title: "Set Goals",
        image: "assets/images/screen_home/objective_medal.svg",
      ),
      ObjectiveCard(
        title: "Habits Baik",
        image: "assets/images/screen_home/objective_medal.svg",
      ),
      ObjectiveCard(
        title: "Rutinitas Terstruktur",
        image: "assets/images/screen_home/objective_medal.svg",
      ),
      ObjectiveCard(
        title: "Gabung Clan",
        image: "assets/images/screen_home/objective_medal.svg",
      ),
      ObjectiveCard(
        title: "Minta Pertolongan",
        image: "assets/images/screen_home/objective_medal.svg",
      ),
      ObjectiveCard(
        title: "Bagikan Perjalanan",
        image: "assets/images/screen_home/objective_medal.svg",
      ),
    ];
    return Scaffold(
      backgroundColor: AppColors.primaryDarkPurple,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: AppColors.neutralWhite,
                    radius: 40,
                  ),
                  const SizedBox(width: 10),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Kusabimaru",
                        style: AppTypography.subtitle1
                            .copyWith(color: AppColors.neutralWhite),
                      ),
                      Text(
                        "@kumaru227",
                        style: AppTypography.subtitle3.copyWith(
                          color: AppColors.neutralMetallicSilver,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 3,
                          vertical: 3,
                        ),
                        height: 25,
                        // width: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: AppColors.primaryElectricIndigo
                              .withOpacity(0.5),
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: AppColors.primaryPastelOrange,
                              radius: 10,
                              child: Icon(
                                Icons.circle,
                                color: AppColors.neutralWhite,
                                size: 10 / 2,
                              ),
                            ),
                            const SizedBox(width: 3),
                            Text(
                              "Bagikan kemenangan!",
                              style: AppTypography.caption
                                  .copyWith(color: AppColors.neutralWhite),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Center(
                child: Row(
                  children: [
                    Container(
                      height: 70,
                      width: MediaQuery.of(context).size.width / 2.25,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(
                          color: AppColors.primaryElectricIndigo,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.circle,
                                color: AppColors.negativeFieryRose,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                "25 April 2023",
                                style: AppTypography.bodyText1.copyWith(
                                  color: AppColors.neutralMetallicSilver,
                                ),
                              )
                            ],
                          ),
                          Text(
                            "Tanggal Bergabung",
                            style: AppTypography.subtitle3.copyWith(
                              color: AppColors.neutralWhite,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      height: 70,
                      width: MediaQuery.of(context).size.width / 2.25,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(
                          color: AppColors.primaryElectricIndigo,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.circle,
                                color: AppColors.secondaryRajah,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                "10 Mei 2023",
                                style: AppTypography.bodyText1.copyWith(
                                  color: AppColors.neutralMetallicSilver,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            "Terakhir Bermain",
                            style: AppTypography.subtitle3.copyWith(
                              color: AppColors.neutralWhite,
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Pencapaian Milestone Streak",
                style: AppTypography.subtitle1.copyWith(
                  color: AppColors.neutralWhite,
                ),
              ),
              const SizedBox(height: 10),
              const SizedBox(
                height: 150,
                width: double.infinity,
                child: BuildMilestone(),
              ),
              Text(
                "Pencapaian Misi Objektif",
                style: AppTypography.subtitle2.copyWith(
                  color: AppColors.neutralWhite,
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: SizedBox(
                  height: 530,
                  width: double.infinity,
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 20,
                    ),
                    itemCount: objectiveData.length,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: ((context, index) {
                      final data = objectiveData[index];
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: AppColors.primaryElectricIndigo,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 70,
                              width: 70,
                              child: SvgPicture.asset(data.image),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              data.title,
                              style: AppTypography.bodyText2.copyWith(
                                color: AppColors.neutralWhite,
                              ),
                            )
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Divider(color: AppColors.neutralMetallicSilver),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.topRight,
                child: Text(
                  "Copyright @freeme 2024",
                  style: AppTypography.caption.copyWith(
                    color: AppColors.neutralMetallicSilver,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
