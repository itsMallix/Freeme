import 'package:flutter/material.dart';
import 'package:freeme/features/auth/presentation/pages/auth_page.dart';
import 'package:freeme/features/auth/presentation/pages/sign_in_page.dart';
import 'package:freeme/features/auth/presentation/pages/sign_up_page.dart';
import 'package:freeme/features/challenge/presentation/pages/challenge_habits_page.dart';
import 'package:freeme/features/challenge/presentation/pages/challenge_routine_page.dart';
import 'package:freeme/features/clans/presentation/pages/clans_chat_page.dart';
import 'package:freeme/features/clans/presentation/pages/clans_create_page.dart';
import 'package:freeme/features/clans/presentation/pages/clans_details_page.dart';
import 'package:freeme/features/clans/presentation/pages/clans_join_page.dart';
import 'package:freeme/features/clans/presentation/pages/clans_mission_page.dart';
import 'package:freeme/features/community/presentation/pages/community_post_page.dart';
import 'package:freeme/features/community/presentation/pages/community_trending_page.dart';
import 'package:freeme/features/diagnose/presentation/pages/diagnose_avatar_page.dart';
import 'package:freeme/features/diagnose/presentation/pages/diagnose_detail_page.dart';
import 'package:freeme/features/diagnose/presentation/pages/diagnose_info_page.dart';
import 'package:freeme/features/diagnose/presentation/pages/diagnose_name_page.dart';
import 'package:freeme/features/home/presentation/pages/objective_page.dart';
import 'package:freeme/features/main_navigation/presentation/pages/main_page.dart';
import 'package:freeme/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:freeme/features/shop/presentation/pages/shop_page.dart';
import 'package:freeme/features/splash/presentation/pages/splash_page.dart';

class AppRouter {
  AppRouter._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String auth = '/auth';
  static const String signIn = '/sign-in';
  static const String signUp = '/sign-up';
  static const String diagnoseName = '/diagnose/name';
  static const String diagnoseAvatar = '/diagnose/avatar';
  static const String diagnoseInfo = '/diagnose/info';
  static const String diagnoseDetail = '/diagnose/detail';
  static const String main = '/main';
  static const String homeObjective = '/home/objective';
  static const String challengeHabits = '/challenge/habits';
  static const String challengeRoutine = '/challenge/routine';
  static const String clansJoin = '/clans/join';
  static const String clansCreate = '/clans/create';
  static const String clansDetails = '/clans/details';
  static const String clansChat = '/clans/chat';
  static const String clansMission = '/clans/mission';
  static const String communityPost = '/community/post';
  static const String communityTrending = '/community/trending';
  static const String shop = '/shop';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(
          builder: (_) => const SplashPage(),
          settings: settings,
        );
      case onboarding:
        return MaterialPageRoute(
          builder: (_) => const OnboardingPage(),
          settings: settings,
        );
      case auth:
        return MaterialPageRoute(
          builder: (_) => const AuthPage(),
          settings: settings,
        );
      case signIn:
        return MaterialPageRoute(
          builder: (_) => const SignInPage(),
          settings: settings,
        );
      case signUp:
        return MaterialPageRoute(
          builder: (_) => const SignUpPage(),
          settings: settings,
        );
      case diagnoseName:
        return MaterialPageRoute(
          builder: (_) => const DiagnoseNamePage(),
          settings: settings,
        );
      case diagnoseAvatar:
        return MaterialPageRoute(
          builder: (_) => const DiagnoseAvatarPage(),
          settings: settings,
        );
      case diagnoseInfo:
        return MaterialPageRoute(
          builder: (_) => const DiagnoseInfoPage(),
          settings: settings,
        );
      case diagnoseDetail:
        return MaterialPageRoute(
          builder: (_) => const DiagnoseDetailPage(),
          settings: settings,
        );
      case main:
        return MaterialPageRoute(
          builder: (_) => const MainPage(),
          settings: settings,
        );
      case homeObjective:
        return MaterialPageRoute(
          builder: (_) => const ObjectivePage(),
          settings: settings,
        );
      case challengeHabits:
        return MaterialPageRoute(
          builder: (_) => const ChallengeHabitsPage(),
          settings: settings,
        );
      case challengeRoutine:
        return MaterialPageRoute(
          builder: (_) => const ChallengeRoutinePage(),
          settings: settings,
        );
      case clansJoin:
        return MaterialPageRoute(
          builder: (_) => const ClansJoinPage(),
          settings: settings,
        );
      case clansCreate:
        return MaterialPageRoute(
          builder: (_) => const ClansCreatePage(),
          settings: settings,
        );
      case clansDetails:
        return MaterialPageRoute(
          builder: (_) => const ClansDetailsPage(),
          settings: settings,
        );
      case clansChat:
        return MaterialPageRoute(
          builder: (_) => const ClansChatPage(),
          settings: settings,
        );
      case clansMission:
        return MaterialPageRoute(
          builder: (_) => const ClansMissionPage(),
          settings: settings,
        );
      case communityPost:
        return MaterialPageRoute(
          builder: (_) => const CommunityPostPage(),
          settings: settings,
        );
      case communityTrending:
        return MaterialPageRoute(
          builder: (_) => const CommunityTrendingPage(),
          settings: settings,
        );
      case shop:
        return MaterialPageRoute(
          builder: (_) => const ShopPage(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
          settings: settings,
        );
    }
  }
}
