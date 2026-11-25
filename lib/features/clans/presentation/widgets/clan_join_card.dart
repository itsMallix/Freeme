import 'package:flutter/material.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/clans/data/models/clan_model.dart';

class ClansJoinCard extends StatelessWidget {
  const ClansJoinCard({super.key});

  @override
  Widget build(BuildContext context) {
    List<ClanList> clanList = [
      ClanList(
        title: "Fapstronauts",
        space: "3/5 Anggota",
        description:
            "Komunitas yang didedikasikan untuk membantu individu yang ingin membebaskan diri dari kecanduan pornografi. Saling memberikan dukungan, berbagi pengalaman, dan memberikan motivasi untuk menciptakan gaya hidup yang lebih sehat.",
        sign: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            gradient: AppColors.gradientCrayolaBlue,
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: const Icon(
            Icons.spa_rounded,
            color: AppColors.neutralWhite,
            size: 30,
          ),
        ),
      ),
      ClanList(
        title: "Clean State Society",
        space: "4/5 Anggota",
        description:
            "Komunitas yang didedikasikan untuk membantu individu yang ingin membebaskan diri dari kecanduan pornografi. Saling memberikan dukungan, berbagi pengalaman, dan memberikan motivasi untuk menciptakan gaya hidup yang lebih sehat.",
        sign: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            gradient: AppColors.gradientTurquoiseGreen,
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: const Icon(
            Icons.clean_hands_sharp,
            color: AppColors.neutralWhite,
            size: 30,
          ),
        ),
      ),
      ClanList(
        title: "No Nuts Nation",
        space: "4/5 Anggota",
        description:
            "Komunitas yang didedikasikan untuk membantu individu yang ingin membebaskan diri dari kecanduan pornografi. Saling memberikan dukungan, berbagi pengalaman, dan memberikan motivasi untuk menciptakan gaya hidup yang lebih sehat.",
        sign: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            gradient: AppColors.gradientIcterineBeer,
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: const Icon(
            Icons.nature,
            color: AppColors.neutralWhite,
            size: 30,
          ),
        ),
      ),
      ClanList(
        title: "Purity Pioneers",
        space: "3/5 Anggota",
        description:
            "Komunitas yang didedikasikan untuk membantu individu yang ingin membebaskan diri dari kecanduan pornografi. Saling memberikan dukungan, berbagi pengalaman, dan memberikan motivasi untuk menciptakan gaya hidup yang lebih sehat.",
        sign: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            gradient: AppColors.gradientVoidPurple,
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: const Icon(
            Icons.paragliding_rounded,
            color: AppColors.neutralWhite,
            size: 30,
          ),
        ),
      ),
      ClanList(
        title: "Chincin No Tsubasa",
        space: "2/5 Anggota",
        description:
            "Komunitas yang didedikasikan untuk membantu individu yang ingin membebaskan diri dari kecanduan pornografi. Saling memberikan dukungan, berbagi pengalaman, dan memberikan motivasi untuk menciptakan gaya hidup yang lebih sehat.",
        sign: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            gradient: AppColors.gradientAwesomePurple,
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: const Icon(
            Icons.flutter_dash_rounded,
            color: AppColors.neutralWhite,
            size: 30,
          ),
        ),
      ),
    ];
    return ListView.builder(
      itemCount: clanList.length,
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRouter.clansDetails,
              arguments: clanList[index],
            );
          },
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10.0),
            child: Container(
              height: 170,
              width: double.infinity,
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: AppColors.tertiaryErieBlack,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      clanList[index].sign,
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            clanList[index].title,
                            style: AppTypography.subtitle1.copyWith(
                              color: AppColors.neutralWhite,
                            ),
                          ),
                          Text(
                            clanList[index].space,
                            style: AppTypography.bodyText2.copyWith(
                              color: AppColors.neutralMetallicSilver,
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    clanList[index].description,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
