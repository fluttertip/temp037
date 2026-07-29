import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'firebase_options.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'features/auth/presentation/auth_provider.dart';
import 'features/quiz/presentation/quiz_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => QuizProvider()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'QuizMaster',
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.router(),
        builder: (context, child) {
          if (kIsWeb) {
            return _MobileContainer(child: child!);
          }
          return child!;
        },
      ),
    );
  }
}

/// Wraps the app in a mobile phone-sized container for web display.
class _MobileContainer extends StatefulWidget {
  final Widget child;
  const _MobileContainer({required this.child});

  @override
  State<_MobileContainer> createState() => _MobileContainerState();
}

class _MobileContainerState extends State<_MobileContainer> {
  String _timeString = '';

  @override
  void initState() {
    super.initState();
    _updateTime();
    Timer.periodic(const Duration(seconds: 30), (_) => _updateTime());
  }

  void _updateTime() {
    if (!mounted) return;
    final now = DateTime.now();
    final hour = now.hour == 0 ? 12 : (now.hour > 12 ? now.hour - 12 : now.hour);
    final minute = now.minute.toString().padLeft(2, '0');
    final ampm = now.hour >= 12 ? 'PM' : 'AM';
    setState(() {
      _timeString = '$hour:$minute $ampm';
    });
  }

  @override
  Widget build(BuildContext context) {
    const double phoneWidth = 393;
    const double phoneHeight = 852;
    const double statusBarHeight = 48;
    const double notchWidth = 110;
    const double notchHeight = 26;
    const double cornerRadius = 44;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SizedBox(
          width: phoneWidth,
          height: phoneHeight,
          child: ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(cornerRadius)),
            child: Stack(
              children: [
                // App content with top padding so it starts below status bar
                Padding(
                  padding: const EdgeInsets.only(top: statusBarHeight + 4),
                  child: widget.child,
                ),

                // Subtle status bar overlay
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: statusBarHeight,
                    color: Colors.transparent,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // Dynamic Island / notch
                        Positioned(
                          top: 9,
                          left: (phoneWidth - notchWidth) / 2,
                          child: Container(
                            width: notchWidth,
                            height: notchHeight,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1C1C1E),
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                        // Real time
                        Positioned(
                          top: 14,
                          left: 22,
                          child: Text(
                            _timeString,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                        // Status icons
                        Positioned(
                          top: 15,
                          right: 16,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _statusIcon(Icons.signal_cellular_alt, 11),
                              const SizedBox(width: 4),
                              _statusIcon(Icons.wifi, 11),
                              const SizedBox(width: 5),
                              _batteryIcon(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Subtle home indicator
                Positioned(
                  bottom: 7,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      width: 118,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _statusIcon(IconData icon, double size) {
    return Icon(icon, color: Colors.white, size: size);
  }

  Widget _batteryIcon() {
    return SizedBox(
      width: 21,
      height: 10,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 1),
              borderRadius: BorderRadius.circular(2),
            ),
            padding: const EdgeInsets.all(1.5),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                width: 11,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ),
          ),
          Positioned(
            right: -2.5,
            top: 2.5,
            child: Container(
              width: 2,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(1),
                  bottomRight: Radius.circular(1),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}