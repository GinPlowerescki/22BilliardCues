import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/splash.dart';
import 'screens/onboarding.dart';
import 'screens/login.dart';
import 'screens/profile.dart';
import 'screens/main_menu.dart';
import 'screens/promotions.dart';
import 'screens/price_list.dart';
import 'screens/booking.dart';
import 'screens/qr_code.dart';
import 'screens/rules.dart';
import 'screens/tournaments.dart';
import 'screens/loyalty_card.dart';
import 'screens/live_score.dart';
import 'screens/quests.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const BilliardCuesApp());
}

class BilliardCuesApp extends StatelessWidget {
  const BilliardCuesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '22 BilliardCues',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF0D0810),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00C2C8),
          surface: Color(0xFF1A1020),
        ),
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => const SplashScreen(),
        '/onboarding': (_) => const OnboardingScreen(),
        '/login': (_) => const LoginScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/menu': (_) => const MainMenuScreen(),
        '/promotions': (_) => const PromotionsScreen(),
        '/pricelist': (_) => const PriceListScreen(),
        '/booking': (_) => const BookingScreen(),
        '/qr': (_) => const QrCodeScreen(),
        '/rules': (_) => const RulesScreen(),
        '/tournaments': (_) => const TournamentsScreen(),
        '/loyalty': (_) => const LoyaltyCardScreen(),
        '/livescore': (_) => const LiveScoreScreen(),
        '/quests': (_) => const QuestsScreen(),
      },
    );
  }
}
