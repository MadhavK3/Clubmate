import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/animated_gradient_background.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';

class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  final List<AchievementData> _allAchievements = [
    AchievementData(
      id: "1",
      name: "Club Champion",
      description: "Earn 1000 XP points through active participation",
      icon: Icons.emoji_events_rounded,
      color: AppTheme.secondaryPurple,
      points: 100,
      isEarned: true,
      earnedDate: DateTime.now().subtract(const Duration(days: 5)),
      category: "Milestone",
    ),
    AchievementData(
      id: "2",
      name: "Social Butterfly",
      description: "Connect with 20 different club members",
      icon: Icons.people_rounded,
      color: AppTheme.primaryBlue,
      points: 50,
      isEarned: true,
      earnedDate: DateTime.now().subtract(const Duration(days: 10)),
      category: "Social",
    ),
    AchievementData(
      id: "3",
      name: "Event Master",
      description: "Organize 3 successful club events",
      icon: Icons.event_available_rounded,
      color: AppTheme.primaryPurple,
      points: 75,
      isEarned: false,
      earnedDate: null,
      category: "Leadership",
      progress: 0.67,
    ),
    AchievementData(
      id: "4",
      name: "Code Wizard",
      description: "Complete 10 coding challenges or projects",
      icon: Icons.code_rounded,
      color: AppTheme.primaryPink,
      points: 60,
      isEarned: false,
      earnedDate: null,
      category: "Skills",
      progress: 0.4,
    ),
    AchievementData(
      id: "5",
      name: "Mentor",
      description: "Help 5 new members get started",
      icon: Icons.school_rounded,
      color: AppTheme.success,
      points: 80,
      isEarned: false,
      earnedDate: null,
      category: "Community",
      progress: 0.6,
    ),
    AchievementData(
      id: "6",
      name: "Early Bird",
      description: "Attend 5 morning events",
      icon: Icons.wb_sunny_rounded,
      color: AppTheme.warning,
      points: 25,
      isEarned: true,
      earnedDate: DateTime.now().subtract(const Duration(days: 15)),
      category: "Participation",
    ),
    AchievementData(
      id: "7",
      name: "Innovation Leader",
      description: "Propose and implement 2 innovative club initiatives",
      icon: Icons.lightbulb_rounded,
      color: AppTheme.primaryBlue,
      points: 90,
      isEarned: false,
      earnedDate: null,
      category: "Innovation",
      progress: 0.5,
    ),
    AchievementData(
      id: "8",
      name: "Team Player",
      description: "Collaborate on 5 different team projects",
      icon: Icons.group_work_rounded,
      color: AppTheme.primaryPurple,
      points: 40,
      isEarned: true,
      earnedDate: DateTime.now().subtract(const Duration(days: 20)),
      category: "Collaboration",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedGradientBackground(
        colors: [
          AppTheme.primaryPurple,
          AppTheme.primaryBlue,
          AppTheme.primaryPink,
        ],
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
                      "Achievements",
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
              
              // Stats Cards
              FadeInDown(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: _buildStatsCards(),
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
                    Tab(text: "All Achievements"),
                    Tab(text: "Earned"),
                  ],
                ),
              ),
              
              // Tab Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildAllAchievementsTab(),
                    _buildEarnedAchievementsTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsCards() {
    final earnedCount = _allAchievements.where((a) => a.isEarned).length;
    final totalPoints = _allAchievements.where((a) => a.isEarned).fold(0, (sum, a) => sum + a.points);
    
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            title: "Achievements",
            value: "$earnedCount/${_allAchievements.length}",
            icon: Icons.emoji_events_rounded,
            color: AppTheme.warning,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _buildStatCard(
            title: "Total Points",
            value: "$totalPoints",
            icon: Icons.star_rounded,
            color: AppTheme.primaryBlue,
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
          children: [
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: color,
                size: 20.w,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.white.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAllAchievementsTab() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: ListView.builder(
        itemCount: _allAchievements.length,
        itemBuilder: (context, index) {
          final achievement = _allAchievements[index];
          return FadeInUp(
            delay: Duration(milliseconds: 100 * index),
            child: Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: _buildAchievementCard(achievement),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEarnedAchievementsTab() {
    final earnedAchievements = _allAchievements.where((a) => a.isEarned).toList();
    
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: ListView.builder(
        itemCount: earnedAchievements.length,
        itemBuilder: (context, index) {
          final achievement = earnedAchievements[index];
          return FadeInUp(
            delay: Duration(milliseconds: 100 * index),
            child: Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: _buildAchievementCard(achievement),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAchievementCard(AchievementData achievement) {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Row(
          children: [
            // Achievement Icon
            Container(
              width: 60.w,
              height: 60.h,
              decoration: BoxDecoration(
                color: achievement.isEarned
                    ? achievement.color
                    : achievement.color.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                achievement.icon,
                color: achievement.isEarned ? Colors.white : achievement.color,
                size: 30.w,
              ),
            ),
            
            SizedBox(width: 16.w),
            
            // Achievement Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          achievement.name,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: AppTheme.warning.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Text(
                          "+${achievement.points}",
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.warning,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 4.h),
                  
                  Text(
                    achievement.description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withOpacity(0.8),
                      height: 1.3,
                    ),
                  ),
                  
                  SizedBox(height: 8.h),
                  
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: achievement.color.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          achievement.category,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: achievement.color,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      
                      if (achievement.isEarned) ...[
                        SizedBox(width: 8.w),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            color: AppTheme.success.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            "Earned ${_formatDate(achievement.earnedDate!)}",
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.success,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  
                  if (!achievement.isEarned && achievement.progress != null) ...[
                    SizedBox(height: 12.h),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Progress",
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Colors.white.withOpacity(0.7),
                              ),
                            ),
                            Text(
                              "${(achievement.progress! * 100).toInt()}%",
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Colors.white.withOpacity(0.7),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4.r),
                          child: LinearProgressIndicator(
                            value: achievement.progress,
                            backgroundColor: Colors.white.withOpacity(0.2),
                            valueColor: AlwaysStoppedAnimation<Color>(achievement.color),
                            minHeight: 6.h,
                          ),
                        ),
                      ],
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

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays == 0) {
      return "Today";
    } else if (difference.inDays == 1) {
      return "Yesterday";
    } else if (difference.inDays < 7) {
      return "${difference.inDays} days ago";
    } else if (difference.inDays < 30) {
      return "${(difference.inDays / 7).floor()} weeks ago";
    } else {
      return "${(difference.inDays / 30).floor()} months ago";
    }
  }
}

class AchievementData {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final int points;
  final bool isEarned;
  final DateTime? earnedDate;
  final String category;
  final double? progress;

  AchievementData({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.points,
    required this.isEarned,
    this.earnedDate,
    required this.category,
    this.progress,
  });
}
