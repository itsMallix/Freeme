import 'package:flutter/material.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/features/onboarding/data/models/onboarding_model.dart';

class OnboardingProvider extends ChangeNotifier {
  final PageController pageController = PageController(initialPage: 0);
  int _pageIndex = 0;

  int get pageIndex => _pageIndex;

  final List<OnBoarding> onboardingData = [
    OnBoarding(
      heading: "Selamat Datang di",
      title: "Freeme",
      image: "assets/images/screen_onBoarding/onboarding_1.svg",
      content: "",
      subtitle:
          "Dapatkan pengalaman pengguna aplikasi yang menyenangkan dan mudah. Siapkan diri Anda untuk menjadi pemenang dalam melawan kecanduan PMO dengan Freeme!",
    ),
    OnBoarding(
      heading: "Kemajuan dalam Game",
      title: "Kemajuan dalam Hidup",
      image: "assets/images/screen_onBoarding/onboarding_2.svg",
      content: "",
      subtitle:
          "Buka semua fitur dalam game dengan menyelesaikan challenge yang ada. Dapatkan karakter baru, peliharaan, atribut dan item lainnya sebagai hadia untuk mencapai perjuangan Anda!",
    ),
    OnBoarding(
      heading: "Kalahkan raksasa",
      title: "Kalahkan Kebiasaan PMO",
      image: "assets/images/screen_onBoarding/onboarding_3.svg",
      content: "Mulai Sekarang!",
      subtitle:
          "Pertahankan tujuan Anda agar tetap pada jalurnya dengan bantuan dari teman komunitas. Beri dukungan satu sama lain untuk bertempur dan saling berbenah bersama!",
    ),
  ];

  void onPageChanged(int index) {
    _pageIndex = index;
    notifyListeners();
  }

  Color getScaffoldColor() {
    switch (_pageIndex) {
      case 0:
        return AppColors.secondaryGrapePurple;
      case 1:
        return AppColors.secondaryCyanCornflower;
      case 2:
        return AppColors.negativeFieryRose;
      default:
        return AppColors.primaryDarkPurple;
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
