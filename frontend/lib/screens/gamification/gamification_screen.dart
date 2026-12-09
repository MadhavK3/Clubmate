import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/animated_gradient_background.dart';
import 'package:smart_club_hub/widgets/animated_counter.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';
import 'package:smart_club_hub/screens/gamification/achievements_screen.dart';

class GamificationScreen extends StatefulWidget {
  const GamificationScreen({super.key});

  @override
  State<GamificationScreen> createState() => _GamificationScreenState();
}

class _GamificationScreenState extends State<GamificationScreen>
    with TickerProviderStateMixin {
  late AnimationController _pointsController;
  late AnimationController _badgeController;
  
  int _totalPoints = 1850;
  int _currentLevel = 6;
  int _pointsToNextLevel = 150;
  int _levelThreshold = 300;

  final List<BadgeData> _recentBadges = [
    BadgeData(
      name: "Club Champion",
      description: "Earn 1000 XP points",
      icon: Icons.emoji_events_rounded,
      color: AppTheme.secondaryPurple,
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
  ];

  @override
  void initState() {
    super.initState();
    _pointsController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _badgeController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _pointsController.forward();
    _badgeController.forward();
  }

  @override
  void dispose() {
    _pointsController.dispose();
    _badgeController.dispose();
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
                      "Gamification Hub",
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
                        Icons.star_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Points Display Card
              FadeInDown(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: _buildPointsCard(),
                ),
              ),
              
              SizedBox(height: 20.h),
              
              // Recent Badges Section
              FadeInUp(
                delay: const Duration(milliseconds: 300),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: _buildRecentBadgesSection(),
                ),
              ),
              
              SizedBox(height: 20.h),
              
              // Achievements Button
              FadeInUp(
                delay: const Duration(milliseconds: 600),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: _buildAchievementsButton(),
                ),
              ),
              
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPointsCard() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            // Points Display
            AnimatedBuilder(
              animation: _pointsController,
              builder: (context, child) {
                return AnimatedCounter(
                  value: _totalPoints.toDouble(),
                  duration: const Duration(milliseconds: 2000),
                  textStyle: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 48.sp,
                  ),
                  suffix: " XP",
                );
              },
            ),
            
            SizedBox(height: 8.h),
            
            Text(
              "Total Points",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.white.withOpacity(0.8),
                fontWeight: FontWeight.w500,
              ),
            ),
            
            SizedBox(height: 24.h),
            
            // Level Progress
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: AppTheme.warning.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    "Level $_currentLevel",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.warning,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  "$_pointsToNextLevel / $_levelThreshold XP",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 12.h),
            
            // Progress Bar
            ClipRRect(
              borderRadius: BorderRadius.circular(4.r),
              child: LinearProgressIndicator(
                value: _pointsToNextLevel / _levelThreshold,
                backgroundColor: Colors.white.withOpacity(0.2),
                valueColor: AlwaysStoppedAnimation<Color>(AppTheme.warning),
                minHeight: 8.h,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentBadgesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Recent Badges",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        
        SizedBox(height: 16.h),
        
        SizedBox(
          height: 140.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _recentBadges.length,
            itemBuilder: (context, index) {
              final badge = _recentBadges[index];
              return FadeInUp(
                delay: Duration(milliseconds: 100 * index),
                child: Padding(
                  padding: EdgeInsets.only(right: 12.w),
                  child: _buildBadgeCard(badge),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBadgeCard(BadgeData badge) {
    return GlassCard(
      child: Container(
        width: 105.w,
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 50.w,
              height: 50.h,
              decoration: BoxDecoration(
                color: badge.isEarned
                    ? badge.color
                    : badge.color.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: Icon(
                badge.icon,
                color: badge.isEarned ? Colors.white : badge.color,
                size: 24.w,
              ),
            ),
            
            SizedBox(height: 8.h),
            
            Flexible(
              child: Text(
                badge.name,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            
            if (!badge.isEarned) ...[
              SizedBox(height: 4.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(2.r),
                child: LinearProgressIndicator(
                  value: badge.progress,
                  backgroundColor: Colors.white.withOpacity(0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(badge.color),
                  minHeight: 3.h,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementsButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AchievementsScreen(),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white.withOpacity(0.2),
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          elevation: 8,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.emoji_events_rounded),
            SizedBox(width: 8.w),
            Text(
              "View All Achievements",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 8.w),
            const Icon(Icons.arrow_forward_rounded),
          ],
        ),
      ),
    );
  }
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
