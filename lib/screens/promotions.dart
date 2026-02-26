import 'dart:math';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../bottom_nav.dart';
import '../widgets/back_btn.dart';

class PromotionsScreen extends StatefulWidget {
  const PromotionsScreen({super.key});

  @override
  State<PromotionsScreen> createState() => _PromotionsScreenState();
}

class _PromotionsScreenState extends State<PromotionsScreen> {
  final _ctrl = PageController(viewportFraction: 0.92);

  static const _promos = [
    (
      'Double Break',
      'Second hour is on us!',
      'Play 1 hour, get the 2nd hour free!\nValid Mon–Thu, all day.',
      'assets/images/promo_double_break.png',
    ),
    (
      'Iron Friday',
      'Discounts after 18:00 on Fridays.',
      'Get 20% off every Friday after 18:00.\nOnly for advance bookings.',
      'assets/images/promo_iron_friday.png',
    ),
    (
      'Night Glow',
      'Exclusive rates for night games on weekdays.',
      'Neon light tables from 22:00 to 06:00.\nWeekdays only. Special night rates.',
      'assets/images/promo_night_glow.png',
    ),
    (
      'Table for Two',
      'Special price for couples.',
      'Bring a friend and pay for one!\nValid on weekends. Limited slots.',
      'assets/images/promo_table_for_two.png',
    ),
  ];

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          SizedBox.expand(
              child: Image.asset('assets/images/menu_bg.png',
                  fit: BoxFit.cover)),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                  child: Row(
                    children: [
                      const BackBtn(),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'PROMO',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _ctrl,
                    itemCount: _promos.length,
                    itemBuilder: (_, i) => _PromoCard(
                      title: _promos[i].$1,
                      desc: _promos[i].$2,
                      details: _promos[i].$3,
                      image: _promos[i].$4,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SmoothPageIndicator(
                  controller: _ctrl,
                  count: _promos.length,
                  effect: const ExpandingDotsEffect(
                    dotHeight: 8,
                    dotWidth: 8,
                    activeDotColor: Color(0xFF00C2C8),
                    dotColor: Color(0xFF3A3040),
                    spacing: 6,
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 0),
    );
  }
}

class _PromoCard extends StatefulWidget {
  final String title;
  final String desc;
  final String details;
  final String image;

  const _PromoCard({
    required this.title,
    required this.desc,
    required this.details,
    required this.image,
  });

  @override
  State<_PromoCard> createState() => _PromoCardState();
}

class _PromoCardState extends State<_PromoCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flipCtrl;
  late final Animation<double> _flipAnim;
  bool _showBack = false;

  @override
  void initState() {
    super.initState();
    _flipCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _flipAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _flipCtrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _flipCtrl.dispose();
    super.dispose();
  }

  void _flip() {
    if (_showBack) {
      _flipCtrl.reverse();
    } else {
      _flipCtrl.forward();
    }
    setState(() => _showBack = !_showBack);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AspectRatio(
            aspectRatio: 1.0,
            child: GestureDetector(
              onTap: _flip,
              child: AnimatedBuilder(
                animation: _flipAnim,
                builder: (_, __) {
                  final angle = _flipAnim.value * pi;
                  final isBack = angle > pi / 2;
                  return Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateY(angle),
                    child: isBack
                        ? Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.identity()..rotateY(pi),
                            child: _buildBack(context),
                          )
                        : _buildFront(),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(widget.title,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(widget.desc,
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7), fontSize: 16),
              textAlign: TextAlign.center),
          const SizedBox(height: 6),
          Text(
            _showBack ? 'Tap to flip back' : 'Tap to see details',
            style: TextStyle(
                color: Colors.white.withValues(alpha: 0.4), fontSize: 11),
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  Widget _buildFront() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Image.asset(widget.image,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity),
    );
  }

  Widget _buildBack(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1020),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
            color: const Color(0xFF00C2C8).withValues(alpha: 0.4)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF00C2C8).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: const Color(0xFF00C2C8).withValues(alpha: 0.5)),
            ),
            child: const Text('PROMO',
                style: TextStyle(
                    color: Color(0xFF00C2C8),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5)),
          ),
          const SizedBox(height: 14),
          Text(widget.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(widget.details,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.75),
                  fontSize: 15,
                  height: 1.5)),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/booking'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00C2C8),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Book a Table',
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
