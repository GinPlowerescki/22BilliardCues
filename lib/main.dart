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

Route<dynamic> _buildRoute(RouteSettings settings) {
  const routes = <String, Widget Function(BuildContext)>{
    '/splash': _splash,
    '/onboarding': _onboarding,
    '/login': _login,
    '/profile': _profile,
    '/menu': _menu,
    '/promotions': _promotions,
    '/pricelist': _pricelist,
    '/booking': _booking,
    '/qr': _qr,
    '/rules': _rules,
    '/tournaments': _tournaments,
    '/loyalty': _loyalty,
    '/livescore': _livescore,
    '/quests': _quests,
  };

  final builder = routes[settings.name] ?? routes['/splash']!;

  return PageRouteBuilder(
    settings: settings,
    pageBuilder: (ctx, _, __) => builder(ctx),
    transitionDuration: const Duration(milliseconds: 280),
    reverseTransitionDuration: const Duration(milliseconds: 280),
    transitionsBuilder: (_, animation, __, child) {
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child,
      );
    },
  );
}

Widget _splash(BuildContext _) => const SplashScreen();
Widget _onboarding(BuildContext _) => const OnboardingScreen();
Widget _login(BuildContext _) => const LoginScreen();
Widget _profile(BuildContext _) => const ProfileScreen();
Widget _menu(BuildContext _) => const MainMenuScreen();
Widget _promotions(BuildContext _) => const PromotionsScreen();
Widget _pricelist(BuildContext _) => const PriceListScreen();
Widget _booking(BuildContext _) => const BookingScreen();
Widget _qr(BuildContext _) => const QrCodeScreen();
Widget _rules(BuildContext _) => const RulesScreen();
Widget _tournaments(BuildContext _) => const TournamentsScreen();
Widget _loyalty(BuildContext _) => const LoyaltyCardScreen();
Widget _livescore(BuildContext _) => const LiveScoreScreen();
Widget _quests(BuildContext _) => const QuestsScreen();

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
      onGenerateRoute: _buildRoute,
    );
  }
}
