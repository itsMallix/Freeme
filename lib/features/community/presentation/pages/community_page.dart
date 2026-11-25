import 'package:flutter/material.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/community/presentation/widgets/community_terbaru_feed.dart';
import 'package:freeme/features/community/presentation/widgets/community_tersimpan_feed.dart';
import 'package:freeme/features/community/presentation/widgets/community_trending_feed.dart';

class CommunityPage extends StatefulWidget {
  const CommunityPage({Key? key}) : super(key: key);

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.primaryDarkPurple,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              TabBar(
                controller: _tabController,
                labelStyle: AppTypography.subtitle2,
                labelColor: AppColors.primaryPastelOrange,
                indicatorColor: AppColors.primaryPastelOrange,
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorWeight: 2.0, // Add indicatorWeight
                dividerColor: Colors.transparent,
                unselectedLabelColor:
                    AppColors.primaryPastelOrange.withOpacity(0.5),
                tabs: const [
                  Tab(text: "Trending"),
                  Tab(text: "Terbaru"),
                  Tab(text: "Tersimpan"),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: const [
                    CommunityTrending(),
                    CommunityTerbaru(),
                    CommunityTersimpan(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
