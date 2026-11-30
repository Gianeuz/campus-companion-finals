import 'package:material_ui/material_ui.dart';

import 'community_profile.dart';
import 'screens/campus_screens.dart';
import 'screens/profile_screen.dart';

void main() => runApp(const CampusCompanionApp());

class CampusCompanionApp extends StatelessWidget {
  const CampusCompanionApp({
    super.key,
    this.loadProfile = fetchCommunityProfile,
  });

  final Future<CommunityProfile> Function() loadProfile;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Companion',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF236441)),
        scaffoldBackgroundColor: const Color(0xFFF4F7F1),
        appBarTheme: const AppBarThemeData(backgroundColor: Color(0xFFF4F7F1)),
        cardTheme: const CardThemeData(
          elevation: 0,
          color: Colors.white,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(18)),
          ),
        ),
      ),
      routes: {
        '/': (_) => const HomeScreen(),
        '/about': (_) => const AboutScreen(),
        '/profile': (_) => ProfileScreen(loadProfile: loadProfile),
      },
    );
  }
}
