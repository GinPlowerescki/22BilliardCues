import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../bottom_nav.dart';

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

  void _showDetails(BuildContext context, int index) {
    final promo = _promos[index];
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1020),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(promo.$1,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(promo.$3,
                style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.75),
                    fontSize: 15)),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/booking');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00C2C8),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Book a Table',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
              child: Image.asset('assets/images/menu_bg.png',
                  fit: BoxFit.cover)),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
                  child: Text(
                    'PROMO',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _ctrl,
                    itemCount: _promos.length,
                    itemBuilder: (_, i) => GestureDetector(
                      onTap: () => _showDetails(context, i),
                      child: _PromoCard(
                        title: _promos[i].$1,
                        desc: _promos[i].$2,
                        image: _promos[i].$4,
                      ),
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
        ],
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 0),
    );
  }
}

class _PromoCard extends StatelessWidget {
  final String title;
  final String desc;
  final String image;

  const _PromoCard(
      {required this.title, required this.desc, required this.image});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset(image,
                      fit: BoxFit.cover, width: double.infinity),
                ),
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00C2C8),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text('Tap for details',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 11,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(title,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(desc,
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7), fontSize: 14),
              textAlign: TextAlign.center),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
