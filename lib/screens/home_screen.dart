import 'package:dailyquest_version2/data/supabase_service.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

import '../screens/todo_screen.dart';
import '../screens/mood_diary_screen.dart';
import '../screens/notes_screen.dart';
import '../screens/settings_screen.dart';

/// ------------------------------
/// Daily Motivational Quotes
/// ------------------------------
final List<String> dailyQuotes = [
  "Start small, dream big.",
  "Progress is progress, no matter how small.",
  "You are capable of amazing things.",
  "Don’t wait for opportunity. Create it.",
  "Stay consistent, even on tough days.",
  "Make yourself proud today.",
  "One page at a time.",
  "Progress > perfection.",
  "New day, new energy.",
];

/// ------------------------------
/// HomeScreen
/// ------------------------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final SupabaseService _service = SupabaseService();
  late Future<Map<String, dynamic>> _homeData;

  @override
  void initState() {
    super.initState();
    _homeData = _loadHomeData();
  }

  Future<Map<String, dynamic>> _loadHomeData() async {
    final stats = await _service.fetchUserStats();
    final todos = await _service.fetchTodos();
    final moods = await _service.fetchMoods();
    final notebooks = await _service.fetchNotebooks(limit: 10);

    return {
      'xp': stats['xp'],
      'streak': stats['streak'],
      'todos': todos,
      'moods': moods,
      'notebooks': notebooks,
    };
  }

  @override
  Widget build(BuildContext context) {
    final quote =
        dailyQuotes[(DateTime.now().day - 1) % dailyQuotes.length];

    return Scaffold(
      backgroundColor: const Color(0xFFFDF2E3),
      body: SafeArea(
        child: FutureBuilder<Map<String, dynamic>>(
          future: _homeData,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData) {
              return const Center(child: Text("No data available"));
            }

            final data = snapshot.data!;
            final xp = data['xp'] as int;
            final streak = data['streak'] as int;
            final todos = data['todos'] as List;
            final moods = data['moods'] as List;
            final notebooks = data['notebooks'] as List;

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildTopBar(context),
                const SizedBox(height: 16),
                _buildWelcomeCard(quote),
                const SizedBox(height: 20),
                GamifiedUserStatsCard(xp: xp, streak: streak),

                const SizedBox(height: 24),
                SectionTitle(
                  title: "Your To-Do List",
                  onViewAll: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const TodoScreen()),
                    );
                  },
                ),
                ...todos.map((t) => ToDoItemTile(todo: t)),

                const SizedBox(height: 24),
                SectionTitle(
                  title: "Recent Mood Diary",
                  onViewAll: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MoodDiaryScreen()),
                    );
                  },
                ),
                ...moods.map((m) => DiaryItemTile(diary: m)),

                const SizedBox(height: 24),
                
                SectionTitle(
                  title: "Your Notebooks",
                  onViewAll: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const NotesScreen()),
                    );
                  },
                ),
                SizedBox(
                  height: 150,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: notebooks.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(width: 12),
                    itemBuilder: (_, i) =>
                        NotebookCard(notebook: notebooks[i]),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  /// ------------------------------
  /// UI Widgets
  /// ------------------------------
  Widget _buildTopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "DailyQuest.",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF4A2B14),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            );
          },
        )
      ],
    );
  }

  Widget _buildWelcomeCard(String quote) {
    final now = DateTime.now();
    final date = DateFormat('dd MMM yyyy').format(now);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFCF722C), Color(0xFFFAD8A5)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Welcome Back, Adventurer!",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A2B14),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  date,
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 12),
                Text(
                  "“$quote”",
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          Lottie.asset(
            'assets/animations/ChipiJump.json',
            width: 120,
          ),
        ],
      ),
    );
  }
}

/// ------------------------------
/// GamifiedUserStatsCard
/// ------------------------------
class GamifiedUserStatsCard extends StatelessWidget {
  final int xp;
  final int streak;

  const GamifiedUserStatsCard({
    super.key,
    required this.xp,
    required this.streak,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFEEBC8),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.auto_awesome,
              size: 36, color: Color(0xFFA15822)),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("XP: $xp",
                  style: const TextStyle(
                      fontWeight: FontWeight.bold)),
              Text("Streak: $streak days"),
            ],
          )
        ],
      ),
    );
  }
}

/// ------------------------------
/// SectionTitle
/// ------------------------------
class SectionTitle extends StatelessWidget {
  final String title;
  final VoidCallback onViewAll;

  const SectionTitle({
    super.key,
    required this.title,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
              fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const Spacer(),
        TextButton(onPressed: onViewAll, child: const Text("View All"))
      ],
    );
  }
}

/// ------------------------------
/// ToDoItemTile
/// ------------------------------
class ToDoItemTile extends StatelessWidget {
  final Map<String, dynamic> todo;

  const ToDoItemTile({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        todo['is_done'] ? Icons.check_circle : Icons.circle_outlined,
      ),
      title: Text(todo['title'] ?? ''),
    );
  }
}

/// ------------------------------
/// DiaryItemTile
/// ------------------------------
class DiaryItemTile extends StatelessWidget {
  final Map<String, dynamic> diary;

  const DiaryItemTile({super.key, required this.diary});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.mood),
      title: Text(diary['mood'] ?? ''),
      subtitle: Text(diary['note'] ?? ''),
    );
  }
}

/// ------------------------------
/// NotebookCard
/// ------------------------------
class NotebookCard extends StatelessWidget {
  final Map<String, dynamic> notebook;

  const NotebookCard({super.key, required this.notebook});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFCF722C), Color(0xFFFAD8A5)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        notebook['title'] ?? 'Untitled',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

