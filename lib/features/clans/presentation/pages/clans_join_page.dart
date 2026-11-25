import 'package:flutter/material.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/clans/presentation/widgets/clan_join_card.dart';

class ClansJoinPage extends StatelessWidget {
  const ClansJoinPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDarkPurple,
      appBar: AppBar(
        leading: const BackButton(
          color: AppColors.neutralWhite,
        ),
        backgroundColor: AppColors.primaryDarkPurple,
        title: Text(
          "Clans",
          style: AppTypography.heading2.copyWith(
            color: AppColors.neutralWhite,
          ),
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: ClansJoinCard(),
        // child: Column(
        //   children: [
        //     const SizedBox(height: 20),
        //     Container(
        //       height: 170,
        //       width: double.infinity,
        //       padding: const EdgeInsets.all(12.0),
        //       decoration: BoxDecoration(
        //         color: AppColors.tertiaryErieBlack,
        //         borderRadius: BorderRadius.circular(16.0),
        //       ),
        //       child: Column(
        //         children: [
        //           Row(
        //             children: [
        //               Container(
        //                 height: 50,
        //                 width: 50,
        //                 decoration: BoxDecoration(
        //                   gradient: AppColors.gradientCrayolaBlue,
        //                   borderRadius: BorderRadius.circular(10.0),
        //                 ),
        //                 child: const Icon(
        //                   Icons.handshake_rounded,
        //                   size: 30,
        //                 ),
        //               ),
        //               const SizedBox(width: 10),
        //               Column(
        //                 crossAxisAlignment: CrossAxisAlignment.start,
        //                 children: [
        //                   Text(
        //                     "Fapstronauts",
        //                     style: AppTypography.subtitle1.copyWith(
        //                       color: AppColors.neutralWhite,
        //                     ),
        //                   ),
        //                   Text(
        //                     "3/5 Anggota",
        //                     style: AppTypography.bodyText2.copyWith(
        //                       color: AppColors.neutralMetallicSilver,
        //                     ),
        //                   )
        //                 ],
        //               ),
        //             ],
        //           ),
        //           const SizedBox(height: 10),
        //           Text(
        //             "Komunitas yang didedikasikan untuk membantu individu yang ingin membebaskan diri dari kecanduan pornografi. Saling memberikan dukungan, berbagi pengalaman, dan memberikan motivasi untuk menciptakan gaya hidup yang lebih sehat.",
        //             style: AppTypography.caption.copyWith(
        //               color: AppColors.neutralWhite,
        //             ),
        //           ),
        //         ],
        //       ),
        //     )
        //   ],
        // ),
      ),
    );
  }
}
