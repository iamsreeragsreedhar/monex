import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:monex/feature/Auth/Presentation/Login.dart';
import 'package:monex/feature/Auth/Presentation/password_reset.dart';
import 'package:monex/feature/Auth/Presentation/sign_up.dart';
import 'package:monex/feature/onboarding.dart';
import 'package:monex/feature/splash_screen/splash_screen.dart';
import 'package:monex/feature/splash_screen/testscreen.dart';
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final GoRouter routes = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
    GoRoute(path: '/onBoarding', builder: (context, state) => const Onboarding()),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/Signup', builder: (context, state) => const SignupScreen()),
    GoRoute(path: '/passwordreset', builder: (context, state) => const passWordReset()),

    ////////////test
    GoRoute(path: '/test', builder: (context, state) => const Testscreen()),
  ],
);
