import 'package:flutter/material.dart';
import '../bottom_nav.dart';

class TournamentsScreen extends StatelessWidget {
  const TournamentsScreen({super.key});

  static const _events = [
    ('Amateur Pool Cup', '12.03.2026', '15:00',
        'assets/images/tournament_1.png'),
    ('22 Cues Snooker Open', '25.03.2026', '19:00',
        'assets/images/tournament_2.png'),
    ('Spring Break Challenge', '08.04.2026', '18:00',
        'assets/images/tournament_3.png'),
    ('Masters Invitational', '22.04.2026', '20:00',
        'assets/images/tournament_1.png'),
    ('Night League Round 1', '06.05.2026', '19:00',
        'assets/images/tournament_2.png'),
    ('Championship Finals', '28.05.2026', '18:00',
        'assets/images/tournament_3.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
              child: Image.asset('assets/images/tournaments_bg.png',
                  fit: BoxFit.cover)),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
                  child: Text('Tournaments',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold)),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _events.length,
                    itemBuilder: (_, i) => _TournamentCard(
                      name: _events[i].$1,
                      date: _events[i].$2,
                      time: _events[i].$3,
                      image: _events[i].$4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 1),
    );
  }
}

class _TournamentCard extends StatelessWidget {
  final String name;
  final String date;
  final String time;
  final String image;

  const _TournamentCard(
      {required this.name,
      required this.date,
      required this.time,
      required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      height: 88,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1020),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
            color: const Color(0xFF00C2C8).withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12)),
            child: Image.asset(image,
                width: 110, height: 88, fit: BoxFit.cover),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Text('$date   $time',
                    style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.55),
                        fontSize: 12)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFF00C2C8),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.arrow_forward_ios,
                  size: 14, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
