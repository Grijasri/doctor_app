import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../presentation/doctor_details/doctor_detail_screen.dart';
import '../presentation/doctors/doctors_screen.dart';
import '../presentation/home/home_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String doctors = '/doctors';
  static const String doctorDetail = '/doctors/:id';

  static String detailPath(String id) => '/doctors/$id';
}

CustomTransitionPage<void> _fadeSlide(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 320),
    reverseTransitionDuration: const Duration(milliseconds: 260),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.06, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      pageBuilder: (context, state) => _fadeSlide(
        state,
        HomeScreen(
          onOpenDoctors: () => context.push(AppRoutes.doctors),
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.doctors,
      pageBuilder: (context, state) => _fadeSlide(
        state,
        DoctorsScreen(
          onBack: () => context.pop(),
          onOpenDoctor: (doctor) =>
              context.push(AppRoutes.detailPath(doctor.id)),
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.doctorDetail,
      pageBuilder: (context, state) => _fadeSlide(
        state,
        DoctorDetailScreen(
          doctorId: state.pathParameters['id'],
          onBack: () => context.pop(),
        ),
      ),
    ),
  ],
);