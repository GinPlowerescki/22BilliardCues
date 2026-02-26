import 'package:flutter/material.dart';
import '../bottom_nav.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  static const _items = [
    ('Promotions', '/promotions'),
    ('Price List', '/pricelist'),
    ('Book a Table', '/booking'),
    ('Rules', '/rules'),
    ('Tournaments', '/tournaments'),
    ('Loyalty Card', '/loyalty'),
    ('Live Score', '/livescore'),
    ('Quests', '/quests'),
  ];

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final small = h < 700;
    final nameSize = small ? 24.0 : 30.0;
    final logoH = small ? 56.0 : 72.0;
    final topGap = small ? 16.0 : 28.0;
    final belowName = small ? 12.0 : 18.0;
    final spacing = small ? 10.0 : 14.0;
    final aspect = small ? 2.7 : 2.4;
    final btnSize = small ? 14.0 : 16.0;

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset('assets/images/menu_bg.png', fit: BoxFit.cover),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: topGap),
                SizedBox(
                  height: logoH,
                  child: Image.asset(
                    'assets/images/menu_logo.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 8),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '22 Billiard',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: nameSize,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      TextSpan(
                        text: 'Cues',
                        style: TextStyle(
                          color: const Color(0xFFEF4A4C),
                          fontSize: nameSize,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: belowName),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: aspect,
                        mainAxisSpacing: spacing,
                        crossAxisSpacing: spacing,
                      ),
                      itemCount: _items.length,
                      itemBuilder: (_, i) => _AnimButton(
                        label: _items[i].$1,
                        route: _items[i].$2,
                        delay: i * 70,
                        fontSize: btnSize,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 2),
    );
  }
}

class _AnimButton extends StatefulWidget {
  final String label;
  final String route;
  final int delay;
  final double fontSize;

  const _AnimButton({
    required this.label,
    required this.route,
    required this.delay,
    required this.fontSize,
  });

  @override
  State<_AnimButton> createState() => _AnimButtonState();
}

class _AnimButtonState extends State<_AnimButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 450));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.35), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: GestureDetector(
          onTap: () => Navigator.pushNamed(context, widget.route),
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF00C2C8), Color(0xFF007A80)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Text(
              widget.label,
              style: TextStyle(
                color: Colors.white,
                fontSize: widget.fontSize,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
