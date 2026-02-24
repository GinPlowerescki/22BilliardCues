import 'package:flutter/material.dart';
import '../bottom_nav.dart';

class QuestsScreen extends StatelessWidget {
  const QuestsScreen({super.key});

  static const _quests = [
    'Visit the club 5 days in a row',
    'Visit the club 10 times a month',
    'Visit the club every day for a month',
    'Purchase 3 Night Packages in a week',
    'Visit 3 times on weekdays (before 18:00)',
    'First club visit',
    'First tournament participation',
    'Visit the club 5 times',
    'Visit the club 10 times',
    'Visit the club 20 times',
    'Visit the club 100 times this year',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
              child: Image.asset('assets/images/quests_bg.png',
                  fit: BoxFit.cover)),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
                  child: Center(
                    child: Text('Quests',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _quests.length,
                    itemBuilder: (_, i) => _QuestTile(label: _quests[i]),
                  ),
                ),
              ],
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

  const _QuestTile({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF00C2C8).withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
            color: const Color(0xFF00C2C8).withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(label,
                style: const TextStyle(color: Colors.white, fontSize: 13)),
          ),
          const SizedBox(width: 10),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF00C2C8),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text('Done',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
