import 'package:flutter/material.dart';

import '../screens/notes_screen.dart';
import '../screens/calendar_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/todo_screen.dart';
import '../screens/mood_diary_screen.dart';
import '../screens/home_screen.dart';

/// ✅ AppNavigationLayout (DailyQuest V2)
/// - Main shell AFTER biometric unlock
/// - No authentication logic
/// - BottomNavigationBar for primary navigation
/// - IndexedStack preserves page state (scroll, text, mood)
class AppNavigationLayout extends StatefulWidget {
  const AppNavigationLayout({super.key});

  @override
  State<AppNavigationLayout> createState() => _AppNavigationLayoutState();
}

class _AppNavigationLayoutState extends State<AppNavigationLayout> {
  int _currentIndex = 0;

  /// All main pages (order MUST match BottomNavigationBar items)
  final List<Widget> _pages = const [
    HomeScreen(),       // Home
    NotesScreen(),     // Diary & notes
    CalendarScreen(),  // Calendar & events
    TodoScreen(),      // Tasks
    MoodDiaryScreen(), // Mood tracking
    ProfileScreen(),   // Settings / Profile
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// ✅ IndexedStack keeps pages alive
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },

        /// ✅ Labels now match pages correctly
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: 'Diary',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle),
            label: 'To-Do',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mood),
            label: 'Mood',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}