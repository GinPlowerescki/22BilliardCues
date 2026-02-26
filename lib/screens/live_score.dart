import 'package:flutter/material.dart';
import '../bottom_nav.dart';
import '../widgets/back_btn.dart';

class LiveScoreScreen extends StatefulWidget {
  const LiveScoreScreen({super.key});

  @override
  State<LiveScoreScreen> createState() => _LiveScoreScreenState();
}

class _LiveScoreScreenState extends State<LiveScoreScreen> {
  int _score1 = 0;
  int _score2 = 0;

  void _change(int player, int delta) {
    setState(() {
      if (player == 1) {
        _score1 = (_score1 + delta).clamp(0, 999);
      } else {
        _score2 = (_score2 + delta).clamp(0, 999);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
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
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                  child: Row(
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
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      _PlayerCard(
                        label: 'PLAYER 1',
                        score: _score1,
                        onPlus: () => _change(1, 1),
                        onMinus: () => _change(1, -1),
                      ),
                      const SizedBox(height: 16),
                      _PlayerCard(
                        label: 'PLAYER 2',
                        score: _score2,
                        onPlus: () => _change(2, 1),
                        onMinus: () => _change(2, -1),
                      ),
                      const SizedBox(height: 32),
                      OutlinedButton.icon(
                        onPressed: () =>
                            setState(() => _score1 = _score2 = 0),
                        icon: const Icon(Icons.refresh,
                            color: Color(0xFF00C2C8)),
                        label: const Text('Reset',
                            style: TextStyle(color: Color(0xFF00C2C8))),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                              color: Color(0xFF00C2C8)),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 32, vertical: 12),
                        ),
                      ),
                    ],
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

class _PlayerCard extends StatelessWidget {
  final String label;
  final int score;
  final VoidCallback onPlus;
  final VoidCallback onMinus;

  const _PlayerCard(
      {required this.label,
      required this.score,
      required this.onPlus,
      required this.onMinus});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF00C2C8).withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: const Color(0xFF00C2C8).withValues(alpha: 0.4)),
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
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 52,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _btn(Icons.add, onPlus),
              const SizedBox(width: 20),
              _btn(Icons.remove, onMinus),
            ],
          ),
        ],
      ),
    );
  }

  Widget _btn(IconData icon, VoidCallback cb) {
    return GestureDetector(
      onTap: cb,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: const Color(0xFF00C2C8),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.black, size: 24),
      ),
    );
  }
}
