import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTimeframe = 0; // 0: Week, 1: Month, 2: Year

  final List<String> _timeframes = ['Week', 'Month', 'Year'];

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
              _buildHeader(),
              
              // Timeframe Selector
              _buildTimeframeSelector(),
              
              // Tab Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildEngagementTab(),
                    _buildPerformanceTab(),
                    _buildImpactTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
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
            "Analytics Dashboard",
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
              Icons.analytics_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeframeSelector() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          Text(
            "Timeframe: ",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white.withOpacity(0.8),
            ),
          ),
          SizedBox(width: 12.w),
          ...List.generate(_timeframes.length, (index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTimeframe = index;
                });
              },
              child: Container(
                margin: EdgeInsets.only(right: 8.w),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: _selectedTimeframe == index
                      ? Colors.white.withOpacity(0.2)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3),
                  ),
                ),
                child: Text(
                  _timeframes[index],
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: _selectedTimeframe == index
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildEngagementTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          // Engagement Overview
          FadeInDown(
            child: _buildEngagementOverview(),
          ),
          
          SizedBox(height: 20.h),
          
          // Member Activity Chart
          FadeInUp(
            child: _buildActivityChart(),
          ),
          
          SizedBox(height: 20.h),
          
          // Event Participation Heatmap
          FadeInUp(
            delay: const Duration(milliseconds: 200),
            child: _buildParticipationHeatmap(),
          ),
          
          SizedBox(height: 20.h),
          
          // Top Contributors
          FadeInUp(
            delay: const Duration(milliseconds: 400),
            child: _buildTopContributors(),
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          // Performance Metrics
          FadeInDown(
            child: _buildPerformanceMetrics(),
          ),
          
          SizedBox(height: 20.h),
          
          // Goal Progress
          FadeInUp(
            child: _buildGoalProgress(),
          ),
          
          SizedBox(height: 20.h),
          
          // Skill Development Chart
          FadeInUp(
            delay: const Duration(milliseconds: 200),
            child: _buildSkillDevelopmentChart(),
          ),
        ],
      ),
    );
  }

  Widget _buildImpactTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          // Impact Overview
          FadeInDown(
            child: _buildImpactOverview(),
          ),
          
          SizedBox(height: 20.h),
          
          // Community Growth
          FadeInUp(
            child: _buildCommunityGrowthChart(),
          ),
          
          SizedBox(height: 20.h),
          
          // Success Stories
          FadeInUp(
            delay: const Duration(milliseconds: 200),
            child: _buildSuccessStories(),
          ),
        ],
      ),
    );
  }

  Widget _buildEngagementOverview() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Engagement Overview",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    title: "Active Members",
                    value: "45",
                    change: "+12%",
                    isPositive: true,
                    icon: Icons.people_rounded,
                    color: AppTheme.success,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildMetricCard(
                    title: "Event Attendance",
                    value: "78%",
                    change: "+5%",
                    isPositive: true,
                    icon: Icons.event_rounded,
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    title: "Project Completion",
                    value: "92%",
                    change: "+8%",
                    isPositive: true,
                    icon: Icons.check_circle_rounded,
                    color: AppTheme.primaryPurple,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildMetricCard(
                    title: "Member Retention",
                    value: "94%",
                    change: "+3%",
                    isPositive: true,
                    icon: Icons.trending_up_rounded,
                    color: AppTheme.primaryPink,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required String change,
    required bool isPositive,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: color.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: color,
                size: 20.w,
              ),
              const Spacer(),
              Text(
                change,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isPositive ? AppTheme.success : AppTheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityChart() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Member Activity",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            SizedBox(
              height: 200.h,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: [
                        const FlSpot(0, 3),
                        const FlSpot(1, 1),
                        const FlSpot(2, 4),
                        const FlSpot(3, 2),
                        const FlSpot(4, 5),
                        const FlSpot(5, 3),
                        const FlSpot(6, 6),
                      ],
                      isCurved: true,
                      color: AppTheme.primaryPurple,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        color: AppTheme.primaryPurple.withOpacity(0.2),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildParticipationHeatmap() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Event Participation Heatmap",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                crossAxisSpacing: 4.w,
                mainAxisSpacing: 4.h,
              ),
              itemCount: 35,
              itemBuilder: (context, index) {
                final intensity = (index % 4 + 1) / 4.0;
                return Container(
                  decoration: BoxDecoration(
                    color: AppTheme.primaryPurple.withOpacity(intensity),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                );
              },
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Text(
                  "Less",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Container(
                    height: 8.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppTheme.primaryPurple.withOpacity(0.1),
                          AppTheme.primaryPurple,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  "More",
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

  Widget _buildTopContributors() {
    final contributors = [
      {"name": "Alex Johnson", "contributions": 45, "xp": 2450},
      {"name": "Sarah Chen", "contributions": 38, "xp": 2100},
      {"name": "David Kim", "contributions": 32, "xp": 2200},
    ];

    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Top Contributors",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            ...contributors.asMap().entries.map((entry) {
              final index = entry.key;
              final contributor = entry.value;
              return Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: Row(
                  children: [
                    Container(
                      width: 32.w,
                      height: 32.h,
                      decoration: BoxDecoration(
                        color: index == 0
                            ? AppTheme.warning
                            : index == 1
                                ? Colors.grey
                                : AppTheme.primaryPink,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          "#${index + 1}",
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            contributor["name"] as String,
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "${contributor["contributions"]} contributions • ${contributor["xp"]} XP",
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceMetrics() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Performance Metrics",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            _buildPerformanceBar(
              title: "Event Organization",
              percentage: 0.85,
              color: AppTheme.success,
            ),
            _buildPerformanceBar(
              title: "Member Engagement",
              percentage: 0.78,
              color: AppTheme.primaryBlue,
            ),
            _buildPerformanceBar(
              title: "Project Delivery",
              percentage: 0.92,
              color: AppTheme.primaryPurple,
            ),
            _buildPerformanceBar(
              title: "Community Growth",
              percentage: 0.67,
              color: AppTheme.primaryPink,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceBar({
    required String title,
    required double percentage,
    required Color color,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                "${(percentage * 100).toInt()}%",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(4.r),
            child: LinearProgressIndicator(
              value: percentage,
              backgroundColor: Colors.grey.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 8.h,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalProgress() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Goal Progress",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                Expanded(
                  child: _buildGoalCard(
                    title: "Annual Events",
                    current: 8,
                    target: 12,
                    color: AppTheme.primaryPurple,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildGoalCard(
                    title: "New Members",
                    current: 15,
                    target: 20,
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalCard({
    required String title,
    required int current,
    required int target,
    required Color color,
  }) {
    final progress = current / target;
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: color.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            "$current / $target",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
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
      ),
    );
  }

  Widget _buildSkillDevelopmentChart() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Skill Development",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            SizedBox(
              height: 200.h,
              child: RadarChart(
                RadarChartData(
                  dataSets: [
                    RadarDataSet(
                      fillColor: AppTheme.primaryPurple.withOpacity(0.3),
                      borderColor: AppTheme.primaryPurple,
                      dataEntries: const [
                        RadarEntry(value: 8),
                        RadarEntry(value: 6),
                        RadarEntry(value: 9),
                        RadarEntry(value: 7),
                        RadarEntry(value: 5),
                      ],
                      borderWidth: 2,
                    ),
                  ],
                  radarBorderData: BorderSide(color: Colors.grey.withOpacity(0.3)),
                  titlePositionPercentageOffset: 0.2,
                  titleTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ) ?? const TextStyle(fontSize: 12),
                  getTitle: (index, angle) {
                    const titles = ["Leadership", "Technical", "Creative", "Communication", "Analytical"];
                    return RadarChartTitle(text: titles[index]);
                  },
                  tickBorderData: BorderSide(color: Colors.grey.withOpacity(0.3)),
                  gridBorderData: BorderSide(color: Colors.grey.withOpacity(0.3)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImpactOverview() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Community Impact",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                Expanded(
                  child: _buildImpactMetric(
                    title: "Students Reached",
                    value: "1,250",
                    icon: Icons.school_rounded,
                    color: AppTheme.success,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildImpactMetric(
                    title: "Projects Completed",
                    value: "28",
                    icon: Icons.work_rounded,
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Expanded(
                  child: _buildImpactMetric(
                    title: "Alumni Connections",
                    value: "156",
                    icon: Icons.people_alt_rounded,
                    color: AppTheme.primaryPurple,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildImpactMetric(
                    title: "Industry Partners",
                    value: "12",
                    icon: Icons.handshake_rounded,
                    color: AppTheme.primaryPink,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImpactMetric({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: color.withOpacity(0.2),
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 24.w,
          ),
          SizedBox(height: 8.h),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildCommunityGrowthChart() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Community Growth",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            SizedBox(
              height: 200.h,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 100,
                  barTouchData: BarTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const titles = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
                          return Text(
                            titles[value.toInt()],
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: [
                    BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 20, color: AppTheme.primaryPurple)]),
                    BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 35, color: AppTheme.primaryPurple)]),
                    BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 28, color: AppTheme.primaryPurple)]),
                    BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 45, color: AppTheme.primaryPurple)]),
                    BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 52, color: AppTheme.primaryPurple)]),
                    BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 68, color: AppTheme.primaryPurple)]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessStories() {
    final stories = [
      {
        "title": "Hackathon Success",
        "description": "Our team won first place in the regional hackathon, showcasing innovative AI solutions.",
        "impact": "150+ students inspired",
      },
      {
        "title": "Community Outreach",
        "description": "Organized coding workshops for underprivileged students, teaching 50+ kids programming basics.",
        "impact": "50+ lives changed",
      },
      {
        "title": "Industry Partnership",
        "description": "Secured partnership with TechCorp for internship opportunities and mentorship programs.",
        "impact": "25+ internships secured",
      },
    ];

    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Success Stories",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            ...stories.map((story) {
              return Padding(
                padding: EdgeInsets.only(bottom: 16.h),
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryPurple.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: AppTheme.primaryPurple.withOpacity(0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        story["title"] as String,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryPurple,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        story["description"] as String,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          height: 1.4,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        story["impact"] as String,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.success,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
