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
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 8, 0, 20),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 260,
              height: 38,
              child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1A1020),
                borderRadius: BorderRadius.circular(19),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.12),
                  width: 0.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.45),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(5, (i) {
                  final isActive = i == currentIndex;
                  return GestureDetector(
                    onTap: () {
                      if (isActive) return;
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        _routes[i],
                        (r) => false,
                      );
                    },
                    behavior: HitTestBehavior.opaque,
                    child: SizedBox(
                      width: 30,
                      height: 38,
                      child: Center(
                        child: Image.asset(
                          isActive ? _active[i] : _inactive[i],
                          width: 18,
                          height: 18,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          ],
        ),
      ),
    );
  }
}
