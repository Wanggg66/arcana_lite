import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/tarot_library_screen.dart';
import 'screens/daily_reading_screen.dart';
import 'screens/journal_screen.dart';

void main() {
  runApp(const ArcanaLiteApp());
}

const Color backgroundColor = Color(0xFF100B1D);
const Color cardColor = Color(0xFF211632);
const Color purpleColor = Color(0xFF9B70D6);
const Color goldColor = Color(0xFFE4C27A);

class ArcanaLiteApp extends StatelessWidget {
  const ArcanaLiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Arcana Lite',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: backgroundColor,
        colorScheme: const ColorScheme.dark(
          primary: purpleColor,
          secondary: goldColor,
          surface: cardColor,
        ),
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selectedIndex = 0;

  late final List<Widget> pages = [
    HomeScreen(onNavigate: navigateTo),
    const TarotLibraryScreen(),
    const DailyReadingScreen(),
    const JournalScreen(),
  ];

  void navigateTo(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        backgroundColor: cardColor,
        indicatorColor: purpleColor.withValues(alpha: 0.25),
        selectedIndex: selectedIndex,
        onDestinationSelected: navigateTo,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.style_outlined),
            selectedIcon: Icon(Icons.style),
            label: 'Cards',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome),
            label: 'Reading',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Journal',
          ),
        ],
      ),
    );
  }
}
