import 'package:dailyquest_version2/navigation/app_navigation_layout.dart';
import 'package:dailyquest_version2/navigation/get_started_screen.dart';
import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

class BiometricGate extends StatefulWidget {
  const BiometricGate({super.key});

  @override
  State<BiometricGate> createState() => _BiometricGateState();
}

class _BiometricGateState extends State<BiometricGate> {
  final LocalAuthentication _auth = LocalAuthentication();
  bool _isAuthenticating = false;
  String _message = 'Tap to unlock DailyQuest';

  Future<void> _authenticate() async {
    if (_isAuthenticating) return;

    debugPrint('🟡 AUTH START');

    setState(() {
      _isAuthenticating = true;
      _message = 'Authenticating...';
    });

    try {
      final isSupported = await _auth.isDeviceSupported();
      debugPrint('🟢 Device supported: $isSupported');

      final canCheck = await _auth.canCheckBiometrics;
      debugPrint('🟢 Can check biometrics: $canCheck');

      if (!isSupported || !canCheck) {
        debugPrint('🟠 Biometrics not available → GetStarted');
        _goGetStarted();
        return;
      }

      final authenticated = await _auth.authenticate(
        localizedReason: 'Unlock your DailyQuest diary',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
          useErrorDialogs: true,
        ),
      );

      debugPrint('🟢 AUTH RESULT: $authenticated');

      if (!mounted) return;

      authenticated ? _goHome() : _goGetStarted();
    } catch (e, stack) {
      debugPrint('🔴 BIOMETRIC ERROR: $e');
      debugPrint(stack.toString());
      _goGetStarted();
    } finally {
      if (mounted) {
        setState(() {
          _isAuthenticating = false;
          _message = 'Tap to unlock DailyQuest';
        });
      }
    }
  }

  void _goHome() {
    debugPrint('➡️ Navigating to AppNavigationLayout');
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const AppNavigationLayout()),
    );
  }

  void _goGetStarted() {
    debugPrint('➡️ Navigating to GetStartedScreen');
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const GetStartedScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.fingerprint, size: 80),
            const SizedBox(height: 20),
            Text(_message, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _authenticate,
              child: const Text('Unlock'),
            ),
          ],
        ),
      ),
    );
  }
}