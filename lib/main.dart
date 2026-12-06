import 'package:flutter/material.dart';
import 'package:islami_app/core/theme/app_theme_manager.dart';
import 'package:islami_app/modules/hadeth/hadeth_details_view.dart';
import 'package:islami_app/modules/layout/pages/layout_view.dart';
import 'package:islami_app/modules/quran/quran_details_view.dart';
import 'package:islami_app/modules/splash/pages/splash_view.dart';

import 'modules/onBoadring/onboarding_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppThemeManager.getThemeData(),
      debugShowCheckedModeBanner: false,
      initialRoute: SplashView.routeName,
      routes: {
        SplashView.routeName: (context) => SplashView(),
        OnboardingView.routeName: (context) => OnboardingView(),
        LayoutView.routeName: (context) => LayoutView(),
        QuranDetailsView.routeName: (context) => QuranDetailsView(),
        HadethDetailsView.routeName: (context) => HadethDetailsView(),
      },
    );
  }
}
