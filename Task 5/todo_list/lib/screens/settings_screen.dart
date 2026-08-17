import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({required this.preferences, super.key});

  final SharedPreferences preferences;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const String _notificationsKey = 'notifications_enabled';

  late bool _notificationsEnabled;

  @override
  void initState() {
    super.initState();

    _notificationsEnabled =
        widget.preferences.getBool(_notificationsKey) ?? false;
  }

  Future<void> _changeNotificationSetting(bool enabled) async {
    setState(() {
      _notificationsEnabled = enabled;
    });

    final bool saved = await widget.preferences.setBool(
      _notificationsKey,
      enabled,
    );

    if (!saved && mounted) {
      setState(() {
        _notificationsEnabled = !enabled;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save the setting.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: SwitchListTile(
            value: _notificationsEnabled,
            onChanged: _changeNotificationSetting,
            secondary: const Icon(Icons.notifications_outlined),
            title: const Text('Notifications'),
            subtitle: Text(
              _notificationsEnabled
                  ? 'Notifications are enabled'
                  : 'Notifications are disabled',
            ),
          ),
        ),
      ],
    );
  }
}
