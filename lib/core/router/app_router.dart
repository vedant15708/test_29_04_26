import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_29_04_26/feature/home_main/book/presentation/pages/book_screen.dart';
import '../../feature/auth/login/presentation/pages/login_screen.dart';
import '../../feature/auth/register/presentation/pages/signup_screen.dart';
import '../../feature/home_main/book/domain/trip_type.dart';
import '../../feature/home_main/bording_pass/presentation/pages/boarding_pass_screen.dart';
import '../../feature/home_main/flight/presentation/pages/select_flight.dart';
import '../../feature/home_main/home/presentation/pages/home_screen.dart';
import 'app_routes.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.register,
    routes: [
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.book,
        builder: (context, state) => const BookScreen(),
      ),
      GoRoute(
        path: AppRoutes.flight,
        builder: (context, state) {
          final tripType = state.extra as TripType?;
          return SelectFlightScreen(tripType: tripType ?? TripType.oneWay);
        },
      ),
      GoRoute(
        path: AppRoutes.boardingPass,
        builder: (context, state) => const BoardingPassScreen(),
      ),
    ],
  );
});
