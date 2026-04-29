import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/floating_tab_bar.dart';
import 'home_screen.dart';
import 'calendar_screen.dart';
import 'activities_screen.dart';
import 'chat_screen.dart';
import 'user_screen.dart';

class MainScreen extends StatefulWidget {
  final String nomeUser;
  final String? photoUrl;

  const MainScreen({super.key, required this.nomeUser, this.photoUrl});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(nomeUser: widget.nomeUser, photoUrl: widget.photoUrl),
      const CalendarScreen(),
      const ActivitiesScreen(),
      const ChatScreen(),
      const UserScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      extendBody: true,
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: FloatingTabBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}
