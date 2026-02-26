import 'package:flutter/material.dart';
import '../bottom_nav.dart';
import '../widgets/back_btn.dart';

class LiveScoreScreen extends StatefulWidget {
  const LiveScoreScreen({super.key});

  @override
  State<LiveScoreScreen> createState() => _LiveScoreScreenState();
}

class _LiveScoreScreenState extends State<LiveScoreScreen> {
  int _mode = 0; // 0 = singles, 1 = doubles

  // Singles
  int _s1 = 0, _s2 = 0;

  // Doubles — Team 1: (a, b), Team 2: (c, d)
  int _d1a = 0, _d1b = 0;
  int _d2a = 0, _d2b = 0;

  void _changeS(int player, int delta) {
    setState(() {
      if (player == 1) {
        _s1 = (_s1 + delta).clamp(0, 999);
      } else {
        _s2 = (_s2 + delta).clamp(0, 999);
      }
    });
  }

  void _changeD(int slot, int delta) {
    setState(() {
      if (slot == 0) { _d1a = (_d1a + delta).clamp(0, 999); }
      else if (slot == 1) { _d1b = (_d1b + delta).clamp(0, 999); }
      else if (slot == 2) { _d2a = (_d2a + delta).clamp(0, 999); }
      else { _d2b = (_d2b + delta).clamp(0, 999); }
    });
  }

  void _reset() {
    setState(() {
      _s1 = _s2 = 0;
      _d1a = _d1b = _d2a = _d2b = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final small = h < 700;

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          SizedBox.expand(
              child: Image.asset('assets/images/livescore_bg.png',
                  fit: BoxFit.cover)),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                      20, 20, 20, small ? 80.0 : 96.0),
                  child: Column(
                    children: [
                      // ── Header ─────────────────────────────────────────
                      Row(
                        children: [
                          const BackBtn(),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text('Live Score',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                      SizedBox(height: small ? 16.0 : 20.0),

                      // ── Mode toggle ────────────────────────────────────
                      _ModeToggle(
                        mode: _mode,
                        onChanged: (m) => setState(() => _mode = m),
                      ),
                      SizedBox(height: small ? 16.0 : 20.0),

                      // ── Singles ────────────────────────────────────────
                      if (_mode == 0) ...[
                        _PlayerCard(
                          label: 'PLAYER 1',
                          score: _s1,
                          small: small,
                          onPlus: () => _changeS(1, 1),
                          onMinus: () => _changeS(1, -1),
                        ),
                        SizedBox(height: small ? 12.0 : 16.0),
                        _PlayerCard(
                          label: 'PLAYER 2',
                          score: _s2,
                          small: small,
                          onPlus: () => _changeS(2, 1),
                          onMinus: () => _changeS(2, -1),
                        ),
                      ],

                      // ── Doubles ────────────────────────────────────────
                      if (_mode == 1) ...[
                        _TeamCard(
                          teamLabel: 'TEAM 1',
                          scoreA: _d1a,
                          scoreB: _d1b,
                          onPlusA: () => _changeD(0, 1),
                          onMinusA: () => _changeD(0, -1),
                          onPlusB: () => _changeD(1, 1),
                          onMinusB: () => _changeD(1, -1),
                        ),
                        SizedBox(height: small ? 12.0 : 16.0),
                        _TeamCard(
                          teamLabel: 'TEAM 2',
                          scoreA: _d2a,
                          scoreB: _d2b,
                          onPlusA: () => _changeD(2, 1),
                          onMinusA: () => _changeD(2, -1),
                          onPlusB: () => _changeD(3, 1),
                          onMinusB: () => _changeD(3, -1),
                        ),
                      ],

                      SizedBox(height: small ? 20.0 : 28.0),
                      OutlinedButton.icon(
                        onPressed: _reset,
                        icon: const Icon(Icons.refresh,
                            color: Color(0xFF00C2C8)),
                        label: const Text('Reset',
                            style: TextStyle(color: Color(0xFF00C2C8))),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFF00C2C8)),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 32, vertical: 12),
                        ),
                      ),
                    ],
                  ),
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

// ── Mode toggle ─────────────────────────────────────────────────────────────
class _ModeToggle extends StatelessWidget {
  final int mode;
  final ValueChanged<int> onChanged;

  const _ModeToggle({required this.mode, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1020),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
            color: const Color(0xFF00C2C8).withValues(alpha: 0.25)),
      ),
      child: Row(
        children: [_tab('Singles', 0), _tab('Doubles', 1)],
      ),
    );
  }

  Widget _tab(String label, int index) {
    final active = mode == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF00C2C8) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: active
                  ? Colors.black
                  : Colors.white.withValues(alpha: 0.5),
              fontWeight:
                  active ? FontWeight.bold : FontWeight.normal,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Singles player card ──────────────────────────────────────────────────────
class _PlayerCard extends StatelessWidget {
  final String label;
  final int score;
  final bool small;
  final VoidCallback onPlus;
  final VoidCallback onMinus;

  const _PlayerCard({
    required this.label,
    required this.score,
    required this.small,
    required this.onPlus,
    required this.onMinus,
  });

  @override
  Widget build(BuildContext context) {
    final pad = small ? 14.0 : 20.0;
    final scoreFs = small ? 42.0 : 52.0;
    final btnSz = small ? 40.0 : 48.0;

    return Container(
      padding: EdgeInsets.all(pad),
      decoration: BoxDecoration(
        color: const Color(0xFF00C2C8).withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border:
            Border.all(color: const Color(0xFF00C2C8).withValues(alpha: 0.4)),
      ),
      child: Column(
        children: [
          Text(label,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1)),
          const SizedBox(height: 4),
          Text('Balls Potted:',
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.65),
                  fontSize: 13)),
          const SizedBox(height: 10),
          Text('$score',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: scoreFs,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _btn(Icons.add, onPlus, btnSz),
              const SizedBox(width: 20),
              _btn(Icons.remove, onMinus, btnSz),
            ],
          ),
        ],
      ),
    );
  }

  Widget _btn(IconData icon, VoidCallback cb, double size) {
    return GestureDetector(
      onTap: cb,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: const Color(0xFF00C2C8),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.black, size: 24),
      ),
    );
  }
}

// ── Doubles team card ────────────────────────────────────────────────────────
class _TeamCard extends StatelessWidget {
  final String teamLabel;
  final int scoreA;
  final int scoreB;
  final VoidCallback onPlusA;
  final VoidCallback onMinusA;
  final VoidCallback onPlusB;
  final VoidCallback onMinusB;

  const _TeamCard({
    required this.teamLabel,
    required this.scoreA,
    required this.scoreB,
    required this.onPlusA,
    required this.onMinusA,
    required this.onPlusB,
    required this.onMinusB,
  });

  @override
  Widget build(BuildContext context) {
    final total = scoreA + scoreB;
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF00C2C8).withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(16),
        border:
            Border.all(color: const Color(0xFF00C2C8).withValues(alpha: 0.4)),
      ),
      child: Column(
        children: [
          // Team header with total
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(teamLabel,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1)),
                Row(
                  children: [
                    Text('Total: ',
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.5),
                            fontSize: 13)),
                    Text('$total',
                        style: const TextStyle(
                            color: Color(0xFF00C2C8),
                            fontSize: 22,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          Divider(
              color: const Color(0xFF00C2C8).withValues(alpha: 0.2),
              height: 1,
              thickness: 1),
          _PlayerRow(
            label: 'PLAYER A',
            score: scoreA,
            onPlus: onPlusA,
            onMinus: onMinusA,
          ),
          const Divider(
              color: Color(0xFF2A2030), height: 1, thickness: 1),
          _PlayerRow(
            label: 'PLAYER B',
            score: scoreB,
            onPlus: onPlusB,
            onMinus: onMinusB,
          ),
        ],
      ),
    );
  }
}

// ── Player row inside team card ──────────────────────────────────────────────
class _PlayerRow extends StatelessWidget {
  final String label;
  final int score;
  final VoidCallback onPlus;
  final VoidCallback onMinus;

  const _PlayerRow({
    required this.label,
    required this.score,
    required this.onPlus,
    required this.onMinus,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Text(label,
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.65),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5)),
          const Spacer(),
          Text('$score',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          const SizedBox(width: 16),
          _btn(Icons.add, onPlus),
          const SizedBox(width: 8),
          _btn(Icons.remove, onMinus),
        ],
      ),
    );
  }

  Widget _btn(IconData icon, VoidCallback cb) {
    return GestureDetector(
      onTap: cb,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: const Color(0xFF00C2C8),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.black, size: 20),
      ),
    );
  }
}
