import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/di/getit_service_locator.dart';
import 'package:movies_app/features/auth/presentation/screens/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/resources/app_theme.dart';
import 'core/resources/route_generator.dart';
import 'features/auth/presentation/screens/forget_password_screen.dart';
import 'features/main_navigation/presentation/screen/home_screen.dart';
import 'features/onboarding/presentation/screen/onboarding_screen.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final seenOnboarding = prefs.getBool('onboarding_seen') ?? false;
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  setupDependencies();

  final isLoggedIn = FirebaseAuth.instance.currentUser != null;
  final String initialRoute = !seenOnboarding
      ? '/onboarding'
      : (isLoggedIn ? '/home' : '/login');

  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: MyApp(initialRoute: initialRoute),
    ),
  );
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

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
          // initialRoute: '/home',
          routes: {
            '/onboarding': (context) => const OnboardingScreen(),
            '/forget-password': (context) => const ForgetPasswordScreen(),
            '/home': (context) => const HomeScreen(),
          },
        );
      },
    );
  }
}