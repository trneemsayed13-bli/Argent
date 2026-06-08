import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/settings_provider.dart';  // ✅ مسار صحيح
import '../../providers/user_provider.dart';       // ✅ مسار صحيح
import 'login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Account
              _buildHeader('Account'),
              _buildItem(Icons.person, 'Edit Profile', () {
                _showMsg(context, 'Edit Profile');
              }),
              _buildItem(Icons.lock, 'Change Password', () {
                _showMsg(context, 'Change Password');
              }),

              const Divider(height: 32),

              // App Settings
              _buildHeader('App Settings'),

              // Notifications
              SwitchListTile(
                value: true,
                onChanged: (val) {
                  _showMsg(context, val ? 'Notifications ON' : 'Notifications OFF');
                },
                title: const Text('Notifications'),
                subtitle: const Text('Receive notifications'),
                secondary: const Icon(Icons.notifications, color: Colors.purple),
                activeThumbColor: Colors.purple,
              ),

              // Dark Mode - ✅ يعمل فعلياً
              SwitchListTile(
                value: settings.isDarkMode,
                onChanged: (val) {
                  settings.toggleDarkMode(val);
                },
                title: const Text('Dark Mode'),
                subtitle: const Text('Use dark theme'),
                secondary: Icon(
                  settings.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  color: Colors.purple,
                ),
                activeThumbColor: Colors.purple,
              ),

              // Language - ✅ يعمل فعلياً
              ListTile(
                leading: const Icon(Icons.language, color: Colors.purple),
                title: const Text('Language'),
                subtitle: Text(settings.language),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => _showLanguageDialog(context, settings),
              ),

              const Divider(height: 32),

              // Support
              _buildHeader('Support'),
              _buildItem(Icons.help_outline, 'Help & FAQ', () {
                _showMsg(context, 'Help Center');
              }),
              _buildItem(Icons.privacy_tip_outlined, 'Privacy Policy', () {
                _showMsg(context, 'Privacy Policy');
              }),
              _buildItem(Icons.info_outline, 'About', () {
                _showAbout(context);
              }),

              const Divider(height: 32),

              // Danger Zone
              _buildHeader('Danger Zone', color: Colors.red),
              _buildItem(Icons.logout, 'Logout', () {
                _confirmLogout(context);
              }, textColor: Colors.red),
              _buildItem(Icons.delete_forever, 'Delete Account', () {
                _confirmDelete(context);
              }, textColor: Colors.red),

              const SizedBox(height: 20),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader(String title, {Color color = Colors.purple}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  Widget _buildItem(IconData icon, String title, VoidCallback onTap, {Color? textColor}) {
    return ListTile(
      leading: Icon(icon, color: textColor ?? Colors.purple),
      title: Text(title, style: textColor != null ? TextStyle(color: textColor) : null),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  void _showMsg(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 2)),
    );
  }

  void _showLanguageDialog(BuildContext context, SettingsProvider settings) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('English'),
              onTap: () {
                settings.setLanguage('English');
                Navigator.pop(ctx);
              },
            ),
            ListTile(
              title: const Text('Turkce'),
              onTap: () {
                settings.setLanguage('Turkce');
                Navigator.pop(ctx);
              },
            ),
            ListTile(
              title: const Text('العربية'),
              onTap: () {
                settings.setLanguage('العربية');
                Navigator.pop(ctx);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAbout(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Argent',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.shopping_bag, size: 48, color: Colors.purple),
      children: const [
        Text('Silver Jewelry Shopping App'),
        SizedBox(height: 8),
        Text('Developed with Flutter'),
      ],
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<UserProvider>().logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
              );
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text('This action cannot be undone!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _showMsg(context, 'Account Deleted (Demo)');
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}