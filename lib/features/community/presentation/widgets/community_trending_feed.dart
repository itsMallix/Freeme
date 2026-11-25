import 'package:flutter/material.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/community/data/models/community_trending_model.dart';

class CommunityTrending extends StatefulWidget {
  const CommunityTrending({super.key});

  @override
  State<CommunityTrending> createState() => _CommunityTrendingState();
}

class _CommunityTrendingState extends State<CommunityTrending> {
  @override
  Widget build(BuildContext context) {
    List<CommunityTrendigCard> cards = [
      CommunityTrendigCard(
        profile: const CircleAvatar(
          backgroundColor: AppColors.neutralWhite,
        ),
        badge: const Image(
          image: AssetImage("assets/images/component/badge/badge_1.png"),
        ),
        name: "Acumalaka",
        timestamp: "2 menit yang lalu",
        content:
            "Pada titik ini, seseorang menyadari keinginannya untuk berhenti dari kebiasaan PMO (pornografi, masturbasi, dan onani). Dengan tekad yang kuat dan kesadaran akan dampak negatifnya terhadap kesejahteraan mental dan emosional, individu ini memilih untuk mengambil langkah-langkah positif menuju pemulihan dan pertumbuhan pribadi. Melalui komitmen untuk meninggalkan kebiasaan tersebut, orang ini bertujuan untuk menciptakan kehidupan yang lebih seimbang, sehat, dan berarti.",
        likes: "32",
        comment: "4",
        save: "2",
      ),
      CommunityTrendigCard(
        profile: const CircleAvatar(
          backgroundColor: AppColors.neutralWhite,
        ),
        badge: const Image(
          image: AssetImage("assets/images/component/badge/badge_2.png"),
        ),
        name: "Sabimaru",
        timestamp: "9 menit yang lalu",
        content:
            "Pada titik ini, seseorang menyadari keinginannya untuk berhenti dari kebiasaan PMO (pornografi, masturbasi, dan onani). Dengan tekad yang kuat dan kesadaran akan dampak negatifnya terhadap kesejahteraan mental dan emosional, individu ini memilih untuk mengambil langkah-langkah positif menuju pemulihan dan pertumbuhan pribadi. Melalui komitmen untuk meninggalkan kebiasaan tersebut, orang ini bertujuan untuk menciptakan kehidupan yang lebih seimbang, sehat, dan berarti.",
        likes: "30",
        comment: "8",
        save: "5",
      ),
      CommunityTrendigCard(
        profile: const CircleAvatar(
          backgroundColor: AppColors.neutralWhite,
        ),
        badge: const Image(
          image: AssetImage("assets/images/component/badge/badge_5.png"),
        ),
        name: "Thootless",
        timestamp: "12 menit yang lalu",
        content:
            "Pada titik ini, seseorang menyadari keinginannya untuk berhenti dari kebiasaan PMO (pornografi, masturbasi, dan onani). Dengan tekad yang kuat dan kesadaran akan dampak negatifnya terhadap kesejahteraan mental dan emosional, individu ini memilih untuk mengambil langkah-langkah positif menuju pemulihan dan pertumbuhan pribadi. Melalui komitmen untuk meninggalkan kebiasaan tersebut, orang ini bertujuan untuk menciptakan kehidupan yang lebih seimbang, sehat, dan berarti.",
        likes: "76",
        comment: "30",
        save: "10",
      ),
      CommunityTrendigCard(
        profile: const CircleAvatar(
          backgroundColor: AppColors.neutralWhite,
        ),
        badge: const Image(
          image: AssetImage("assets/images/component/badge/badge_3.png"),
        ),
        name: "Swordigo",
        timestamp: "28 menit yang lalu",
        content:
            "Pada titik ini, seseorang menyadari keinginannya untuk berhenti dari kebiasaan PMO (pornografi, masturbasi, dan onani). Dengan tekad yang kuat dan kesadaran akan dampak negatifnya terhadap kesejahteraan mental dan emosional, individu ini memilih untuk mengambil langkah-langkah positif menuju pemulihan dan pertumbuhan pribadi. Melalui komitmen untuk meninggalkan kebiasaan tersebut, orang ini bertujuan untuk menciptakan kehidupan yang lebih seimbang, sehat, dan berarti.",
        likes: "79",
        comment: "32",
        save: "14",
      ),
      CommunityTrendigCard(
        profile: const CircleAvatar(
          backgroundColor: AppColors.neutralWhite,
        ),
        badge: const Image(
          image: AssetImage("assets/images/component/badge/badge_2.png"),
        ),
        name: "Tok Dalang",
        timestamp: "45 yang lalu",
        content:
            "Pada titik ini, seseorang menyadari keinginannya untuk berhenti dari kebiasaan PMO (pornografi, masturbasi, dan onani). Dengan tekad yang kuat dan kesadaran akan dampak negatifnya terhadap kesejahteraan mental dan emosional, individu ini memilih untuk mengambil langkah-langkah positif menuju pemulihan dan pertumbuhan pribadi. Melalui komitmen untuk meninggalkan kebiasaan tersebut, orang ini bertujuan untuk menciptakan kehidupan yang lebih seimbang, sehat, dan berarti.",
        likes: "59",
        comment: "12",
        save: "10",
      ),
      CommunityTrendigCard(
        profile: const CircleAvatar(
          backgroundColor: AppColors.neutralWhite,
        ),
        badge: const Image(
          image: AssetImage("assets/images/component/badge/badge_4.png"),
        ),
        name: "Doedoe",
        timestamp: "56 menit yang lalu",
        content:
            "Pada titik ini, seseorang menyadari keinginannya untuk berhenti dari kebiasaan PMO (pornografi, masturbasi, dan onani). Dengan tekad yang kuat dan kesadaran akan dampak negatifnya terhadap kesejahteraan mental dan emosional, individu ini memilih untuk mengambil langkah-langkah positif menuju pemulihan dan pertumbuhan pribadi. Melalui komitmen untuk meninggalkan kebiasaan tersebut, orang ini bertujuan untuk menciptakan kehidupan yang lebih seimbang, sehat, dan berarti.",
        likes: "56",
        comment: "12",
        save: "40",
      ),
    ];
    return Scaffold(
      backgroundColor: AppColors.primaryDarkPurple,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 4.0),
          child: SizedBox(
            width: double.infinity,
            child: SizedBox(
              child: ListView.builder(
                itemCount: cards.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) => Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          cards[index].profile,
                          const SizedBox(width: 10),
                          SizedBox(
                            width: MediaQuery.of(context).size.width / 1.69,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      cards[index].name,
                                      style: AppTypography.subtitle2
                                          .copyWith(
                                              color: AppColors.neutralWhite),
                                    ),
                                    const SizedBox(width: 5),
                                    SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: cards[index].badge,
                                    ),
                                  ],
                                ),
                                Text(
                                  cards[index].timestamp,
                                  style: AppTypography.subtitle3.copyWith(
                                    color: AppColors.neutralMetallicSilver,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  cards[index].content,
                                  style: AppTypography.caption.copyWith(
                                    overflow: TextOverflow.ellipsis,
                                    color: AppColors.neutralWhite,
                                    fontSize: 14,
                                  ),
                                  maxLines: 3,
                                  textAlign: TextAlign.left,
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.favorite_rounded,
                                      color: AppColors.negativeFieryRose,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      cards[index].likes,
                                      style:
                                          AppTypography.subtitle3.copyWith(
                                        color:
                                            AppColors.neutralMetallicSilver,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                    const SizedBox(width: 25),
                                    const Icon(
                                      Icons.mode_comment_outlined,
                                      color: AppColors.primaryElectricIndigo,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      cards[index].comment,
                                      style:
                                          AppTypography.subtitle3.copyWith(
                                        color:
                                            AppColors.neutralMetallicSilver,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                    const SizedBox(width: 25),
                                    const Icon(
                                      Icons.bookmark,
                                      color: AppColors.primaryPastelOrange,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      cards[index].save,
                                      style:
                                          AppTypography.subtitle3.copyWith(
                                        color:
                                            AppColors.neutralMetallicSilver,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {},
                            child: const Icon(
                              Icons.more_vert_rounded,
                              color: AppColors.neutralWhite,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 5),
                      child: Divider(
                        color: AppColors.neutralMetallicSilver,
                        thickness: 0.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
