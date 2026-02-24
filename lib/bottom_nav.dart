import 'package:flutter/material.dart';

const Color kBg = Color(0xFF0D0810);
const Color kAccent = Color(0xFF00C2C8);
const Color kCard = Color(0xFF1A1020);

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  const AppBottomNav({super.key, required this.currentIndex});

  static const _routes = [
    '/promotions',
    '/booking',
    '/menu',
    '/qr',
    '/loyalty',
  ];

  static const _active = [
    'assets/images/nav_promotions_active.png',
    'assets/images/nav_tournaments_active.png',
    'assets/images/nav_home_active.png',
    'assets/images/nav_qr_active.png',
    'assets/images/nav_profile_active.png',
  ];

  static const _inactive = [
    'assets/images/nav_promotions_inactive.png',
    'assets/images/nav_tournaments_inactive.png',
    'assets/images/nav_home_inactive.png',
    'assets/images/nav_qr_inactive.png',
    'assets/images/nav_profile_inactive.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kBg,
        border: Border(
          top: BorderSide(color: Colors.white.withValues(alpha: 0.1), width: 0.5),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(5, (i) {
              return GestureDetector(
                onTap: () {
                  if (i == currentIndex) return;
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    _routes[i],
                    (r) => false,
                  );
                },
                behavior: HitTestBehavior.opaque,
                child: SizedBox(
                  width: 64,
                  child: Center(
                    child: Image.asset(
                      i == currentIndex ? _active[i] : _inactive[i],
                      width: 28,
                      height: 28,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
