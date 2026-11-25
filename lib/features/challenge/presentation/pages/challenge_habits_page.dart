import 'package:flutter/material.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';

class ChallengeHabitsPage extends StatelessWidget {
  const ChallengeHabitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.tertiaryErieBlack,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDarkPurple,
        leading: const BackButton(
          color: AppColors.neutralWhite,
        ),
        title: Text(
          "Tambah Habits",
          style: AppTypography.heading2.copyWith(
            color: AppColors.neutralWhite,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              "Simpan",
              style: AppTypography.subtitle3.copyWith(
                color: AppColors.primaryPastelOrange,
              ),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              decoration:
                  const BoxDecoration(color: AppColors.primaryDarkPurple),
              width: double.infinity,
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: const Color(0xff37225A),
                      hintText: "Judul Habits",
                      hintStyle: AppTypography.bodyText1.copyWith(
                        color: AppColors.neutralMetallicSilver,
                      ),
                      border: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 190,
                    child: TextField(
                      maxLines: 5,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xff37225A),
                        hintText: "Catatan",
                        hintStyle: AppTypography.bodyText1.copyWith(
                          color: AppColors.neutralMetallicSilver,
                        ),
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              color: AppColors.tertiaryErieBlack,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    "Jenis Habits",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Column(
                        children: [
                          const Icon(
                            Icons.add_circle_outline_outlined,
                            size: 50,
                            color: AppColors.tertiaryPaleViolet,
                          ),
                          Text(
                            "Positif",
                            style: AppTypography.subtitle3.copyWith(
                              color: AppColors.tertiaryPaleViolet,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 40),
                      Column(
                        children: [
                          const Icon(
                            Icons.remove_circle_outline_outlined,
                            size: 50,
                            color: AppColors.tertiaryPaleViolet,
                          ),
                          Text(
                            "Negatif",
                            style: AppTypography.subtitle3.copyWith(
                              color: AppColors.tertiaryPaleViolet,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "Tingkat Kesulitan",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              color: const Color(0xff30283F),
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            "Aman",
                            style: AppTypography.subtitle3.copyWith(
                              color: AppColors.tertiaryPaleViolet,
                            ),
                          )
                        ],
                      ),
                      const Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              color: const Color(0xff30283F),
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            "Lumayan",
                            style: AppTypography.subtitle3.copyWith(
                              color: AppColors.tertiaryPaleViolet,
                            ),
                          )
                        ],
                      ),
                      const Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              color: const Color(0xff30283F),
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            "Susah",
                            style: AppTypography.subtitle3.copyWith(
                              color: AppColors.tertiaryPaleViolet,
                            ),
                          )
                        ],
                      ),
                      const Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              color: const Color(0xff30283F),
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            "Berani",
                            style: AppTypography.subtitle3.copyWith(
                              color: AppColors.tertiaryPaleViolet,
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "Setel Ulang Penghitung",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Container(
                        height: 50,
                        width: MediaQuery.of(context).size.width / 3.4,
                        padding: const EdgeInsets.all(10.0),
                        decoration: BoxDecoration(
                          color: const Color(0xff30283F),
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        child: Text(
                          "Harian",
                          style: AppTypography.subtitle1.copyWith(
                            color: AppColors.tertiaryPaleViolet,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        height: 50,
                        width: MediaQuery.of(context).size.width / 3.4,
                        padding: const EdgeInsets.all(10.0),
                        decoration: BoxDecoration(
                          color: const Color(0xff30283F),
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        child: Text(
                          "Mingguan",
                          style: AppTypography.subtitle1.copyWith(
                            color: AppColors.tertiaryPaleViolet,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        height: 50,
                        width: MediaQuery.of(context).size.width / 3.4,
                        padding: const EdgeInsets.all(10.0),
                        decoration: BoxDecoration(
                          color: const Color(0xff30283F),
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        child: Text(
                          "Bulanan",
                          style: AppTypography.subtitle1.copyWith(
                            color: AppColors.tertiaryPaleViolet,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
