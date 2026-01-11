import 'package:flutter/material.dart';
import '../navigation/app_navigation_layout.dart';
import 'biometric_service.dart';

class BiometricGate extends StatefulWidget {
  const BiometricGate({super.key});

  @override
  State<BiometricGate> createState() => _BiometricGateState();
}

class _BiometricGateState extends State<BiometricGate> {
  final _biometric = BiometricService();

  @override
  void initState() {
    super.initState();
    _unlock();
  }

  Future<void> _unlock() async {
    final success = await _biometric.authenticate();

    if (!mounted) return;

    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AppNavigationLayout()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "🔐 Unlocking DailyQuest...",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
