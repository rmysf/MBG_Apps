import 'package:flutter/material.dart';
import '../widgets/bottom_navbar.dart';
import 'home_page.dart';
import 'jadwal_page.dart';
import 'chat_page.dart';
import 'profile_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  /// JUMLAH PAGE HARUS SAMA DENGAN ITEM NAVBAR (4)
  final List<Widget> _pages = const [
    HomePage(), // index 0 → Home
    JadwalPage(), // index 1 → Jadwal (placeholder)
    ChatPage(), // index 2 → Chat (placeholder)
    ProfilePage(), // index 3 → Profile
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: CustomBottomNavbar(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index < _pages.length) {
            setState(() => _currentIndex = index);
          }
        },
      ),
    );
  }
}
