import 'dart:math';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../bottom_nav.dart';

class LoyaltyCardScreen extends StatefulWidget {
  const LoyaltyCardScreen({super.key});

  @override
  State<LoyaltyCardScreen> createState() => _LoyaltyCardScreenState();
}

class _LoyaltyCardScreenState extends State<LoyaltyCardScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flipCtrl;
  late final Animation<double> _flipAnim;
  bool _showBack = false;

  static const _myCode = '22BILLIARDCUES-USER-001';

  static const _statuses = [
    ('ROOKIE', 'START', '1%'),
    ('AMATEUR', '1500', '50%'),
    ('LEGEND', '5000', '100%'),
  ];

  static const _statusDesc = {
    'ROOKIE': 'Starting level for all new members.\nEnjoy 1% discount on every visit.',
    'AMATEUR': 'Reach 1500 points to unlock this level.\nGet 50% discount on bookings.',
    'LEGEND': 'The elite tier! 5000 points required.\nEnjoy 100% discount — you play for free!',
  };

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

  void _flipCard() {
    if (_showBack) {
      _flipCtrl.reverse();
    } else {
      _flipCtrl.forward();
    }
    setState(() => _showBack = !_showBack);
  }

  void _showStatusInfo(BuildContext context, (String, String, String) status) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1020),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(status.$1,
            style: const TextStyle(
                color: Color(0xFF00C2C8), fontWeight: FontWeight.bold)),
        content: Text(
          _statusDesc[status.$1] ?? '',
          style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85), fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it',
                style: TextStyle(color: Color(0xFF00C2C8))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
              child: Image.asset('assets/images/loyalty_bg.png',
                  fit: BoxFit.cover)),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text('Loyalty Card',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 20),
                  // Flip card
                  GestureDetector(
                    onTap: _flipCard,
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
                                  child: _buildCardBack(),
                                )
                              : _buildCardFront(),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      _showBack ? 'Tap card to hide QR' : 'Tap card to show QR',
                      style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.45),
                          fontSize: 12),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Spend 250 more to reach the next level',
                    style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 13),
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: const LinearProgressIndicator(
                      value: 0.0,
                      minHeight: 8,
                      backgroundColor: Color(0xFF2A2030),
                      color: Color(0xFF00C2C8),
                    ),
                  ),
                  const SizedBox(height: 20),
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
                  const SizedBox(height: 28),
                  // Status table header
                  Row(
                    children: [
                      _th('STATUS', flex: 2),
                      _th('REQUIREMENT', flex: 3),
                      _th('DISCOUNT', flex: 2),
                    ],
                  ),
                  const Divider(
                      color: Color(0xFF3A3040), height: 1, thickness: 1),
                  ...List.generate(_statuses.length, (i) {
                    final s = _statuses[i];
                    final isCurrent = i == 0;
                    return Column(
                      children: [
                        Material(
                          color: isCurrent
                              ? const Color(0xFF00C2C8).withValues(alpha: 0.08)
                              : Colors.transparent,
                          child: InkWell(
                            onTap: () => _showStatusInfo(context, s),
                            child: Row(
                              children: [
                                _td(s.$1, flex: 2, highlight: isCurrent),
                                _td(s.$2, flex: 3),
                                _td(s.$3, flex: 2),
                              ],
                            ),
                          ),
                        ),
                        if (i < _statuses.length - 1)
                          const Divider(
                              color: Color(0xFF2A2030),
                              height: 1,
                              thickness: 1),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 4),
    );
  }

  Widget _buildCardFront() {
    return AspectRatio(
      aspectRatio: 335 / 171,
      child: Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            'assets/images/loyalty_card.png',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('JAMES JONSON',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.8)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('STATUS: ROOKIE',
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 12)),
                    const SizedBox(height: 3),
                    Text('Discount: 1%       Cashback: 1%',
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 12,
          right: 14,
          child: Icon(Icons.qr_code_2,
              color: Colors.white.withValues(alpha: 0.5), size: 28),
        ),
      ],
      ),
    );
  }

  Widget _buildCardBack() {
    return AspectRatio(
      aspectRatio: 335 / 171,
      child: Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1020),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: const Color(0xFF00C2C8).withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: QrImageView(
              data: _myCode,
              version: QrVersions.auto,
              size: 110,
              backgroundColor: Colors.white,
            ),
          ),
          const SizedBox(width: 16),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('JAMES JONSON',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              const Text('ROOKIE',
                  style: TextStyle(
                      color: Color(0xFF00C2C8),
                      fontSize: 11,
                      fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Text('Show to staff\nto activate table',
                  style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.55),
                      fontSize: 11)),
            ],
          ),
        ],
      ),
      ),
    );
  }

  Widget _th(String text, {int flex = 1}) => Expanded(
        flex: flex,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(text,
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.45),
                  fontSize: 11,
                  fontWeight: FontWeight.bold)),
        ),
      );

  Widget _td(String text, {int flex = 1, bool highlight = false}) => Expanded(
        flex: flex,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Text(text,
              style: TextStyle(
                  color: highlight ? const Color(0xFF00C2C8) : Colors.white,
                  fontSize: 13,
                  fontWeight:
                      highlight ? FontWeight.bold : FontWeight.normal)),
        ),
      );
}
