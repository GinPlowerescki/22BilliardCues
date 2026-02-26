import 'package:flutter/material.dart';
import '../bottom_nav.dart';
import '../widgets/back_btn.dart';

class TournamentsScreen extends StatelessWidget {
  const TournamentsScreen({super.key});

  // (name, date, time, image, (discipline, slots, prize, desc))
  static const _events = [
    (
      'Amateur Pool Cup',
      '12.03.2026',
      '15:00',
      'assets/images/tournament_1.png',
      (
        '8-Ball Pool',
        '16 players max',
        '500 UAH prize pool',
        'Open to all skill levels. Single elimination format. Each match is best of 3 racks. All equipment is provided on site. A great opportunity to meet the community!',
      ),
    ),
    (
      '22 Cues Snooker Open',
      '25.03.2026',
      '19:00',
      'assets/images/tournament_2.png',
      (
        'Snooker',
        '8 players max',
        '1 200 UAH prize pool',
        'Intermediate and advanced players only. Round-robin group stage followed by knockout semi-finals and final. Professional referees provided throughout the event.',
      ),
    ),
    (
      'Spring Break Challenge',
      '08.04.2026',
      '18:00',
      'assets/images/tournament_3.png',
      (
        '9-Ball Pool',
        '24 players max',
        '800 UAH prize pool',
        'Fast-paced 9-ball format. Double elimination bracket ensures everyone gets at least two matches. Registration closes 1 hour before start time.',
      ),
    ),
    (
      'Masters Invitational',
      '22.04.2026',
      '20:00',
      'assets/images/tournament_1.png',
      (
        'Snooker',
        '12 players max',
        '2 000 UAH prize pool',
        'Premier invite-only event for ranked players. Best of 5 frames in all rounds. Smart casual dress code required. Complimentary refreshments for participants.',
      ),
    ),
    (
      'Night League Round 1',
      '06.05.2026',
      '19:00',
      'assets/images/tournament_2.png',
      (
        '8-Ball Pool',
        '20 players max',
        '600 UAH prize pool',
        'First round of the monthly Night League series. Points earned count toward the season leaderboard. Late entry accepted until 19:30. Season winner receives a 6-month membership.',
      ),
    ),
    (
      'Championship Finals',
      '28.05.2026',
      '18:00',
      'assets/images/tournament_3.png',
      (
        'Mixed Format',
        '32 players max',
        '5 000 UAH prize pool',
        'Season grand finale combining discipline champions. Knockout rounds run across 3 tables simultaneously. Trophies and cash prizes for top 3 places. Live commentary provided.',
      ),
    ),
  ];

  void _showDetail(BuildContext context, int i) {
    final e = _events[i];
    final info = e.$5;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _TournamentDetail(
        name: e.$1,
        date: e.$2,
        time: e.$3,
        image: e.$4,
        discipline: info.$1,
        slots: info.$2,
        prize: info.$3,
        desc: info.$4,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          SizedBox.expand(
              child: Image.asset('assets/images/tournaments_bg.png',
                  fit: BoxFit.cover)),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                  child: Row(
                    children: [
                      const BackBtn(),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text('Tournaments',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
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
                      onTap: () => _showDetail(context, i),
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
      bottomNavigationBar: const AppBottomNav(currentIndex: 1),
    );
  }
}

class _TournamentCard extends StatelessWidget {
  final String name;
  final String date;
  final String time;
  final String image;
  final VoidCallback onTap;

  const _TournamentCard({
    required this.name,
    required this.date,
    required this.time,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
      ),
    );
  }
}

class _TournamentDetail extends StatelessWidget {
  final String name;
  final String date;
  final String time;
  final String image;
  final String discipline;
  final String slots;
  final String prize;
  final String desc;

  const _TournamentDetail({
    required this.name,
    required this.date,
    required this.time,
    required this.image,
    required this.discipline,
    required this.slots,
    required this.prize,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1A1020),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(image,
                width: double.infinity, height: 160, fit: BoxFit.cover),
          ),
          const SizedBox(height: 16),
          Text(name,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _chip(Icons.sports_bar_outlined, discipline),
              _chip(Icons.calendar_today_outlined, '$date  ·  $time'),
              _chip(Icons.group_outlined, slots),
              _chip(Icons.emoji_events_outlined, prize),
            ],
          ),
          const SizedBox(height: 14),
          Text(desc,
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.75),
                  fontSize: 14,
                  height: 1.55)),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/booking');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00C2C8),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Register Now',
                  style:
                      TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            ),
          ),
          SafeArea(
            top: false,
            child: const SizedBox(height: 8),
          ),
        ],
      ),
    );
  }

  Widget _chip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF00C2C8).withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: const Color(0xFF00C2C8).withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: const Color(0xFF00C2C8), size: 14),
          const SizedBox(width: 5),
          Text(label,
              style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}
