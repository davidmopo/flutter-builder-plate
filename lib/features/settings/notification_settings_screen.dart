import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../services/settings_service.dart';
import '../../services/notification_service.dart';

/// Notification settings screen
class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool _notificationsEnabled = true;
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  final List<String> _subscribedTopics = [];

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final settings = await SettingsService.loadSettings();
    setState(() {
      _notificationsEnabled = settings.notificationsEnabled;
      _soundEnabled = settings.soundEnabled;
      _vibrationEnabled = settings.vibrationEnabled;
    });
  }

  Future<void> _toggleNotifications(bool value) async {
    await SettingsService.setNotificationsEnabled(value);
    setState(() => _notificationsEnabled = value);

    if (value) {
      await NotificationService.requestPermission();
    }
  }

  Future<void> _toggleSound(bool value) async {
    await SettingsService.setSoundEnabled(value);
    setState(() => _soundEnabled = value);
  }

  Future<void> _toggleVibration(bool value) async {
    await SettingsService.setVibrationEnabled(value);
    setState(() => _vibrationEnabled = value);
  }

  Future<void> _toggleTopic(String topic, bool subscribe) async {
    if (subscribe) {
      await NotificationService.subscribeToTopic(topic);
      setState(() => _subscribedTopics.add(topic));
    } else {
      await NotificationService.unsubscribeFromTopic(topic);
      setState(() => _subscribedTopics.remove(topic));
    }

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            subscribe
                ? 'Subscribed to $topic notifications'
                : 'Unsubscribed from $topic notifications',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Settings'),
      ),
      body: ListView(
        children: [
          // General Settings
          _buildSectionHeader('General'),
          SwitchListTile(
            secondary: Icon(Icons.notifications, color: AppColors.primary),
            title: const Text('Enable Notifications'),
            subtitle: const Text('Receive push notifications'),
            value: _notificationsEnabled,
            onChanged: _toggleNotifications,
          ),
          const Divider(height: 1),
          SwitchListTile(
            secondary: Icon(Icons.volume_up, color: AppColors.primary),
            title: const Text('Sound'),
            subtitle: const Text('Play sound for notifications'),
            value: _soundEnabled,
            onChanged: _notificationsEnabled ? _toggleSound : null,
          ),
          const Divider(height: 1),
          SwitchListTile(
            secondary: Icon(Icons.vibration, color: AppColors.primary),
            title: const Text('Vibration'),
            subtitle: const Text('Vibrate for notifications'),
            value: _vibrationEnabled,
            onChanged: _notificationsEnabled ? _toggleVibration : null,
          ),
          const Divider(height: 1),

          // Notification Topics
          _buildSectionHeader('Notification Topics'),
          _buildTopicTile(
            'news',
            'News & Updates',
            'Get the latest news and updates',
          ),
          const Divider(height: 1),
          _buildTopicTile(
            'promotions',
            'Promotions',
            'Receive special offers and promotions',
          ),
          const Divider(height: 1),
          _buildTopicTile(
            'reminders',
            'Reminders',
            'Get helpful reminders',
          ),
          const Divider(height: 1),
          _buildTopicTile(
            'updates',
            'App Updates',
            'Notifications about new features',
          ),
          const Divider(height: 1),

          const SizedBox(height: 24),

          // Test Notification
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: OutlinedButton.icon(
              onPressed: _notificationsEnabled
                  ? () async {
                      final notification = NotificationModel(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        title: 'Test Notification',
                        body: 'This is a test notification from settings',
                        type: NotificationType.general,
                      );
                      await NotificationService.showNotification(notification);
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Test notification sent'),
                          ),
                        );
                      }
                    }
                  : null,
              icon: const Icon(Icons.send),
              label: const Text('Send Test Notification'),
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

  Widget _buildTopicTile(String topic, String title, String subtitle) {
    final isSubscribed = _subscribedTopics.contains(topic);

    return SwitchListTile(
      secondary: Icon(
        _getTopicIcon(topic),
        color: AppColors.primary,
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      value: isSubscribed,
      onChanged: _notificationsEnabled
          ? (value) => _toggleTopic(topic, value)
          : null,
    );
  }

  IconData _getTopicIcon(String topic) {
    switch (topic) {
      case 'news':
        return Icons.newspaper;
      case 'promotions':
        return Icons.local_offer;
      case 'reminders':
        return Icons.alarm;
      case 'updates':
        return Icons.system_update;
      default:
        return Icons.notifications;
    }
  }
}

// Import notification model
import '../../core/models/notification_model.dart';

