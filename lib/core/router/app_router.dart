import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../features/splash/presentation/splash_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/signup_screen.dart';
import '../../features/auth/presentation/auth_state_checker.dart';
import '../../features/auth/presentation/email_verification_screen.dart';
import '../../features/home/presentation/main_shell.dart';
import '../../features/quiz/presentation/quiz/quiz_screen.dart';
import '../../features/quiz/presentation/result/result_screen.dart';
import '../../features/achievements/presentation/achievements_screen.dart';
import '../../features/history/presentation/history_screen.dart';
import '../../features/daily_challenge/presentation/daily_challenge_screen.dart';

class AppRouter {
  AppRouter._();

  static final _rootNavigatorKey = GlobalKey<NavigatorState>();

  /// Global auth state notifier for router redirects.
  static final AuthRouterNotifier authNotifier = AuthRouterNotifier();

  static GoRouter router() {
    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: '/',
      debugLogDiagnostics: false,
      refreshListenable: authNotifier,
      redirect: (context, state) {
        final isLoggedIn = authNotifier.isLoggedIn;
        final path = state.matchedLocation;

        final isAuthRoute = path == '/' ||
            path == '/login' ||
            path == '/signup' ||
            path == '/auth-state';

        // Allow logged-in users to access all routes
        if (isLoggedIn) {
          return null;
        }

        // Not logged in — only allow auth routes
        if (!isAuthRoute) {
          return '/login';
        }

        return null;
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/signup',
          builder: (context, state) => const SignUpScreen(),
        ),
        GoRoute(
          path: '/auth-state',
          builder: (context, state) => const AuthStateChecker(),
        ),
        GoRoute(
          path: '/email-verification',
          builder: (context, state) => const EmailVerificationScreen(),
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) => const MainShell(),
        ),
        GoRoute(
          path: '/quiz',
          builder: (context, state) => const QuizScreen(),
        ),
        GoRoute(
          path: '/result',
          builder: (context, state) => const ResultScreen(),
        ),
        GoRoute(
          path: '/achievements',
          builder: (context, state) => const AchievementsScreen(),
        ),
        GoRoute(
          path: '/history',
          builder: (context, state) => const HistoryScreen(),
        ),
        GoRoute(
          path: '/daily-challenge',
          builder: (context, state) => const DailyChallengeScreen(),
        ),
      ],
    );
  }
}

/// ChangeNotifier that listens to FirebaseAuth state changes
/// and notifies GoRouter to re-evaluate redirects.
class AuthRouterNotifier extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  AuthRouterNotifier() {
    FirebaseAuth.instance.authStateChanges().listen((user) {
      _isLoggedIn = user != null;
      notifyListeners();
    });
  }
}