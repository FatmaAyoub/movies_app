import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/features/auth/presentation/screens/login_screen.dart';

import 'core/resources/app_theme.dart';
import 'features/auth/presentation/screens/forget_password_screen.dart';

void main() {
  runApp(const MyApp());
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
          initialRoute: '/forget-password',
          routes: {
            '/login': (context) => const LoginScreen(),
            '/forget-password': (context) => const ForgetPasswordScreen(),
          },
        );
      },
    );
  }
}