import 'package:flutter/material.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/features/auth/presentation/providers/auth_provider.dart';
import 'package:freeme/features/challenge/presentation/providers/challenge_provider.dart';
import 'package:freeme/features/diagnose/presentation/providers/diagnose_provider.dart';
import 'package:freeme/features/home/presentation/providers/streak_provider.dart';
import 'package:freeme/features/home/presentation/providers/user_stats_provider.dart';
import 'package:freeme/features/main_navigation/presentation/providers/navigation_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final subtleOverlay =
        MaterialStateProperty.all(AppColors.neutralWhite.withOpacity(0.05));

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => DiagnoseProvider()),
        ChangeNotifierProvider(create: (_) => UserStatsProvider()),
        ChangeNotifierProxyProvider<UserStatsProvider, StreakProvider>(
          create: (_) => StreakProvider(),
          update: (_, statsProvider, streakProvider) {
            final provider = streakProvider ?? StreakProvider();
            provider.attachStatsProvider(statsProvider);
            return provider;
          },
        ),
        ChangeNotifierProvider(create: (_) => ChallengeProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'FreeMe',
        color: AppColors.primaryDarkPurple,
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: AppColors.primaryDarkPurple,
          canvasColor: AppColors.primaryDarkPurple,
          colorScheme: const ColorScheme.dark(
            primary: AppColors.primaryPastelOrange,
            secondary: AppColors.primaryElectricIndigo,
            surface: AppColors.primaryDarkPurple,
          ),
          splashFactory: NoSplash.splashFactory,
          splashColor: Colors.transparent,
          highlightColor: AppColors.neutralWhite.withOpacity(0.04),
          hoverColor: Colors.transparent,
          focusColor: Colors.transparent,
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ButtonStyle(
              overlayColor: subtleOverlay,
            ),
          ),
          textButtonTheme: TextButtonThemeData(
            style: ButtonStyle(
              overlayColor: subtleOverlay,
            ),
          ),
          iconButtonTheme: IconButtonThemeData(
            style: ButtonStyle(
              overlayColor: subtleOverlay,
            ),
          ),
          tabBarTheme: TabBarThemeData(
            overlayColor: subtleOverlay,
          ),
          pageTransitionsTheme: const PageTransitionsTheme(
            builders: {
              TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
              TargetPlatform.iOS: FadeUpwardsPageTransitionsBuilder(),
              TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
              TargetPlatform.macOS: FadeUpwardsPageTransitionsBuilder(),
              TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
            },
          ),
        ),
        initialRoute: AppRouter.splash,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
