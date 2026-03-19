import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/app_state.dart';
import '../../../core/services/api_service.dart';
import '../auth/login_screen.dart';
import '../wishlist/wishlist_screen.dart';
import 'edit_profile_screen.dart';
import 'payment_methods_screen.dart';
import 'notifications_settings_screen.dart';
import 'help_center_screen.dart';
import 'terms_of_service_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _name = 'User';
  String _email = AppState.currentUserEmail;
  String? _profilePicture;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  Future<void> _fetchProfile() async {
    _email = AppState.currentUserEmail;
    setState(() => _isLoading = true);
    try {
      final response = await http.get(
        Uri.parse('${ApiService.baseUrl}/profile/$_email'),
        headers: ApiService.headers,
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _name = data['name'] ?? 'User';
          _email = data['email'] ?? AppState.currentUserEmail;
          _profilePicture = data['profilePicture'];
        });
      }
    } catch (e) {
      debugPrint('Error fetching profile: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
      ),
      body: _isLoading 
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _fetchProfile,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: AppConstants.paddingLarge),
                    _buildProfileHeader(context),
                    const SizedBox(height: AppConstants.paddingLarge),
                    _buildSettingsList(context),
                    const SizedBox(height: AppConstants.paddingLarge),
                    const Text(
                      'Version 1.0.0',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final result = await Navigator.push(
          context, 
          MaterialPageRoute(builder: (_) => const EditProfileScreen())
        );
        if (result == true) {
          _fetchProfile();
        }
      },
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
              backgroundImage: _profilePicture != null ? NetworkImage(_profilePicture!) : null,
              child: _profilePicture == null ? const Icon(Icons.person, size: 50, color: AppColors.primaryBlue) : null,
            ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.primaryBlue,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.edit, size: 16, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            _name,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 24),
          ),
          const SizedBox(height: 4),
          Text(
            _email,
            style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6)),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsList(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('Account'),
          _buildSettingsItem(context, Icons.person_outline, 'Personal Information', onTap: () async {
            final result = await Navigator.push(
              context, 
              MaterialPageRoute(builder: (_) => const EditProfileScreen())
            );
            if (result == true) {
              _fetchProfile(); // Refresh if updated
            }
          }),
          _buildSettingsItem(context, Icons.favorite_border, 'My Wishlist', onTap: () {
             Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistScreen()));
          }),
          _buildSettingsItem(context, Icons.payment, 'Payment Methods', onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const PaymentMethodsScreen()));
          }),
          _buildSettingsItem(context, Icons.notifications_none, 'Notifications', onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsSettingsScreen()));
          }),
          
          const SizedBox(height: 24),
          _buildSectionHeader('Preferences'),
          _buildSettingsItem(context, Icons.language, 'Language', trailing: 'English', onTap: () {
            _showSelectionDialog(context, 'Language', ['English', 'Spanish', 'French', 'German', 'Japanese']);
          }),
          _buildSettingsItem(context, Icons.attach_money, 'Currency', trailing: 'USD', onTap: () {
            _showSelectionDialog(context, 'Currency', ['USD', 'EUR', 'GBP', 'JPY', 'CAD']);
          }),
          _buildThemeToggleItem(context),
          
          const SizedBox(height: 24),
          _buildSectionHeader('Support'),
          _buildSettingsItem(context, Icons.help_outline, 'Help Center', onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpCenterScreen()));
          }),
          _buildSettingsItem(context, Icons.info_outline, 'Terms of Service', onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const TermsOfServiceScreen()));
          }),
          
          const SizedBox(height: 24),
          ListTile(
            leading: const Icon(Icons.logout, color: AppColors.error),
            title: const Text('Log Out', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.bold)),
            onTap: () => _handleLogout(context),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 8.0),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingsItem(BuildContext context, IconData icon, String title, {String? trailing, VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7)),
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing != null) 
            Text(trailing, style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5))),
          if (trailing != null) const SizedBox(width: 8),
          Icon(Icons.chevron_right, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3)),
        ],
      ),
      onTap: onTap ?? () {},
    );
  }
  
  Widget _buildThemeToggleItem(BuildContext context) {
     return ValueListenableBuilder<ThemeMode>(
       valueListenable: AppState.themeMode,
       builder: (context, themeMode, child) {
         return ListTile(
          leading: Icon(
            themeMode == ThemeMode.dark ? Icons.dark_mode : Icons.dark_mode_outlined, 
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7)
          ),
          title: const Text('Dark Mode'),
          trailing: Switch(
            value: themeMode == ThemeMode.dark,
            onChanged: (value) {
               AppState.toggleTheme();
            },
            activeColor: AppColors.primaryBlue,
          ),
        );
       },
     );
  }

  void _handleLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }

  void _showSelectionDialog(BuildContext context, String title, List<String> options) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Select $title'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: options.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(options[index]),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$title updated to ${options[index]}')),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
