import 'package:dailyquest_version2/security/biometric_gate.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Global theme controller (used by Settings screen)
final ValueNotifier<ThemeMode> themeNotifier =
    ValueNotifier<ThemeMode>(ThemeMode.light);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// ✅ Initialize Supabase (local-first diary, cloud-ready)
  await Supabase.initialize(
    url: 'https://cfiunbyekutbzzjajijw.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNmaXVuYnlla3V0Ynp6amFqaWp3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY5MTkzODcsImV4cCI6MjA4MjQ5NTM4N30.5ttjOI38w3JJbDwW96hU4I5dKmdjix1I5G1EcRmySR0',
  );

  runApp(const DailyQuestApp());
}

class DailyQuestApp extends StatelessWidget {
  const DailyQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, mode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'DailyQuest',
          themeMode: mode,

          /// 🎨 Themes
          theme: _buildLightTheme(),
          darkTheme: _buildDarkTheme(),

          /// 🔐 Entry point (biometric only)
          home: const BiometricGate(),
        );
      },
    );
  }
}

/// 🌤 Light Theme
ThemeData _buildLightTheme() {
  return ThemeData(
    primarySwatch: Colors.brown,
    scaffoldBackgroundColor: const Color(0xFFFDF2E3),
    cardColor: Colors.white,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFA15822),
        foregroundColor: Colors.white,
        textStyle: const TextStyle(fontSize: 16),
      ),
    ),
    colorScheme: ColorScheme.fromSwatch(
      primarySwatch: Colors.brown,
    ).copyWith(
      secondary: Colors.brown.shade300,
      surface: Colors.white,
      onSurface: Colors.brown.shade900,
      onPrimary: Colors.white,
    ),
  );
}

/// 🌙 Dark Theme
ThemeData _buildDarkTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF121212),
    cardColor: const Color(0xFF2B1B12),
    primaryColor: Colors.brown,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFCF722C),
        foregroundColor: Colors.white,
        textStyle: const TextStyle(fontSize: 16),
      ),
    ),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFFCF722C),
      secondary: Color(0xFFFAD8A5),
      surface: Color(0xFF1E1E1E),
      onSurface: Colors.white,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
    ),
  );
}