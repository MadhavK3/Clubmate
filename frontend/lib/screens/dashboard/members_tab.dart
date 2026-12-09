import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/screens/ai_assistant/ai_assistant_screen.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';

class MembersTab extends StatefulWidget {
  const MembersTab({super.key});

  @override
  State<MembersTab> createState() => _MembersTabState();
}

class _MembersTabState extends State<MembersTab> {
  final List<MemberData> _members = [
    MemberData(
      name: "Alex Johnson",
      role: "President",
      department: "Computer Science",
      year: "Final Year",
      avatar: "A",
      xp: 2450,
      badges: ["Leader", "Innovator", "Mentor"],
      isOnline: true,
      joinDate: DateTime(2023, 8, 15),
    ),
    MemberData(
      name: "Sarah Chen",
      role: "Vice President",
      department: "Information Technology",
      year: "3rd Year",
      avatar: "S",
      xp: 2100,
      badges: ["Organizer", "Designer", "Team Player"],
      isOnline: false,
      joinDate: DateTime(2023, 9, 2),
    ),
    MemberData(
      name: "Michael Rodriguez",
      role: "Treasurer",
      department: "Business Administration",
      year: "2nd Year",
      avatar: "M",
      xp: 1800,
      badges: ["Finance Expert", "Planner"],
      isOnline: true,
      joinDate: DateTime(2023, 9, 10),
    ),
    MemberData(
      name: "Emma Wilson",
      role: "Event Coordinator",
      department: "Marketing",
      year: "3rd Year",
      avatar: "E",
      xp: 1950,
      badges: ["Event Planner", "Creative", "Networker"],
      isOnline: true,
      joinDate: DateTime(2023, 8, 28),
    ),
    MemberData(
      name: "David Kim",
      role: "Technical Lead",
      department: "Computer Engineering",
      year: "Final Year",
      avatar: "D",
      xp: 2200,
      badges: ["Developer", "Problem Solver", "Innovator"],
      isOnline: false,
      joinDate: DateTime(2023, 9, 5),
    ),
    MemberData(
      name: "Lisa Thompson",
      role: "Marketing Head",
      department: "Communications",
      year: "2nd Year",
      avatar: "L",
      xp: 1600,
      badges: ["Content Creator", "Social Media Expert"],
      isOnline: true,
      joinDate: DateTime(2023, 10, 1),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppTheme.lightBackground,
        appBar: AppBar(
          backgroundColor: AppTheme.lightBackground,
          elevation: 0,
          flexibleSpace: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TabBar(
                tabs: [
                  Tab(text: 'Members'),
                  Tab(text: 'Chat'),
                ],
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildMembersList(),
            _buildChatSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildMembersList() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          FadeInDown(
            child: Row(
              children: [
                Text(
                  "Club Members",
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.lightText,
                      ),
                ),
                const Spacer(),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    "${_members.length} Members",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.lightText,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20.h),

          // Stats Cards
          FadeInUp(
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    title: "Online Now",
                    value: "${_members.where((m) => m.isOnline).length}",
                    icon: Icons.circle,
                    color: AppTheme.success,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildStatCard(
                    title: "New This Month",
                    value: "3",
                    icon: Icons.person_add_rounded,
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20.h),

          // Search Bar
          FadeInUp(
            delay: const Duration(milliseconds: 200),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.2),
                ),
              ),
              child: const TextField(
                style: TextStyle(color: AppTheme.lightText),
                decoration: InputDecoration(
                  hintText: "Search members...",
                  hintStyle: TextStyle(
                    color: Colors.grey,
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: Colors.grey,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),

          SizedBox(height: 20.h),

          // Members List
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: _members.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: _buildMemberCard(_members[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatSection() {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.all(20.w),
            children: [
              ListTile(
                leading: const CircleAvatar(child: Text("AI")),
                title: const Text("AI Assistant"),
                subtitle: const Text("Ask me anything!"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const AIAssistantScreen()),
                  );
                },
              ),
              const Divider(),
              ..._members.map((member) => ListTile(
                    leading: CircleAvatar(child: Text(member.avatar)),
                    title: Text(member.name),
                    subtitle: Text(member.isOnline ? "Online" : "Offline"),
                    onTap: () {
                      // TODO: Implement chat with member
                    },
                  )),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 20.w,
                  ),
                ),
                const Spacer(),
                Text(
                  value,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMemberCard(MemberData member) {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            // Avatar
            Stack(
              children: [
                Container(
                  width: 50.w,
                  height: 50.h,
                  decoration: const BoxDecoration(
                    gradient: AppTheme.cardGradient,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      member.avatar,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ),
                if (member.isOnline)
                  Positioned(
                    bottom: 2.h,
                    right: 2.w,
                    child: Container(
                      width: 14.w,
                      height: 14.h,
                      decoration: BoxDecoration(
                        color: AppTheme.success,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Theme.of(context).colorScheme.surface,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            SizedBox(width: 16.w),

            // Member Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          member.name,
                          overflow: TextOverflow.ellipsis,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 6.w, vertical: 2.h),
                        decoration: BoxDecoration(
                          color: _getRoleColor(member.role).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          member.role,
                          overflow: TextOverflow.ellipsis,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: _getRoleColor(member.role),
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    "${member.department} • ${member.year}",
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey,
                        ),
                  ),
                  SizedBox(height: 8.h),
                  Wrap(
                    spacing: 12.w,
                    runSpacing: 4.h,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.star_rounded,
                            size: 14.w,
                            color: AppTheme.warning,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            "${member.xp} XP",
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppTheme.warning,
                                      fontWeight: FontWeight.w600,
                                    ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.calendar_today_rounded,
                            size: 14.w,
                            color: Colors.grey,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            "Joined ${_formatJoinDate(member.joinDate)}",
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Colors.grey,
                                    ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(width: 8.w),

            // Badges
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppTheme.primaryPurple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                "${member.badges.length} badges",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.primaryPurple,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getRoleColor(String role) {
    switch (role) {
      case "President":
        return AppTheme.primaryPurple;
      case "Vice President":
        return AppTheme.primaryBlue;
      case "Treasurer":
        return AppTheme.primaryPink;
      case "Event Coordinator":
        return AppTheme.success;
      case "Technical Lead":
        return AppTheme.warning;
      case "Marketing Head":
        return AppTheme.secondaryPurple;
      default:
        return Colors.grey;
    }
  }

  String _formatJoinDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date).inDays;

    if (difference < 30) {
      return "${difference}d ago";
    } else if (difference < 365) {
      final months = (difference / 30).floor();
      return "${months}m ago";
    } else {
      final years = (difference / 365).floor();
      return "${years}y ago";
    }
  }
}

class MemberData {
  final String name;
  final String role;
  final String department;
  final String year;
  final String avatar;
  final int xp;
  final List<String> badges;
  final bool isOnline;
  final DateTime joinDate;

  MemberData({
    required this.name,
    required this.role,
    required this.department,
    required this.year,
    required this.avatar,
    required this.xp,
    required this.badges,
    required this.isOnline,
    required this.joinDate,
  });
}