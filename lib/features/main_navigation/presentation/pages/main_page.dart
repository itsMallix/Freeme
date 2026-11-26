import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/challenge/presentation/pages/challenge_page.dart';
import 'package:freeme/features/clans/presentation/pages/clans_page.dart';
import 'package:freeme/features/community/presentation/pages/community_page.dart';
import 'package:freeme/features/home/presentation/pages/home_page.dart';
import 'package:freeme/features/main_navigation/presentation/providers/navigation_provider.dart';
import 'package:freeme/features/profile/presentation/pages/profile_page.dart';
import 'package:provider/provider.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  static const List<Widget> _pages = [
    HomePage(),
    ChallengePage(),
    ClansPage(),
    CommunityPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<NavigationProvider>(
      builder: (context, navigationProvider, _) {
        final currentIndex = navigationProvider.currentIndex;
        return Scaffold(
          backgroundColor: AppColors.primaryDarkPurple,
          appBar: AppBar(
            backgroundColor: AppColors.primaryDarkPurple,
            title: SizedBox(
              height: 40,
              width: 120,
              child: SvgPicture.asset(
                "assets/images/logo_app_full.svg",
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.notifications_rounded,
                  color: AppColors.neutralWhite,
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRouter.shop);
                },
                icon: const Icon(
                  Icons.shopping_cart_rounded,
                  color: AppColors.neutralWhite,
                ),
              ),
            ],
          ),
          body: PageView(
            controller: navigationProvider.pageController,
            children: _pages,
            onPageChanged: navigationProvider.onPageChanged,
          ),
          floatingActionButton: SizedBox(
            height: 70,
            width: 70,
            child: FloatingActionButton(
              elevation: 0,
              shape: const CircleBorder(),
              onPressed: () {
                Navigator.pushNamed(context, AppRouter.clansJoin);
              },
              child: Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.gradientVoidPurple,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SvgPicture.asset(
                    "assets/images/component/fist.svg",
                    color: AppColors.neutralWhite,
                  ),
                ),
              ),
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(15)),
            child: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              backgroundColor: const Color(0xff393248),
              selectedItemColor: AppColors.primaryPastelOrange,
              unselectedItemColor: AppColors.neutralMetallicSilver,
              showUnselectedLabels: true,
              selectedLabelStyle: AppTypography.caption,
              unselectedLabelStyle: AppTypography.caption,
              currentIndex: currentIndex,
              onTap: navigationProvider.setIndex,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.home_filled,
                    color: currentIndex == 0
                        ? AppColors.primaryPastelOrange
                        : AppColors.neutralMetallicSilver,
                  ),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.games_rounded,
                    color: currentIndex == 1
                        ? AppColors.primaryPastelOrange
                        : AppColors.neutralMetallicSilver,
                  ),
                  label: "Challenge",
                ),
                BottomNavigationBarItem(
                  icon: Container(
                    color: currentIndex == 2
                        ? Colors.transparent
                        : Colors.transparent,
                  ),
                  label: "",
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.bubble_chart,
                    color: currentIndex == 3
                        ? AppColors.primaryPastelOrange
                        : AppColors.neutralMetallicSilver,
                  ),
                  label: "Community",
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.person,
                    color: currentIndex == 4
                        ? AppColors.primaryPastelOrange
                        : AppColors.neutralMetallicSilver,
                  ),
                  label: "Profile",
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
