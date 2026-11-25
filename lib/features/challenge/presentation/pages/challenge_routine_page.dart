import 'package:flutter/material.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';

class ChallengeRoutinePage extends StatelessWidget {
  const ChallengeRoutinePage({super.key});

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
          "Tambah Rutinitas",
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
                      hintText: "Judul Rutinitas",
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
                    "Daftar Checklist",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 50,
                    child: TextField(
                      style: AppTypography.contentText.copyWith(
                        color: AppColors.tertiaryPaleViolet,
                      ),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.tertiaryGunMetal,
                        hintText: "Masukkan daftar periksa baru",
                        hintStyle: AppTypography.contentText.copyWith(
                          color: AppColors.tertiaryPaleViolet,
                        ),
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 3.0),
                        prefixIcon: const Icon(
                          Icons.add_rounded,
                          color: AppColors.tertiaryPaleViolet,
                        ),
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.all(
                            Radius.circular(
                              10.0,
                            ),
                          ),
                        ),
                      ),
                    ),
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
                    "Atur Jadwal",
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
