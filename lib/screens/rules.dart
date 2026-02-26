import 'package:flutter/material.dart';
import '../bottom_nav.dart';
import '../widgets/back_btn.dart';

class RulesScreen extends StatefulWidget {
  const RulesScreen({super.key});

  @override
  State<RulesScreen> createState() => _RulesScreenState();
}

class _RulesScreenState extends State<RulesScreen> {
  String? _open;

  static const _games = [
    (
      'Snooker',
      [
        'Pot a red ball (1 pt), then any colour ball.',
        'Colours are re-spotted while reds remain on the table.',
        'Once all reds are potted, pocket colours in order: yellow → green → brown → blue → pink → black.',
        'The player with the most points when the black is finally potted wins.',
        'Foul: missing the cue ball or hitting the wrong ball gives penalty points to your opponent.',
      ]
    ),
    (
      '8-Ball Pool',
      [
        'Two groups: solids (1–7) and stripes (9–15), plus the black 8-ball.',
        'Your group is decided by the first ball potted after the break.',
        'Pot all balls in your group, then legally pocket the 8-ball to win.',
        'Potting the 8-ball before your group is cleared is an instant loss.',
        'Foul: cue ball scratch or no contact gives your opponent ball-in-hand.',
      ]
    ),
    (
      '9-Ball Pool',
      [
        'Only balls 1–9 are used; the 1-ball must always be hit first.',
        'The player who legally pockets the 9-ball wins the rack.',
        'You may pocket other balls on the way to the 9, as long as you contact the lowest-numbered ball first.',
        'Foul: missing the lowest ball or scratching gives your opponent ball-in-hand.',
        'Push-out rule: after the break, the shooter may push out once, and the opponent may choose to shoot or pass.',
      ]
    ),
    (
      'Carom / 3-Cushion',
      [
        'Played on a pocketless table with 3 balls: white, yellow, and red.',
        'Score a point by making your cue ball contact both object balls in one shot.',
        'In 3-Cushion, the cue ball must touch at least 3 cushions before or during contact with the second object ball.',
        'Innings alternate; the player who first reaches the agreed point total wins.',
        'Miss or foul ends your inning; no points are deducted.',
      ]
    ),
    (
      'Russian Pyramid',
      [
        'Played with 15 numbered balls and a cue ball; balls are racked in a triangle.',
        'Object balls score 1 point each; first player to reach 8 points wins.',
        'You must call the pocket before each shot; a mis-called pot does not score.',
        'The cue ball must be struck with the thin part of the cue (no masse shots allowed in casual play).',
        'Foul: cue ball potted or driven off the table gives the opponent one ball back on the table.',
      ]
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          SizedBox.expand(
              child: Image.asset('assets/images/rules_bg.png',
                  fit: BoxFit.cover)),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header ────────────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Row(
                    children: [
                      const BackBtn(),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Rules',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // ── Game list ─────────────────────────────────────────────
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    itemCount: _games.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final game = _games[i];
                      final name = game.$1;
                      final rules = game.$2;
                      final isOpen = _open == name;
                      return _GameCard(
                        title: name,
                        rules: rules,
                        isOpen: isOpen,
                        onToggle: () =>
                            setState(() => _open = isOpen ? null : name),
                      );
                    },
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

class _GameCard extends StatelessWidget {
  final String title;
  final List<String> rules;
  final bool isOpen;
  final VoidCallback onToggle;

  const _GameCard({
    required this.title,
    required this.rules,
    required this.isOpen,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1020).withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isOpen
              ? const Color(0xFF00C2C8).withValues(alpha: 0.55)
              : const Color(0xFF00C2C8).withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onToggle,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600),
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
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Divider(
                      color: Colors.white.withValues(alpha: 0.1), height: 1),
                  const SizedBox(height: 10),
                  ...rules.map(
                    (r) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('• ',
                              style: TextStyle(
                                  color: Color(0xFF00C2C8), fontSize: 13)),
                          Expanded(
                            child: Text(
                              r,
                              style: TextStyle(
                                  color:
                                      Colors.white.withValues(alpha: 0.85),
                                  fontSize: 13,
                                  height: 1.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
