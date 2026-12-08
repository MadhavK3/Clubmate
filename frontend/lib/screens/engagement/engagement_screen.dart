import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';

class EngagementScreen extends StatefulWidget {
  const EngagementScreen({super.key});

  @override
  State<EngagementScreen> createState() => _EngagementScreenState();
}

class _EngagementScreenState extends State<EngagementScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  final List<LeaderboardData> _leaderboard = [
    LeaderboardData(
      name: "Alex Johnson",
      xp: 2450,
      level: 8,
      avatar: "A",
      badges: ["Leader", "Innovator", "Mentor"],
      rank: 1,
    ),
    LeaderboardData(
      name: "Sarah Chen",
      xp: 2100,
      level: 7,
      avatar: "S",
      badges: ["Organizer", "Designer", "Team Player"],
      rank: 2,
    ),
    LeaderboardData(
      name: "David Kim",
      xp: 2200,
      level: 7,
      avatar: "D",
      badges: ["Developer", "Problem Solver", "Innovator"],
      rank: 3,
    ),
    LeaderboardData(
      name: "Emma Wilson",
      xp: 1950,
      level: 6,
      avatar: "E",
      badges: ["Event Planner", "Creative", "Networker"],
      rank: 4,
    ),
    LeaderboardData(
      name: "Michael Rodriguez",
      xp: 1800,
      level: 6,
      avatar: "M",
      badges: ["Finance Expert", "Planner"],
      rank: 5,
    ),
  ];

  final List<BadgeData> _badges = [
    BadgeData(
      name: "Early Bird",
      description: "Attend 5 morning events",
      icon: Icons.wb_sunny_rounded,
      color: AppTheme.warning,
      isEarned: true,
      progress: 1.0,
    ),
    BadgeData(
      name: "Social Butterfly",
      description: "Connect with 20 members",
      icon: Icons.people_rounded,
      color: AppTheme.primaryBlue,
      isEarned: true,
      progress: 1.0,
    ),
    BadgeData(
      name: "Event Master",
      description: "Organize 3 successful events",
      icon: Icons.event_available_rounded,
      color: AppTheme.primaryPurple,
      isEarned: false,
      progress: 0.67,
    ),
    BadgeData(
      name: "Code Wizard",
      description: "Complete 10 coding challenges",
      icon: Icons.code_rounded,
      color: AppTheme.primaryPink,
      isEarned: false,
      progress: 0.4,
    ),
    BadgeData(
      name: "Mentor",
      description: "Help 5 new members",
      icon: Icons.school_rounded,
      color: AppTheme.success,
      isEarned: false,
      progress: 0.6,
    ),
    BadgeData(
      name: "Club Champion",
      description: "Earn 1000 XP points",
      icon: Icons.emoji_events_rounded,
      color: AppTheme.secondaryPurple,
      isEarned: true,
      progress: 1.0,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.primaryGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: EdgeInsets.all(20.w),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back_ios_rounded,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Engagement Hub",
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: const Icon(
                        Icons.emoji_events_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
              
              // XP Progress Card
              FadeInDown(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: _buildXPProgressCard(),
                ),
              ),
              
              SizedBox(height: 20.h),
              
              // Tabs
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.white.withOpacity(0.6),
                  tabs: const [
                    Tab(text: "Leaderboard"),
                    Tab(text: "Badges"),
                    Tab(text: "Achievements"),
                  ],
                ),
              ),
              
              // Tab Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildLeaderboardTab(),
                    _buildBadgesTab(),
                    _buildAchievementsTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildXPProgressCard() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 50.w,
                  height: 50.h,
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.star_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Your Progress",
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Level 6 • 1,850 XP",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: AppTheme.warning.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    "Rank #4",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.warning,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Progress to Level 7",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "150 / 300 XP",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4.r),
                  child: LinearProgressIndicator(
                    value: 0.5,
                    backgroundColor: Colors.grey.withOpacity(0.2),
                    valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryPurple),
                    minHeight: 8.h,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLeaderboardTab() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: ListView.builder(
        itemCount: _leaderboard.length,
        itemBuilder: (context, index) {
          final member = _leaderboard[index];
          return FadeInUp(
            delay: Duration(milliseconds: 100 * index),
            child: Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: _buildLeaderboardItem(member),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLeaderboardItem(LeaderboardData member) {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            // Rank
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                gradient: member.rank <= 3 ? AppTheme.primaryGradient : null,
                color: member.rank > 3 ? Colors.grey.withOpacity(0.2) : null,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  "#${member.rank}",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: member.rank <= 3 ? Colors.white : Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            
            SizedBox(width: 16.w),
            
            // Avatar
            Container(
              width: 50.w,
              height: 50.h,
              decoration: BoxDecoration(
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
            
            SizedBox(width: 16.w),
            
            // Member Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    member.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Level ${member.level}",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            
            // XP and Badges
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.star_rounded,
                      size: 16.w,
                      color: AppTheme.warning,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      "${member.xp} XP",
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppTheme.warning,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  "${member.badges.length} badges",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadgesTab() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          childAspectRatio: 0.8,
        ),
        itemCount: _badges.length,
        itemBuilder: (context, index) {
          final badge = _badges[index];
          return FadeInUp(
            delay: Duration(milliseconds: 100 * index),
            child: _buildBadgeCard(badge),
          );
        },
      ),
    );
  }

  Widget _buildBadgeCard(BadgeData badge) {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60.w,
              height: 60.h,
              decoration: BoxDecoration(
                color: badge.isEarned
                    ? badge.color
                    : badge.color.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: Icon(
                badge.icon,
                color: badge.isEarned ? Colors.white : badge.color,
                size: 30.w,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              badge.name,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8.h),
            Text(
              badge.description,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey,
                height: 1.2,
              ),
              textAlign: TextAlign.center,
            ),
            if (!badge.isEarned) ...[
              SizedBox(height: 12.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(4.r),
                child: LinearProgressIndicator(
                  value: badge.progress,
                  backgroundColor: Colors.grey.withOpacity(0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(badge.color),
                  minHeight: 4.h,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementsTab() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          FadeInUp(
            child: _buildAchievementCard(
              title: "Club of the Month",
              description: "Congratulations! Your club has been selected as Club of the Month for outstanding community engagement.",
              icon: Icons.emoji_events_rounded,
              color: AppTheme.warning,
              isEarned: true,
            ),
          ),
          SizedBox(height: 16.h),
          FadeInUp(
            delay: const Duration(milliseconds: 100),
            child: _buildAchievementCard(
              title: "Event Excellence",
              description: "Organize 5 successful events to unlock this achievement.",
              icon: Icons.event_available_rounded,
              color: AppTheme.primaryPurple,
              isEarned: false,
              progress: 0.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementCard({
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required bool isEarned,
    double? progress,
  }) {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Row(
          children: [
            Container(
              width: 60.w,
              height: 60.h,
              decoration: BoxDecoration(
                color: isEarned ? color : color.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                icon,
                color: isEarned ? Colors.white : color,
                size: 30.w,
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey,
                      height: 1.3,
                    ),
                  ),
                  if (!isEarned && progress != null) ...[
                    SizedBox(height: 12.h),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4.r),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.grey.withOpacity(0.2),
                        valueColor: AlwaysStoppedAnimation<Color>(color),
                        minHeight: 6.h,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LeaderboardData {
  final String name;
  final int xp;
  final int level;
  final String avatar;
  final List<String> badges;
  final int rank;

  LeaderboardData({
    required this.name,
    required this.xp,
    required this.level,
    required this.avatar,
    required this.badges,
    required this.rank,
  });
}

class BadgeData {
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final bool isEarned;
  final double progress;

  BadgeData({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.isEarned,
    required this.progress,
  });
}
