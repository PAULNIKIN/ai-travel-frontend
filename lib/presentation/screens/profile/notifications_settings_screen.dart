import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../../core/app_state.dart';
import '../../../core/services/api_service.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';

class NotificationsSettingsScreen extends StatefulWidget {
  const NotificationsSettingsScreen({super.key});

  @override
  State<NotificationsSettingsScreen> createState() => _NotificationsSettingsScreenState();
}

class _NotificationsSettingsScreenState extends State<NotificationsSettingsScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _travelAlerts = true;
  bool _offersNotifications = false;

  @override
  void initState() {
    super.initState();
    _fetchSettings();
  }

  Future<void> _fetchSettings() async {
    try {
      final response = await http.get(
        Uri.parse('${ApiService.baseUrl}/profile/${AppState.currentUserEmail}'),
        headers: ApiService.headers,
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final n = data['notifications'] ?? {};
        setState(() {
          _pushNotifications = n['push'] ?? true;
          _emailNotifications = n['email'] ?? true;
          _travelAlerts = n['alerts'] ?? true;
          _offersNotifications = n['offers'] ?? false;
        });
      }
    } catch (e) {
      debugPrint('Error fetching notifications: $e');
    }
  }

  void _updateSettings(String key, bool value) async {
    setState(() {
      if (key == 'push') _pushNotifications = value;
      if (key == 'email') _emailNotifications = value;
      if (key == 'alerts') _travelAlerts = value;
      if (key == 'offers') _offersNotifications = value;
    });

    try {
      await http.put(
        Uri.parse('${ApiService.baseUrl}/profile/${AppState.currentUserEmail}'),
        headers: ApiService.headers,
        body: jsonEncode({
          'notifications': {
            'push': _pushNotifications,
            'email': _emailNotifications,
            'alerts': _travelAlerts,
            'offers': _offersNotifications,
          }
        }),
      );
    } catch (e) {
       debugPrint('Error updating notifications: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        children: [
          _buildToggle('Push Notifications', 'Receive push notifications on your device', _pushNotifications, (v) => _updateSettings('push', v)),
          _buildToggle('Email Notifications', 'Receive updates via email', _emailNotifications, (v) => _updateSettings('email', v)),
          _buildToggle('Travel Alerts', 'Get real-time updates about your trips', _travelAlerts, (v) => _updateSettings('alerts', v)),
          _buildToggle('Offers & Promotions', 'Receive special travel deals', _offersNotifications, (v) => _updateSettings('offers', v)),
        ],
      ),
    );
  }

  Widget _buildToggle(String title, String subtitle, bool value, Function(bool) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.primaryBlue,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor: Theme.of(context).colorScheme.surface,
      ),
    );
  }
}
