# STATE.md

## Project Status — 2026-07-30

### What's been done this session

**1. Result screen overflow fixed**
- `ResultScreen` body was using `Column` directly inside `Scaffold` — caused "bottom overflow by 80px" yellow error
- **Fix:** Wrapped everything in `SingleChildScrollView` + moved buttons outside `Column` so content scrolls when space is tight
- Also replaced `withOpacity` → `withValues(alpha:)` to eliminate Flutter 3.27+ deprecation warnings in result_screen, quiz_screen, and home_screen

**2. Demo credentials pre-filled on login**
- `AuthProvider` now initializes `loginEmailController` with `text: 'testeingemail@gmail.com'` and `loginPasswordController` with `text: 'HEkmFDlfhZVdjJ92'`
- Password field is **visible by default** (`_obscurePassword = false`) so credentials can be read at a glance
- Anyone visiting the hosted link can tap "Sign In" immediately — no sign-up required
- Firebase user `testeingemail@gmail.com` exists and is ready

**3. User's main.dart preserved**
- The custom Vercel-hosting version of `main.dart` (`_DesktopPhonePreview`, `_PhoneStatusBar` with real time) was **not touched**

### What's left
- [ ] Migrate remaining `withOpacity` to `.withValues()` in untouched files (profile_screen, signup_screen, email_verification_screen, main.dart)
- [ ] Add forgot password flow
- [ ] Phone number authentication
- [ ] Empty state illustrations
- [ ] Quiz timer per question
- [ ] User quiz history (save scores to Firestore)
- [ ] Wire achievements/history/daily-challenge to real data (Firestore + logic)
- [ ] Deploy updated build to Vercel

### Next concrete step
Run `flutter analyze` and `flutter build web` to verify production build succeeds.