import 'package:flutter/material.dart';
import 'package:movies_app/features/auth/presentation/screens/login_screen.dart';
import 'package:movies_app/features/auth/presentation/screens/register_screen.dart';
import '../di/getit_service_locator.dart';
import 'routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/di/auth_di.dart';
import 'package:movies_app/features/auth/presentation/cubit/auth_cubit.dart';

abstract final class RouteGenerator {
  static Route<dynamic> onGenerate(RouteSettings settings) {
    switch (settings.name) {
    
     case Routes.login:
  return MaterialPageRoute(
    builder: (_) => BlocProvider(
      create: (_) => getIt<AuthCubit>(),
      child: const LoginScreen(),
    ),
    settings: settings,
  );
case Routes.register:
  return MaterialPageRoute(
    builder: (_) => BlocProvider(
      create: (_) => getIt<AuthCubit>(),
      child: const RegisterScreen(),
    ),
    settings: settings,
  );
case Routes.home: 
  return MaterialPageRoute(
    builder: (_) => const Scaffold(body: Center(child: Text('Home'))),
    settings: settings,
  );
     
     
      default:
        return _unDefinedRoute();
    }
  }

  static Route<dynamic> _unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => const Scaffold(
        body: Center(child: Text('Route not found')),
      ),
    );
  }
}


