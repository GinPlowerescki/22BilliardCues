import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _logoFadeCtrl;
  late final AnimationController _loaderFadeCtrl;
  late final AnimationController _rotateCtrl;
  late final Animation<double> _logoFade;
  late final Animation<double> _loaderFade;

  @override
  void initState() {
    super.initState();

    _logoFadeCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _loaderFadeCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _rotateCtrl =
        AnimationController(vsync: this, duration: const Duration(seconds: 1))
          ..repeat();

    _logoFade =
        CurvedAnimation(parent: _logoFadeCtrl, curve: Curves.easeIn);
    _loaderFade =
        CurvedAnimation(parent: _loaderFadeCtrl, curve: Curves.easeIn);

    // Phase 1 — logo fades in
    _logoFadeCtrl.forward();

    // Phase 2 — logo fades out, spinner fades in
    Future.delayed(const Duration(milliseconds: 1700), () {
      if (!mounted) return;
      _logoFadeCtrl.reverse();
      _loaderFadeCtrl.forward();
    });

    // Phase 3 — navigate
    Future.delayed(const Duration(milliseconds: 3200), () async {
      if (!mounted) return;
      final loggedIn = await AuthService.isLoggedIn();
      if (!mounted) return;
      if (loggedIn) {
        Navigator.pushReplacementNamed(context, '/menu');
      } else {
        final seen = await AuthService.isOnboardingSeen();
        if (!mounted) return;
        Navigator.pushReplacementNamed(
            context, seen ? '/login' : '/onboarding');
      }
    });
  }

  @override
  void dispose() {
    _logoFadeCtrl.dispose();
    _loaderFadeCtrl.dispose();
    _rotateCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/splash_bg.png', fit: BoxFit.cover),

          // ── Phase 1: Logo ───────────────────────────────────────────
          FadeTransition(
            opacity: _logoFade,
            child: Center(
              child: Image.asset(
                'assets/images/splash_logo.png',
                width: size.width * 0.55,
              ),
            ),
          ),

          // ── Phase 2: Spinner ────────────────────────────────────────
          FadeTransition(
            opacity: _loaderFade,
            child: Center(
              child: RotationTransition(
                turns: _rotateCtrl,
                child: const SizedBox(
                  width: 52,
                  height: 52,
                  child: CircularProgressIndicator(
                    color: Color(0xFF00C2C8),
                    strokeWidth: 3,
                    strokeCap: StrokeCap.round,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
