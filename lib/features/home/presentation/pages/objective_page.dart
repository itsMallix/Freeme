import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';

class ObjectivePage extends StatelessWidget {
  const ObjectivePage({super.key});

  @override
  Widget build(BuildContext context) {
    final lockedMedal = SvgPicture.asset(
      "assets/images/screen_home/objective_medal.svg",
    );

    return Scaffold(
      backgroundColor: AppColors.primaryDarkPurple,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDarkPurple,
        leading: const BackButton(color: AppColors.neutralWhite),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 200,
              width: double.infinity,
              child: Column(
                children: [
                  SizedBox(
                    height: 80,
                    width: double.infinity,
                    child: SvgPicture.asset(
                      "assets/images/screen_home/objective_banner.svg",
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Misi Objektif",
                    style: AppTypography.heading2.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const SizedBox(height: 5),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: AppTypography.bodyText1.copyWith(
                        color: AppColors.neutralWhite,
                      ),
                      children: <TextSpan>[
                        const TextSpan(
                          text:
                              "Selesaikan misi dibawah ini dan kamu akan mendapatkan lima pencapaian",
                        ),
                        TextSpan(
                          text: " 100 Koin",
                          style: AppTypography.bodyText1.copyWith(
                            color: AppColors.primaryPastelOrange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const TextSpan(
                          text: " setelah menyelesaikannya!",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Text(
                  "Progresmu",
                  style: AppTypography.subtitle1.copyWith(
                    color: AppColors.neutralWhite,
                  ),
                ),
                const Spacer(),
                Text(
                  "0%",
                  style: AppTypography.subtitle1.copyWith(
                    color: AppColors.primaryPastelOrange,
                  ),
                )
              ],
            ),
            const SizedBox(height: 5),
            Container(
              height: 10,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.neutralWhite,
                borderRadius: BorderRadius.circular(50),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                SizedBox(
                  width: 50,
                  height: 50,
                  child: lockedMedal,
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Set Goals",
                      style: AppTypography.subtitle1.copyWith(
                        color: AppColors.neutralWhite,
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: Text(
                        "Tambah dan tetapkan tujuan utamamu sebagai langkah untuk meninggalkan kebiasaan PMO",
                        style: AppTypography.caption.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                        maxLines: 2,
                        // overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                )
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                SizedBox(
                  width: 50,
                  height: 50,
                  child: lockedMedal,
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Habits Baik",
                      style: AppTypography.subtitle1.copyWith(
                        color: AppColors.neutralWhite,
                      ),
                    ),
                    SizedBox(
                      width: 250,
                      child: Text(
                        "Ciptakan kebiasaan baru sebagai langkah untuk meninggalkan kebiasaan lama",
                        style: AppTypography.caption.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                        maxLines: 2,
                        // overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                )
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                SizedBox(
                  width: 50,
                  height: 50,
                  child: lockedMedal,
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Rutinitas Terstruktur",
                      style: AppTypography.subtitle1.copyWith(
                        color: AppColors.neutralWhite,
                      ),
                    ),
                    SizedBox(
                      width: 250,
                      child: Text(
                        "Atur rutinitasmu sehari-hari dalam menjalani kehidupan di dunia nyata dengan lebih baik",
                        style: AppTypography.caption.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                        maxLines: 2,
                        // overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                )
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                SizedBox(
                  width: 50,
                  height: 50,
                  child: lockedMedal,
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Gabung Clan",
                      style: AppTypography.subtitle1.copyWith(
                        color: AppColors.neutralWhite,
                      ),
                    ),
                    SizedBox(
                      width: 250,
                      child: Text(
                        "Gabung dengan clan guna menjaga komitmen kamu yang ingin kamu wujudkan",
                        style: AppTypography.caption.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                        maxLines: 2,
                        // overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                )
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                SizedBox(
                  width: 50,
                  height: 50,
                  child: lockedMedal,
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Minta Pertolongan",
                      style: AppTypography.subtitle1.copyWith(
                        color: AppColors.neutralWhite,
                      ),
                    ),
                    SizedBox(
                      width: 250,
                      child: Text(
                        "Ketika merasa berhasrat cobalah meminta pertolongan pada partner satu clanmu",
                        style: AppTypography.caption.copyWith(
                          color: AppColors.neutralWhite,
                        ),
                        maxLines: 2,
                        // overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                )
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
