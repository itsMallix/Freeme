import 'package:flutter/material.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/challenge/data/models/habits_model.dart';

class BuildHabitsChallenge extends StatelessWidget {
  const BuildHabitsChallenge({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    List<HabitsData> habitsData = [
      HabitsData(
        title: "Olahraga Teratur",
        description:
            "Frustasi banget gara-gara jadwal kuliah tiada habisnya bikin ga sempat olahraga. tapi aku coba olahraga akhir pekan ini",
      ),
      HabitsData(
        title: "Scroll Tiktok",
        description:
            "Kurangi scroll tiktok karena di tiktok banyak konten yang bikin sagne, dan aku sudah bertekan untuk tidak relapse",
      ),
      HabitsData(
        title: "Tidur Tepat Waktu",
        description:
            "Salah satu pemicu untuk pmo adalah rasa sendiri seperti malam hari, maka akan ku kurangi begadang",
      ),
      HabitsData(
        title: "Baca 1 Buku",
        description:
            "Baca 1 buku dengan judul bebas untuk membentuk habits baru yang lebih bermanfaat dan menyehatkan diri sendiri",
      ),
      HabitsData(
        title: "Lakukan Journaling",
        description:
            "Catat segala hal yang sudah ku lalui selama satu hari ini guna tracking habits ku terbangun atau tidak",
      ),
    ];
    return ListView.builder(
      padding: const EdgeInsets.only(top: 15.0, bottom: 15.0),
      itemCount: habitsData.length,
      itemBuilder: (context, index) {
        return Container(
          height: 130,
          margin: const EdgeInsets.symmetric(vertical: 5.0),
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.secondaryGrapePurple,
            ),
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 60,
                height: double.infinity,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.horizontal(
                    left: Radius.circular(10.0),
                  ),
                  gradient: AppColors.gradientAwesomePurple,
                ),
                child: const Icon(
                  Icons.remove_circle_outlined,
                  size: 45,
                  color: AppColors.primaryDarkPurple,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      habitsData[index].title,
                      style: AppTypography.subtitle2.copyWith(
                        color: AppColors.neutralWhite,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: MediaQuery.of(context).size.width / 2,
                      child: Text(
                        habitsData[index].description,
                        // "tes",
                        style: AppTypography.caption.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 60,
                height: double.infinity,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.horizontal(
                    right: Radius.circular(10.0),
                  ),
                  gradient: AppColors.gradientTurquoiseGreen,
                ),
                child: const Icon(
                  Icons.add_circle_rounded,
                  size: 40,
                  color: AppColors.primaryDarkPurple,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
