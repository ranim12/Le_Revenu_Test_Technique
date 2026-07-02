import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/widgets/bottom_nav_bar.dart';
import '../bourse/bourse_screen.dart';
import '../home/home_screen.dart';
import '../../shared/widgets/placeholder_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const BourseScreen(),
    const PlaceholderScreen(title: 'Vidéos'),
    const PlaceholderScreen(title: 'Profil'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      // extendBody so the content can scroll behind the floating bar
      extendBody: true,
      body: Stack(
        children: [
          // ── Screens (no forced bottom padding — each screen uses its own safe area) ──
          IndexedStack(index: _currentIndex, children: _screens),

          // ── Floating bottom nav bar ──
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: AppBottomNavBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
