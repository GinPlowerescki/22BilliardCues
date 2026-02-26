import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../services/auth_service.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _ctrl = PageController();
  int _page = 0;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _goToLogin() async {
    await AuthService.setOnboardingSeen();
    if (mounted) Navigator.pushReplacementNamed(context, '/login');
  }

  void _next() {
    if (_page < 2) {
      _ctrl.nextPage(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut);
    } else {
      _goToLogin();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset('assets/images/menu_bg.png', fit: BoxFit.cover),
          ),
          PageView(
            controller: _ctrl,
            onPageChanged: (i) => setState(() => _page = i),
            children: const [_Page1(), _Page2(), _Page3()],
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SmoothPageIndicator(
                      controller: _ctrl,
                      count: 3,
                      effect: ExpandingDotsEffect(
                        dotColor: Colors.white.withValues(alpha: 0.3),
                        activeDotColor: const Color(0xFF00C2C8),
                        dotHeight: 8,
                        dotWidth: 8,
                        expansionFactor: 3,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: _goToLogin,
                          child: Text(
                            'Skip',
                            style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.55),
                                fontSize: 15),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: _next,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF00C2C8),
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 36, vertical: 14),
                          ),
                          child: Text(
                            _page == 2 ? 'Get Started' : 'Next',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Shared image widget ────────────────────────────────────────────────────
class _OnboardingImage extends StatelessWidget {
  final String asset;
  const _OnboardingImage(this.asset);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final small = size.height < 700;
    final maxSize = small
        ? (size.width - 48).clamp(0.0, 210.0)
        : (size.width - 48).clamp(0.0, 320.0);
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(
          asset,
          width: maxSize,
          height: maxSize,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

// ── Page 1 ─────────────────────────────────────────────────────────────────
class _Page1 extends StatelessWidget {
  const _Page1();

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final small = h < 700;
    return Padding(
      padding: EdgeInsets.fromLTRB(24, small ? 36.0 : 60.0, 24, small ? 120.0 : 160.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Welcome to',
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: small ? 14.0 : 16.0)),
          const SizedBox(height: 4),
          RichText(
            text: TextSpan(
              style: TextStyle(
                  fontSize: small ? 24.0 : 28.0,
                  fontWeight: FontWeight.bold),
              children: const [
                TextSpan(
                    text: '22 Billiard',
                    style: TextStyle(color: Colors.white)),
                TextSpan(
                    text: 'Cues',
                    style: TextStyle(color: Color(0xFFEF4A4C))),
              ],
            ),
          ),
          SizedBox(height: small ? 4.0 : 6.0),
          Text('Master the Table',
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: small ? 12.0 : 14.0)),
          SizedBox(height: small ? 16.0 : 28.0),
          const _OnboardingImage('assets/images/onboarding_1.png'),
          SizedBox(height: small ? 12.0 : 20.0),
          Text('Book tables in seconds and track\nyour progress.',
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: small ? 13.0 : 14.0),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

// ── Page 2 ─────────────────────────────────────────────────────────────────
class _Page2 extends StatelessWidget {
  const _Page2();

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final small = h < 700;
    return Padding(
      padding: EdgeInsets.fromLTRB(24, small ? 36.0 : 60.0, 24, small ? 120.0 : 160.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Exclusive Perks',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: small ? 22.0 : 26.0,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: small ? 16.0 : 28.0),
          const _OnboardingImage('assets/images/onboarding_2.png'),
          SizedBox(height: small ? 12.0 : 20.0),
          Text('Get double bonuses and special\nnight rates.',
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: small ? 13.0 : 14.0),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

// ── Page 3 ─────────────────────────────────────────────────────────────────
class _Page3 extends StatelessWidget {
  const _Page3();

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final small = h < 700;
    return Padding(
      padding: EdgeInsets.fromLTRB(24, small ? 36.0 : 60.0, 24, small ? 120.0 : 160.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Unlock Rewards',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: small ? 22.0 : 26.0,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: small ? 16.0 : 28.0),
          const _OnboardingImage('assets/images/onboarding_3.png'),
          SizedBox(height: small ? 12.0 : 20.0),
          Text('Complete challenges and level up\nyour loyalty status.',
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: small ? 13.0 : 14.0),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
