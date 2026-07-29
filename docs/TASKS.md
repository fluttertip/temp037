# TASKS.md

## Done
- [x] Restructure to feature-first Clean Architecture
- [x] Replace old routing with go_router + auth redirect guard
- [x] Add shimmer, google_fonts, cached_network_image, flutter_animate, lottie
- [x] Auth: email/password sign in, sign up, email verification
- [x] Quiz: category grid from Firestore, question flow with option selection
- [x] Profile: user display & sign-out
- [x] Splash: Lottie animations (quizstartscreen + txtanimation)
- [x] Modern UI: gradients, animations, haptics, shimmer loading, styled errors
- [x] Remove all dead code
- [x] **Remove Google sign-in** (auth_service, auth_provider, login/signup screens)
- [x] **Add mobile container on web** (iPhone 14 Pro 393×852 with notch overlay)
- [x] **Email verification screen** restored and working
- [x] **Splash screen** uses both `quizstartscreen.json` and `txtanimation.json`

## In Progress
- [ ] Migrate withOpacity to .withValues()
- [ ] Add forgot password flow
- [ ] Phone number authentication
- [ ] Empty state illustrations
- [ ] Quiz timer per question
- [ ] User quiz history (Firestore scores)
- [ ] Deploy updated build to Vercel