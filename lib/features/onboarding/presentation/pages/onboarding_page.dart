import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:freeme/features/onboarding/presentation/widgets/dot_indicator.dart';
import 'package:provider/provider.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<OnboardingProvider>(
      create: (_) => OnboardingProvider(),
      child: Consumer<OnboardingProvider>(
        builder: (context, provider, _) {
          return Scaffold(
            backgroundColor: provider.getScaffoldColor(),
            appBar: AppBar(
              backgroundColor: provider.getScaffoldColor(),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRouter.auth,
                      (route) => false,
                    );
                  },
                  child: Text(
                    "Skip",
                    style: AppTypography.subtitle3.copyWith(
                      color: AppColors.neutralWhite,
                    ),
                  ),
                ),
              ],
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    Expanded(
                      child: PageView.builder(
                        itemCount: provider.onboardingData.length,
                        controller: provider.pageController,
                        onPageChanged: provider.onPageChanged,
                        itemBuilder: (context, index) => OnboardingContent(
                          heading: provider.onboardingData[index].heading,
                          title: provider.onboardingData[index].title,
                          image: provider.onboardingData[index].image,
                          subtitile: provider.onboardingData[index].subtitle,
                          content: provider.onboardingData[index].content,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        const Spacer(),
                        const SizedBox(width: 15),
                        ...List.generate(
                          provider.onboardingData.length,
                          (index) => Padding(
                            padding: const EdgeInsets.only(right: 15),
                            child: DotIndicator(
                              isActive: index == provider.pageIndex,
                            ),
                          ),
                        ),
                        const Spacer(),
                      ],
                    ),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class OnboardingContent extends StatelessWidget {
  final String heading;
  final String title;
  final String image;
  final String subtitile;
  final String content;

  const OnboardingContent({
    super.key,
    required this.heading,
    required this.title,
    required this.image,
    required this.subtitile,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 100),
        Text(
          heading,
          textAlign: TextAlign.center,
          style: AppTypography.contentText.copyWith(
            color: AppColors.neutralWhite,
          ),
        ),
        Text(
          title,
          style: AppTypography.heading1.copyWith(
            color: AppColors.neutralWhite,
          ),
        ),
        const SizedBox(height: 30),
        Container(
          padding: const EdgeInsets.all(24.0),
          height: 300,
          width: double.infinity,
          child: SvgPicture.asset(image),
        ),
        const SizedBox(height: 30),
        Text(
          subtitile,
          textAlign: TextAlign.center,
          style: AppTypography.bodyText2.copyWith(
            color: AppColors.neutralWhite,
          ),
        ),
        const SizedBox(height: 20),
        TextButton(
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRouter.auth,
              (route) => false,
            );
          },
          child: Text(
            content,
            style: AppTypography.subtitle1.copyWith(
              color: AppColors.neutralWhite,
            ),
          ),
        )
      ],
    );
  }
}
