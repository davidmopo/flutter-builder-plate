import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/models/app_settings.dart' as models;
import '../../services/settings_service.dart';
import '../../services/auth_service.dart';
import 'profile_settings_screen.dart';
import 'notification_settings_screen.dart';
import '../auth/login_screen.dart';

/// Main settings screen
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  models.AppSettings _settings = SettingsService.currentSettings;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final settings = await SettingsService.loadSettings();
    setState(() => _settings = settings);
  }

  Future<void> _updateThemeMode(models.ThemeMode mode) async {
    await SettingsService.setThemeMode(mode);
    setState(() => _settings = _settings.copyWith(themeMode: mode));
    
    // Notify app to rebuild with new theme
    if (mounted) {
      // This will be handled by the main app
    }
  }

  Future<void> _signOut() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      await AuthService.signOut();
      if (mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          // User Profile Section
          if (user != null)
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.primaryDark,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    backgroundImage: user.photoURL != null
                        ? NetworkImage(user.photoURL!)
                        : null,
                    child: user.photoURL == null
                        ? Icon(
                            Icons.person,
                            size: 40,
                            color: AppColors.primary,
                          )
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    user.displayName ?? 'User',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user.email ?? '',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 8),

          // Appearance Section
          _buildSectionHeader('Appearance'),
          _buildThemeTile(),
          const Divider(height: 1),

          // Notifications Section
          _buildSectionHeader('Notifications'),
          _buildListTile(
            icon: Icons.notifications,
            title: 'Notification Settings',
            subtitle: 'Manage notification preferences',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const NotificationSettingsScreen(),
                ),
              );
            },
          ),
          const Divider(height: 1),

          // Account Section
          _buildSectionHeader('Account'),
          _buildListTile(
            icon: Icons.person,
            title: 'Profile Settings',
            subtitle: 'Edit your profile information',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProfileSettingsScreen(),
                ),
              );
            },
          ),
          const Divider(height: 1),
          _buildListTile(
            icon: Icons.lock,
            title: 'Change Password',
            subtitle: 'Update your password',
            onTap: () {
              // TODO: Navigate to change password screen
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Change password coming soon')),
              );
            },
          ),
          const Divider(height: 1),

          // About Section
          _buildSectionHeader('About'),
          _buildListTile(
            icon: Icons.info,
            title: 'About App',
            subtitle: 'Version 1.0.0',
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'Flutter Builder Plate',
                applicationVersion: '1.0.0',
                applicationIcon: const Icon(Icons.flutter_dash, size: 48),
                children: [
                  const Text(
                    'A comprehensive Flutter boilerplate with authentication, AI integration, and more.',
                  ),
                ],
              );
            },
          ),
          const Divider(height: 1),
          _buildListTile(
            icon: Icons.privacy_tip,
            title: 'Privacy Policy',
            onTap: () {
              // TODO: Show privacy policy
            },
          ),
          const Divider(height: 1),
          _buildListTile(
            icon: Icons.description,
            title: 'Terms of Service',
            onTap: () {
              // TODO: Show terms of service
            },
          ),
          const Divider(height: 1),

          const SizedBox(height: 24),

          // Sign Out Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ElevatedButton.icon(
              onPressed: _signOut,
              icon: const Icon(Icons.logout),
              label: const Text('Sign Out'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
    Widget? trailing,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: trailing ?? const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  Widget _buildThemeTile() {
    return ListTile(
      leading: Icon(Icons.palette, color: AppColors.primary),
      title: const Text('Theme'),
      subtitle: Text(_getThemeModeText(_settings.themeMode)),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showThemeDialog(),
    );
  }

  String _getThemeModeText(models.ThemeMode mode) {
    switch (mode) {
      case models.ThemeMode.light:
        return 'Light';
      case models.ThemeMode.dark:
        return 'Dark';
      case models.ThemeMode.system:
        return 'System Default';
    }
  }

  Future<void> _showThemeDialog() async {
    final selected = await showDialog<models.ThemeMode>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choose Theme'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<models.ThemeMode>(
              title: const Text('Light'),
              value: models.ThemeMode.light,
              groupValue: _settings.themeMode,
              onChanged: (value) => Navigator.pop(context, value),
            ),
            RadioListTile<models.ThemeMode>(
              title: const Text('Dark'),
              value: models.ThemeMode.dark,
              groupValue: _settings.themeMode,
              onChanged: (value) => Navigator.pop(context, value),
            ),
            RadioListTile<models.ThemeMode>(
              title: const Text('System Default'),
              value: models.ThemeMode.system,
              groupValue: _settings.themeMode,
              onChanged: (value) => Navigator.pop(context, value),
            ),
          ],
        ),
      ),
    );

    if (selected != null) {
      await _updateThemeMode(selected);
    }
  }
}

