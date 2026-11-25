import 'package:flutter/material.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/challenge/presentation/widgets/habits_card.dart';
import 'package:freeme/features/challenge/presentation/widgets/routine_card.dart';
import 'package:freeme/features/home/presentation/widgets/character_stats.dart';

class ChallengePage extends StatefulWidget {
  const ChallengePage({Key? key}) : super(key: key);

  @override
  _ChallengePageState createState() => _ChallengePageState();
}

class _ChallengePageState extends State<ChallengePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.primaryDarkPurple,
        body: Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const CharacterStats(),
              Row(
                children: [
                  Text(
                    "Level 1",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.paid_rounded,
                    color: AppColors.primaryPastelOrange,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "0",
                    style: AppTypography.subtitle1.copyWith(
                      color: AppColors.primaryPastelOrange,
                    ),
                  )
                ],
              ),
              TabBar(
                controller: _tabController,
                labelStyle: AppTypography.subtitle2,
                labelColor: AppColors.primaryPastelOrange,
                indicatorColor: AppColors.primaryPastelOrange,
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                unselectedLabelColor:
                    AppColors.primaryPastelOrange.withOpacity(0.5),
                tabs: const [
                  Tab(text: 'Habits'),
                  Tab(text: 'Rutinitas'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: const [
                    // item tab habits
                    BuildHabitsChallenge(),
                    // item tab rutinitas
                    BuildRoutineChallenge(),
                  ],
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: _buildFloatingActionButton(),
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      heroTag: 'challenge',
      onPressed: () {
        if (_tabController.index == 0) {
          Navigator.pushNamed(context, AppRouter.challengeHabits);
        }
        if (_tabController.index == 1) {
          Navigator.pushNamed(context, AppRouter.challengeRoutine);
        }
      },
      backgroundColor: AppColors.primaryPastelOrange,
      child: const Icon(Icons.add),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
