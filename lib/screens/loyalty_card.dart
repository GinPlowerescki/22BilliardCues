import 'dart:math';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../bottom_nav.dart';
import '../services/auth_service.dart';
import '../widgets/back_btn.dart';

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
  String _nick = '';
  String _myCode = '';

  // current points out of 1500 (next level)
  static const double _points = 450;
  static const double _nextLevel = 1500;

  static const _statuses = [
    ('ROOKIE', 'START', '1%'),
    ('AMATEUR', '1500', '50%'),
    ('LEGEND', '5000', '100%'),
  ];

  static const _statusDesc = {
    'ROOKIE':
        'Starting level for all new members.\nEnjoy 1% discount on every visit.',
    'AMATEUR':
        'Reach 1500 points to unlock this level.\nGet 50% discount on bookings.',
    'LEGEND':
        'The elite tier! 5000 points required.\nEnjoy 100% discount — you play for free!',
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
    _loadNick();
  }

  Future<void> _loadNick() async {
    final nick = await AuthService.getNick();
    final code = await AuthService.getUserCode();
    if (mounted) {
      setState(() {
        _nick = nick ?? '';
        _myCode = code;
      });
    }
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
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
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
    final toNext = (_nextLevel - _points).toInt();
    final progress = _points / _nextLevel;

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          SizedBox.expand(
              child: Image.asset('assets/images/loyalty_bg.png',
                  fit: BoxFit.cover)),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const BackBtn(),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Loyalty Card',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          await Navigator.pushNamed(context, '/profile');
                          _loadNick();
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1020),
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: const Color(0xFF00C2C8)
                                    .withValues(alpha: 0.4)),
                          ),
                          child: const Icon(Icons.person_outline,
                              color: Color(0xFF00C2C8), size: 22),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // ── Flip card ──────────────────────────────────────────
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
                                  transform:
                                      Matrix4.identity()..rotateY(pi),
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
                      _showBack
                          ? 'Tap card to hide QR'
                          : 'Tap card to show QR',
                      style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.4),
                          fontSize: 12),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── Progress ───────────────────────────────────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Progress to AMATEUR',
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontSize: 13),
                      ),
                      Text(
                        '${_points.toInt()} / ${_nextLevel.toInt()} pts',
                        style: const TextStyle(
                            color: Color(0xFF00C2C8),
                            fontSize: 13,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: progress),
                      duration: const Duration(milliseconds: 900),
                      curve: Curves.easeOut,
                      builder: (_, value, __) => LinearProgressIndicator(
                        value: value,
                        minHeight: 8,
                        backgroundColor: const Color(0xFF2A2030),
                        color: const Color(0xFF00C2C8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Spend $toNext more points to reach AMATEUR',
                    style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.5),
                        fontSize: 12),
                  ),

                  const SizedBox(height: 20),

                  // ── Book button ────────────────────────────────────────
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/booking'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00C2C8),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        padding:
                            const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Book a Table',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // ── Status table ───────────────────────────────────────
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
                              ? const Color(0xFF00C2C8)
                                  .withValues(alpha: 0.08)
                              : Colors.transparent,
                          child: InkWell(
                            onTap: () =>
                                _showStatusInfo(context, s),
                            child: Row(
                              children: [
                                _td(s.$1,
                                    flex: 2, highlight: isCurrent),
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
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 4),
    );
  }

  // ── Card front ─────────────────────────────────────────────────────────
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
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (_nick.isNotEmpty)
                          Text(
                            _nick.toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        const SizedBox(height: 6),
                        const Text(
                          'STATUS: ROOKIE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.3,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Discount: 1%',
                          style: TextStyle(color: Colors.white, fontSize: 13),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Cashback: 1%',
                          style: TextStyle(color: Colors.white, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  Image.asset(
                    'assets/images/menu_logo.png',
                    width: 76,
                    height: 76,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Card back ──────────────────────────────────────────────────────────
  Widget _buildCardBack() {
    return AspectRatio(
      aspectRatio: 335 / 171,
      child: Container(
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
                size: 100,
                backgroundColor: Colors.white,
              ),
            ),
            const SizedBox(width: 18),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_nick.isNotEmpty) ...[
                  Text(
                    _nick,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                ],
                const Text(
                  'ROOKIE',
                  style: TextStyle(
                      color: Color(0xFF00C2C8),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1),
                ),
                const SizedBox(height: 6),
                Text(
                  'Show to staff\nto activate\nyour table',
                  style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 12,
                      height: 1.5),
                ),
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

  Widget _td(String text, {int flex = 1, bool highlight = false}) =>
      Expanded(
        flex: flex,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Text(text,
              style: TextStyle(
                  color: highlight
                      ? const Color(0xFF00C2C8)
                      : Colors.white,
                  fontSize: 13,
                  fontWeight: highlight
                      ? FontWeight.bold
                      : FontWeight.normal)),
        ),
      );
}
