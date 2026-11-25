import 'package:flutter/material.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/clans/data/models/clan_model.dart';

class ClansDetailsPage extends StatelessWidget {
  const ClansDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final clanList = ModalRoute.of(context)!.settings.arguments as ClanList;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryDarkPurple,
        leading: const BackButton(
          color: AppColors.neutralWhite,
        ),
        title: Text(
          "Clans",
          style: AppTypography.heading2.copyWith(
            color: AppColors.neutralWhite,
          ),
        ),
      ),
      backgroundColor: AppColors.primaryDarkPurple,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 230,
              width: double.infinity,
              child: Stack(
                children: [
                  Container(
                    height: 230,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xffff60e6),
                          Color(0xffff2264),
                          AppColors.primaryDarkPurple
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.primaryDarkPurple,
                        ],
                        stops: [0, .9],
                      ),
                    ),
                  ),
                  // Positioned(child: child)
                ],
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                clanList.title,
                style: AppTypography.subtitle1.copyWith(
                  color: AppColors.neutralWhite,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Container(
                    height: 70,
                    width: MediaQuery.of(context).size.width / 2.3,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                      borderRadius: BorderRadius.circular(10.0),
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
                              Icons.abc_rounded,
                              color: AppColors.neutralWhite,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              clanList.space,
                              style: AppTypography.caption.copyWith(
                                color: AppColors.neutralMetallicSilver,
                              ),
                            )
                          ],
                        ),
                        Text(
                          clanList.space,
                          style: AppTypography.bodyText2.copyWith(
                            color: AppColors.neutralWhite,
                          ),
                        )
                      ],
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 70,
                    width: MediaQuery.of(context).size.width / 2.3,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.primaryElectricIndigo,
                      ),
                      borderRadius: BorderRadius.circular(10.0),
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
                              Icons.person,
                              color: AppColors.neutralWhite,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              "Clan Leader",
                              style: AppTypography.caption.copyWith(
                                color: AppColors.neutralMetallicSilver,
                              ),
                            )
                          ],
                        ),
                        Text(
                          "Pemimpin Clan",
                          style: AppTypography.bodyText2.copyWith(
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      height: 50,
                      width: MediaQuery.of(context).size.width / 2.3,
                      decoration: BoxDecoration(
                        color: AppColors.primaryElectricIndigo,
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: Text(
                        "Undang Teman",
                        style: AppTypography.subtitle3.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      height: 50,
                      width: MediaQuery.of(context).size.width / 2.3,
                      decoration: BoxDecoration(
                        color: AppColors.secondaryUfoGreen,
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: Text(
                        "Gabung Clan",
                        style: AppTypography.subtitle3.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Deskripsi Clan",
                style: AppTypography.subtitle1
                    .copyWith(color: AppColors.neutralWhite),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                height: 150,
                width: double.infinity,
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: AppColors.tertiaryErieBlack,
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Text(
                  "Lorem ipsum dolor sit amet",
                  style: AppTypography.caption.copyWith(
                    color: AppColors.neutralWhite,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
