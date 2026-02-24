import 'package:flutter/material.dart';
import '../bottom_nav.dart';

class RulesScreen extends StatefulWidget {
  const RulesScreen({super.key});

  @override
  State<RulesScreen> createState() => _RulesScreenState();
}

class _RulesScreenState extends State<RulesScreen> {
  String? _open;

  static const _snooker = '''The goal is to score more points than your opponent.

Sequence: First, pot a red (1 pt), then any color. While reds are on the table, colors are spotted back after being potted.

The End: When no reds remain, pot the colors in order: yellow (2), green (3), brown (4), blue (5), pink (6), and black (7). Now they stay down.

Foul: If you miss the cue ball, your turn ends and your opponent gets penalty points.''';

  static const _pool = '''Played with a white cue ball and 15 object balls.

Goal: Pot all balls of your group (either "spots" or "solids"), then the black 8-ball last.

Sequence: After the break, the first potted ball decides your group. You must only hit your group until the table is clear.

The End: Only after all your balls are potted can you go for the black #8. Potting it too early is an instant loss.

Foul: If the cue ball goes in or fails to hit any ball, your opponent gets "ball in hand" (places the cue ball anywhere).''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
              child: Image.asset('assets/images/rules_bg.png',
                  fit: BoxFit.cover)),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text('Rules',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 24),
                  _GameSection(
                    title: 'Snooker',
                    rules: _snooker,
                    isOpen: _open == 'Snooker',
                    onToggle: (v) =>
                        setState(() => _open = v ? 'Snooker' : null),
                  ),
                  const SizedBox(height: 14),
                  _GameSection(
                    title: 'Pool',
                    rules: _pool,
                    isOpen: _open == 'Pool',
                    onToggle: (v) =>
                        setState(() => _open = v ? 'Pool' : null),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 2),
    );
  }
}

class _GameSection extends StatelessWidget {
  final String title;
  final String rules;
  final bool isOpen;
  final ValueChanged<bool> onToggle;

  const _GameSection(
      {required this.title,
      required this.rules,
      required this.isOpen,
      required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1020).withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
            color: const Color(0xFF00C2C8).withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            child: Text(title,
                style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 12)),
          ),
          GestureDetector(
            onTap: () => onToggle(!isOpen),
            child: Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'The goal is to score more...',
                      style: const TextStyle(
                          color: Colors.white, fontSize: 14),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(
                    isOpen
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: const Color(0xFF00C2C8),
                  ),
                ],
              ),
            ),
          ),
          if (isOpen)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text(
                rules,
                style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 13,
                    height: 1.7),
              ),
            ),
        ],
      ),
    );
  }
}
