# STATE.md

## Project Status — 2026-07-29

### What's been done

**Complete restructure to feature-first Clean Architecture**
- Core layer: theme (colors, text styles, theme data), utilities (Result pattern), widgets (shimmer loading), router (go_router with FirebaseAuth redirect)
- Auth feature: data layer (AuthService with email/password only, Result<T> typed), presentation layer (AuthProvider, LoginScreen, SignUpScreen, AuthStateChecker, EmailVerificationScreen)
- Quiz feature: data layer (QuizService fetching categories and questions from Firestore), presentation layer (QuizProvider, HomeScreen with category grid, QuizScreen with animated option tiles, ResultScreen with score display)
- Profile feature: ProfileScreen with user info and sign-out
- Splash feature: SplashScreen with Lottie animations
- Leaderboard feature: LeaderboardScreen with podium (top 3) and ranked list (mock data)

**Routing**
- go_router with `AuthRouterNotifier` (ChangeNotifier listening to `FirebaseAuth.authStateChanges()`)
- Redirect: unauthenticated users blocked from home/quiz/result/profile/achievements/history/daily-challenge
- Auth routes allowed: /, /login, /signup, /auth-state
- `/home` now hosts `MainShell` with BottomNavigationBar (Home, Leaderboard, Profile tabs)

**Google Sign-In removed**
- App uses email/password only

**Mobile container on web — polished**
- `_MobileContainer` is now a `StatefulWidget` with `Timer.periodic` to show **real time** (12h AM/PM format, updated every 30s)
- Status bar height: 48px, notch (Dynamic Island): 110×26px in dark grey #1C1C1E
- Signal/wifi/battery icons are compact (11px) and positioned on the right — non-interfering
- App content padded below the status bar area so nothing is hidden
- Home indicator: 118×4 subtle white bar at bottom

**Email verification screen restored**
- Route `/email-verification` is fully functional after login redirect

**New features added**

| Feature | File | Description |
|---------|------|-------------|
| **Leaderboard** | `lib/features/leaderboard/presentation/leaderboard_screen.dart` | Podium (1st gold, 2nd silver, 3rd bronze) + 10 ranked rows (mock data) |
| **Bottom Navigation** | `lib/features/home/presentation/main_shell.dart` | Home / Leaderboard / Profile tabs with animated slide+fade |
| **Achievements** | `lib/features/achievements/presentation/achievements_screen.dart` | 8 achievements in 2×4 grid, 4 unlocked (golden border), 4 locked (greyed), gradient header with progress ring (UI only, mock data) |
| **Quiz History** | `lib/features/history/presentation/history_screen.dart` | 3 stat cards (avg score, passed, streak) + scrollable list of 8 past results with pass/fail indicators (UI only, mock data) |
| **Daily Challenge** | `lib/features/daily_challenge/presentation/daily_challenge_screen.dart` | Orange gradient hero, timer countdown, challenge details, "Start Challenge" button navigates to /quiz (UI only) |
| **Quick Actions** | `lib/features/quiz/presentation/home/home_screen.dart` | Row of 3 cards (Achievements, History, Daily) at top of home screen with route navigation |

**Text styles**
- Added `titleSmall` (13px, w500) for card titles
- Added `titleMedium` (14px, w500) for leaderboard rows

**File structure (lib/)**
```
lib/
├── core/
│   ├── router/app_router.dart
│   ├── theme/
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   └── app_theme.dart
│   ├── utils/result.dart
│   └── widgets/app_loading.dart
├── features/
│   ├── achievements/presentation/achievements_screen.dart
│   ├── auth/
│   │   ├── data/auth_service.dart
│   │   └── presentation/
│   │       ├── auth_provider.dart
│   │       ├── auth_state_checker.dart
│   │       ├── email_verification_screen.dart
│   │       ├── login_screen.dart
│   │       └── signup_screen.dart
│   ├── daily_challenge/presentation/daily_challenge_screen.dart
│   ├── history/presentation/history_screen.dart
│   ├── home/presentation/main_shell.dart
│   ├── leaderboard/presentation/leaderboard_screen.dart
│   ├── profile/presentation/profile_screen.dart
│   ├── quiz/
│   │   ├── data/quiz_service.dart
│   │   └── presentation/
│   │       ├── quiz_provider.dart
│   │       ├── home/home_screen.dart
│   │       ├── quiz/quiz_screen.dart
│   │       └── result/result_screen.dart
│   └── splash/presentation/splash_screen.dart
├── firebase_options.dart
└── main.dart
```

### What's left
- [ ] Migrate `withOpacity` to `.withValues()` for Flutter 3.27+ compatibility
- [ ] Add forgot password flow
- [ ] Phone number authentication
- [ ] Empty state illustrations
- [ ] Quiz timer per question
- [ ] User quiz history (save scores to Firestore)
- [ ] Wire achievements/history/daily-challenge to real data (Firestore + logic)
- [ ] Deploy updated build to Vercel

### Next concrete step
Run `flutter analyze` and `flutter build web` to verify production build succeeds.