import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_club_hub/providers/auth_provider.dart';
import 'package:smart_club_hub/screens/profile/profile_screen.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _notificationsEnabled = true;

  Future<void> _handleLogout() async {
    await ref.read(authProvider.notifier).logout();
    if (mounted) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider).user;

    return Scaffold(
      backgroundColor: AppTheme.lightBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF1A1625),
                Color(0xFF2D1B4E),
                Color(0xFF1E293B),
              ],
            ),
          ),
        ),
        title: const Text(
          'Settings',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          GlassCard(
            backgroundColor: Colors.white,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.person_rounded,
                    color: AppTheme.primaryPurple,
                  ),
                  title: const Text('Account'),
                  subtitle: Text(user?.email ?? 'Not signed in'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfileScreen(),
                      ),
                    );
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(
                    Icons.notifications_rounded,
                    color: AppTheme.primaryPurple,
                  ),
                  title: const Text('Notifications'),
                  subtitle: const Text('Receive club updates and reminders'),
                  value: _notificationsEnabled,
                  onChanged: (val) {
                    setState(() => _notificationsEnabled = val);
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 14.h),
          GlassCard(
            backgroundColor: Colors.white,
            child: Column(
              children: [
                const ListTile(
                  leading: Icon(
                    Icons.info_outline_rounded,
                    color: AppTheme.primaryPurple,
                  ),
                  title: Text('App Version'),
                  subtitle: Text('1.0.0'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(
                    Icons.logout_rounded,
                    color: Colors.redAccent,
                  ),
                  title: const Text(
                    'Logout',
                    style: TextStyle(color: Colors.redAccent),
                  ),
                  onTap: _handleLogout,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
