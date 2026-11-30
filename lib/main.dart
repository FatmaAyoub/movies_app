import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/di/getit_service_locator.dart';
import 'package:movies_app/features/auth/presentation/screens/login_screen.dart';
import 'package:movies_app/features/movie_details/presentation/screen/movie_details.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/resources/app_theme.dart';
import 'features/main_navigation/presentation/screen/home_screen.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/presentation/screen/browse_screen.dart';
import 'package:movies_app/features/update_profile/presentation/screens/update_profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/di/auth_di.dart';
import 'core/resources/app_theme.dart';
import 'core/resources/route_generator.dart';
import 'features/auth/presentation/screens/forget_password_screen.dart';
import 'features/onboarding/presentation/screen/onboarding_screen.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  await EasyLocalization.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final seenOnboarding = prefs.getBool('onboarding_seen') ?? false;
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  setupDependencies();

  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: MyApp(seenOnboarding: seenOnboarding),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool seenOnboarding;
  const MyApp({super.key, required this.seenOnboarding});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 892),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Movies',
          theme: AppTheme.theme,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          onGenerateRoute: RouteGenerator.onGenerate,
          initialRoute: seenOnboarding ? '/login' : '/onboarding',
          routes: {
            '/onboarding': (context) => const OnboardingScreen(),
            '/login': (context) => const LoginScreen(),
            '/forget-password': (context) => const ForgetPasswordScreen(),
             '/home': (context) => const HomeScreen(),
            '/movieDetails': (context) => const MovieDetails(),
          },
        );
      },
    );
  }
}