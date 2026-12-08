import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_club_hub/providers/auth_provider.dart';
import 'package:smart_club_hub/screens/dashboard/events_tab.dart';
import 'package:smart_club_hub/screens/dashboard/finances_tab.dart';
import 'package:smart_club_hub/screens/dashboard/members_tab.dart';
import 'package:smart_club_hub/screens/dashboard/projects_tab.dart';
import 'package:smart_club_hub/screens/gamification/gamification_screen.dart';
import 'package:smart_club_hub/screens/profile/profile_management_screen.dart';
import 'package:smart_club_hub/screens/engagement/student_engagement_screen.dart';
import 'package:smart_club_hub/screens/chat/chat_groups_screen.dart';
import 'package:smart_club_hub/screens/community/community_screen.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/animated_gradient_background.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  final String clubName;

  const DashboardScreen({
    super.key,
    this.clubName = "Your Club",
  });

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  int _currentIndex = 0;
  final List<Widget> _tabs = [
    const ProjectsTab(),
    const EventsTab(),
    const MembersTab(),
    const FinancesTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.primaryPurple.withOpacity(0.8),
                AppTheme.secondaryBlue.withOpacity(0.6),
                AppTheme.primaryPink.withOpacity(0.4),
              ],
            ),
          ),
        ),
        title: Text(
          widget.clubName,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                offset: Offset(0, 1),
                blurRadius: 2,
                color: Colors.black26,
              ),
            ],
          ),
        ),
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(Icons.person, color: Colors.white),
              onPressed: () {
                _showProfilePopupMenu(context);
              },
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {
              // TODO: Implement settings screen
            },
          ),
        ],
      ),
      body: AnimatedGradientBackground(
        colors: [
          AppTheme.primaryPurple.withOpacity(0.1),
          AppTheme.secondaryBlue.withOpacity(0.1),
          AppTheme.primaryPink.withOpacity(0.1),
          AppTheme.primaryPurple.withOpacity(0.05),
        ],
        duration: const Duration(seconds: 4),
        child: _tabs[_currentIndex],
      ),
      bottomNavigationBar: Container(
        height: 60.h, // Explicitly set the height to avoid overflow
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withOpacity(0.9),
              Colors.white.withOpacity(0.8),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryPurple.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomAppBar(
          color: Colors.transparent,
          elevation: 0,
          shape: const CircularNotchedRectangle(),
          notchMargin: 8.0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildBottomNavItem(
                icon: Icons.work_rounded,
                label: 'Projects',
                index: 0,
              ),
              _buildBottomNavItem(
                icon: Icons.event_rounded,
                label: 'Events',
                index: 1,
              ),
              const SizedBox(width: 40), // Spacer for FAB
              _buildBottomNavItem(
                icon: Icons.people_rounded,
                label: 'Members',
                index: 2,
              ),
              _buildBottomNavItem(
                icon: Icons.account_balance_wallet_rounded,
                label: 'Finances',
                index: 3,
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppTheme.primaryGradient,
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryPurple.withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () {
            _showDashboardOptions(context);
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: const Icon(Icons.apps_rounded, color: Colors.white),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildBottomNavItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = _currentIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _currentIndex = index),
        borderRadius: BorderRadius.circular(20.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? AppTheme.primaryPurple : Colors.grey,
            ),
            SizedBox(height: 2.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 10.sp,
                color: isSelected ? AppTheme.primaryPurple : Colors.grey,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDashboardOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        ),
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              'Quick Actions',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.lightText,
                  ),
            ),
            SizedBox(height: 20.h),
            _buildOptionTile(
              context,
              icon: Icons.analytics_rounded,
              title: 'Student Engagement',
              subtitle: 'View engagement analytics',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const StudentEngagementScreen(),
                  ),
                );
              },
            ),
            _buildOptionTile(
              context,
              icon: Icons.chat_rounded,
              title: 'Chat Groups',
              subtitle: 'Join domain discussions',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ChatGroupsScreen(),
                  ),
                );
              },
            ),
            _buildOptionTile(
              context,
              icon: Icons.people_alt_rounded,
              title: 'Community Hub',
              subtitle: 'Connect with alumni and mentors',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CommunityScreen(),
                  ),
                );
              },
            ),
            _buildOptionTile(
              context,
              icon: Icons.emoji_events_rounded,
              title: 'Gamification',
              subtitle: 'View leaderboards and badges',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const GamificationScreen(),
                  ),
                );
              },
            ),
            _buildOptionTile(
              context,
              icon: Icons.assessment_rounded,
              title: 'View Analytics',
              subtitle: 'Club performance insights',
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to analytics
              },
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: AppTheme.primaryPurple.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(icon, color: AppTheme.primaryPurple),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      onTap: onTap,
    );
  }

  void _showProfilePopupMenu(BuildContext context) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    showMenu(
      context: context,
      position: RelativeRect.fromRect(
        Rect.fromPoints(
          const Offset(0, 0),
          overlay.size.bottomRight(Offset.zero),
        ),
        Offset.zero & overlay.size,
      ),
      items: [
        const PopupMenuItem(
          value: 'edit_profile',
          child: Text('Edit Profile'),
        ),
        const PopupMenuItem(
          value: 'logout',
          child: Text('Logout'),
        ),
      ],
    ).then((value) {
      if (!context.mounted) return;
      if (value == 'edit_profile') {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => const ProfileManagementScreen()),
        );
      } else if (value == 'logout') {
        ref.read(authProvider.notifier).logout();
      }
    });
  }
}