import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

import '../main.dart'; // themeNotifier

/// ✅ SettingsScreen (DailyQuest V2)
/// - No authentication / logout
/// - Local-first diary
/// - Biometric protection
/// - Theme & app preferences
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  /// Toggles
  bool _notificationsEnabled = true;
  bool _biometricEnabled = true;
  late bool _isDarkMode;

  final LocalAuthentication _localAuth = LocalAuthentication();

  @override
  void initState() {
    super.initState();
    _isDarkMode = themeNotifier.value == ThemeMode.dark;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFCF722C),
        title: const Text(
          "SETTINGS",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// ================= GENERAL =================
            _buildSectionCard(
              title: "GENERAL",
              children: [
                SwitchListTile(
                  title: const Text("Notifications"),
                  value: _notificationsEnabled,
                  activeColor: colors.primary,
                  onChanged: (val) {
                    setState(() => _notificationsEnabled = val);
                  },
                ),
                SwitchListTile(
                  title: const Text("Dark Mode"),
                  value: _isDarkMode,
                  activeColor: colors.primary,
                  onChanged: (val) {
                    setState(() {
                      _isDarkMode = val;
                      themeNotifier.value =
                          val ? ThemeMode.dark : ThemeMode.light;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// ================= SECURITY =================
            _buildSectionCard(
              title: "SECURITY",
              children: [
                SwitchListTile(
                  title: const Text("Biometric Lock"),
                  subtitle:
                      const Text("Require fingerprint to open diary"),
                  value: _biometricEnabled,
                  activeColor: colors.primary,
                  onChanged: (val) {
                    setState(() => _biometricEnabled = val);
                  },
                ),
                _buildNavTile(
                  icon: Icons.fingerprint,
                  text: "Test Fingerprint",
                  onTap: _testBiometric,
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// ================= APP INFO =================
            _buildSectionCard(
              title: "APP INFORMATION",
              children: [
                _buildNavTile(
                  icon: Icons.help_outline,
                  text: "Help & Support",
                  onTap: () {
                    _showSnack("Help & Support coming soon");
                  },
                ),
                _buildNavTile(
                  icon: Icons.privacy_tip_outlined,
                  text: "Privacy Policy",
                  onTap: () {
                    _showSnack("Privacy policy coming soon");
                  },
                ),
                _buildNavTile(
                  icon: Icons.info_outline,
                  text: "About",
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: "DailyQuest",
                      applicationVersion: "2.0.0",
                      applicationLegalese: "© 2025 DailyQuest",
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// ================= BIOMETRIC TEST =================
  Future<void> _testBiometric() async {
    try {
      final authenticated = await _localAuth.authenticate(
        localizedReason: 'Confirm fingerprint to test biometric lock',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );

      _showSnack(
        authenticated ? "Fingerprint verified ✔" : "Verification failed",
      );
    } catch (e) {
      _showSnack("Biometric error: $e");
    }
  }

  /// ================= HELPERS =================
  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFFFF8D36),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildNavTile({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    final colors = Theme.of(context).colorScheme;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: colors.primary),
      title: Text(text),
      trailing:
          Icon(Icons.arrow_forward_ios, size: 16, color: colors.primary),
      onTap: onTap,
    );
  }
}
