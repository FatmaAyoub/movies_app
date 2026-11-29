import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/di/getit_service_locator.dart';
import 'package:movies_app/features/auth/presentation/screens/login_screen.dart';
import 'package:movies_app/features/update_profile/presentation/screens/update_profile_screen.dart';

import 'core/resources/app_theme.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  setupDependencies();
  runApp(
    EasyLocalization(
        supportedLocales: const [
            Locale('en'),
            Locale('ar'),
        ],
        path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: const Locale('en'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Movies',
          theme: AppTheme.theme,

          locale: context.locale,
           supportedLocales: context.supportedLocales,
          localizationsDelegates: context.localizationDelegates,
          //initialRoute: '/login',
          home: UpdateProfileScreen(avatarId: 4,name: 'yara',phone: '01558842424',),
          //routes: {
          //  '/login': (context) => const LoginScreen(),
          //},
        );
      },
    );
  }
}