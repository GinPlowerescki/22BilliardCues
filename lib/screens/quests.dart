import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../bottom_nav.dart';
import '../widgets/back_btn.dart';

class QuestsScreen extends StatefulWidget {
  const QuestsScreen({super.key});

  @override
  State<QuestsScreen> createState() => _QuestsScreenState();
}

class _QuestsScreenState extends State<QuestsScreen> {
  // (title, points reward)
  static const _quests = [
    ('First club visit', 50),
    ('First tournament participation', 100),
    ('Visit the club 5 times', 75),
    ('Visit the club 10 times', 150),
    ('Visit the club 20 times', 250),
    ('Visit 3 times on weekdays (before 18:00)', 80),
    ('Visit the club 5 days in a row', 200),
    ('Purchase 3 Night Packages in a week', 120),
    ('Visit the club 10 times a month', 180),
    ('Visit the club every day for a month', 500),
    ('Visit the club 100 times this year', 1000),
  ];

  List<bool> _done = List.filled(11, false);
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  Future<void> _loadState() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _done = List.generate(
        _quests.length,
        (i) => prefs.getBool('quest_$i') ?? false,
      );
      _loading = false;
    });
  }

  Future<void> _toggle(int index) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _done[index] = !_done[index]);
    await prefs.setBool('quest_$index', _done[index]);
  }

  Future<void> _resetAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1020),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Reset quests?',
            style: TextStyle(color: Colors.white)),
        content: Text(
          'All completed quests will be marked as incomplete.',
          style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7), fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel',
                style:
                    TextStyle(color: Colors.white.withValues(alpha: 0.5))),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Reset',
                style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final prefs = await SharedPreferences.getInstance();
    for (var i = 0; i < _quests.length; i++) {
      await prefs.remove('quest_$i');
    }
    setState(() => _done = List.filled(_quests.length, false));
  }

  @override
  Widget build(BuildContext context) {
    final completed = _done.where((d) => d).length;
    final totalPts =
        _quests.asMap().entries.where((e) => _done[e.key]).fold<int>(
              0,
              (sum, e) => sum + e.value.$2,
            );

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          SizedBox.expand(
              child: Image.asset('assets/images/quests_bg.png',
                  fit: BoxFit.cover)),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header ─────────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                  child: Row(
                    children: [
                      const BackBtn(),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text('Quests',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold)),
                      ),
                      GestureDetector(
                        onTap: _resetAll,
                        child: Icon(Icons.refresh,
                            color: Colors.white.withValues(alpha: 0.45),
                            size: 22),
                      ),
                    ],
                  ),
                ),

                // ── Progress summary ───────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '$completed / ${_quests.length} completed',
                            style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.6),
                                fontSize: 13),
                          ),
                          Text(
                            '+$totalPts pts earned',
                            style: const TextStyle(
                                color: Color(0xFF00C2C8),
                                fontSize: 13,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: _quests.isEmpty
                              ? 0
                              : completed / _quests.length,
                          minHeight: 6,
                          backgroundColor: const Color(0xFF2A2030),
                          color: const Color(0xFF00C2C8),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // ── Quest list ─────────────────────────────────────────
                Expanded(
                  child: _loading
                      ? const Center(
                          child: CircularProgressIndicator(
                              color: Color(0xFF00C2C8)))
                      : ListView.builder(
                          padding:
                              const EdgeInsets.fromLTRB(20, 0, 20, 20),
                          itemCount: _quests.length,
                          itemBuilder: (_, i) => _QuestTile(
                            label: _quests[i].$1,
                            points: _quests[i].$2,
                            done: _done[i],
                            onTap: () => _toggle(i),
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

class _QuestTile extends StatelessWidget {
  final String label;
  final int points;
  final bool done;
  final VoidCallback onTap;

  const _QuestTile({
    required this.label,
    required this.points,
    required this.done,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.only(bottom: 10),
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: done
              ? const Color(0xFF00C2C8).withValues(alpha: 0.18)
              : const Color(0xFF1A1020).withValues(alpha: 0.75),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: done
                ? const Color(0xFF00C2C8).withValues(alpha: 0.6)
                : const Color(0xFF3A3040),
          ),
        ),
        child: Row(
          children: [
            // checkbox
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done
                    ? const Color(0xFF00C2C8)
                    : Colors.transparent,
                border: Border.all(
                  color: done
                      ? const Color(0xFF00C2C8)
                      : Colors.white30,
                  width: 2,
                ),
              ),
              child: done
                  ? const Icon(Icons.check,
                      color: Colors.black, size: 14)
                  : null,
            ),
            const SizedBox(width: 12),
            // label
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: done
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.75),
                  fontSize: 13,
                  decoration:
                      done ? TextDecoration.none : TextDecoration.none,
                ),
              ),
            ),
            const SizedBox(width: 10),
            // points badge
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: done
                    ? const Color(0xFF00C2C8)
                    : const Color(0xFF2A2030),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '+$points pts',
                style: TextStyle(
                  color: done ? Colors.black : Colors.white54,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
