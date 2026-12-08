import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/animated_gradient_background.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';

class StudentEngagementScreen extends StatefulWidget {
  const StudentEngagementScreen({super.key});

  @override
  State<StudentEngagementScreen> createState() => _StudentEngagementScreenState();
}

class _StudentEngagementScreenState extends State<StudentEngagementScreen>
    with TickerProviderStateMixin {
  final TextEditingController _eventNameController = TextEditingController();
  final TextEditingController _attendeeCountController = TextEditingController();
  bool _isLoading = false;
  late TabController _tabController;

  List<EngagementData> _engagementData = [
    EngagementData(
      eventName: "AI Workshop",
      attendeeCount: 45,
      date: DateTime.now().subtract(const Duration(days: 5)),
    ),
    EngagementData(
      eventName: "Hackathon",
      attendeeCount: 78,
      date: DateTime.now().subtract(const Duration(days: 10)),
    ),
    EngagementData(
      eventName: "Networking Event",
      attendeeCount: 32,
      date: DateTime.now().subtract(const Duration(days: 15)),
    ),
    EngagementData(
      eventName: "Coding Bootcamp",
      attendeeCount: 56,
      date: DateTime.now().subtract(const Duration(days: 20)),
    ),
    EngagementData(
      eventName: "Tech Talk",
      attendeeCount: 28,
      date: DateTime.now().subtract(const Duration(days: 25)),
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
    _eventNameController.dispose();
    _attendeeCountController.dispose();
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
                      "Student Engagement",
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
              ),
              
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
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.white.withOpacity(0.6),
                  tabs: const [
                    Tab(text: 'Add Data'),
                    Tab(text: 'Visualization'),
                  ],
                ),
              ),
              
              SizedBox(height: 20.h),
              
              // Tab Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // Add Data Tab
                    SingleChildScrollView(
                      padding: EdgeInsets.all(20.w),
                      child: _buildInputForm(),
                    ),
                    // Visualization Tab
                    SingleChildScrollView(
                      padding: EdgeInsets.all(20.w),
                      child: Column(
                        children: [
                          _buildChartSection(),
                          SizedBox(height: 20.h),
                          _buildEngagementStats(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputForm() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Add Event Engagement",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            SizedBox(height: 20.h),
            
            // Event Name Input
            TextField(
              controller: _eventNameController,
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: "Event Name",
                labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                hintText: "Enter event name",
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                prefixIcon: Icon(
                  Icons.event_rounded,
                  color: Colors.white.withOpacity(0.7),
                ),
                filled: true,
                fillColor: Colors.white.withOpacity(0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                    color: Colors.white.withOpacity(0.3),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                    color: Colors.white.withOpacity(0.3),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: const BorderSide(
                    color: AppTheme.primaryBlue,
                    width: 2,
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 16.h),
            
            // Attendee Count Input
            TextField(
              controller: _attendeeCountController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: "Number of Attendees",
                labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                hintText: "Enter attendee count",
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                prefixIcon: Icon(
                  Icons.people_rounded,
                  color: Colors.white.withOpacity(0.7),
                ),
                filled: true,
                fillColor: Colors.white.withOpacity(0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                    color: Colors.white.withOpacity(0.3),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                    color: Colors.white.withOpacity(0.3),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: const BorderSide(
                    color: AppTheme.primaryBlue,
                    width: 2,
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 20.h),
            
            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _submitEngagement,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryBlue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  elevation: 8,
                ),
                child: _isLoading
                    ? SizedBox(
                        width: 20.w,
                        height: 20.h,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        "Submit Engagement Data",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEngagementStats() {
    final totalAttendees = _engagementData.fold<int>(0, (sum, data) => sum + data.attendeeCount);
    final averageAttendees = totalAttendees / _engagementData.length;
    final maxAttendees = _engagementData.map((e) => e.attendeeCount).reduce((a, b) => a > b ? a : b);
    final minAttendees = _engagementData.map((e) => e.attendeeCount).reduce((a, b) => a < b ? a : b);

    return GlassCard(
      backgroundColor: Colors.white.withOpacity(0.1),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Engagement Statistics",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    "Total Attendees",
                    totalAttendees.toString(),
                    Icons.people_rounded,
                    Colors.blue,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildStatCard(
                    "Average",
                    averageAttendees.toStringAsFixed(1),
                    Icons.trending_up_rounded,
                    Colors.green,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    "Highest",
                    maxAttendees.toString(),
                    Icons.emoji_events_rounded,
                    Colors.orange,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildStatCard(
                    "Lowest",
                    minAttendees.toString(),
                    Icons.trending_down_rounded,
                    Colors.red,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24.w),
          SizedBox(height: 8.h),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.white.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildChartSection() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Engagement Analytics",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            SizedBox(height: 20.h),
            
            // Chart
            SizedBox(
              height: 300.h,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: _getMaxAttendance() * 1.2,
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchTooltipData: BarTouchTooltipData(
                      tooltipBgColor: Colors.black.withOpacity(0.8),
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          '${_engagementData[group.x].eventName}\n${rod.toY.toInt()} attendees',
                          const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          if (value.toInt() < _engagementData.length) {
                            return Padding(
                              padding: EdgeInsets.only(top: 8.h),
                              child: Text(
                                _engagementData[value.toInt()].eventName,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.7),
                                  fontSize: 10.sp,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            );
                          }
                          return const Text('');
                        },
                        reservedSize: 40,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        interval: 10,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 12.sp,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: _engagementData.asMap().entries.map((entry) {
                    int index = entry.key;
                    EngagementData data = entry.value;
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: data.attendeeCount.toDouble(),
                          color: _getBarColor(index),
                          width: 20.w,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
            
            SizedBox(height: 20.h),
            
            // Summary Stats
            _buildSummaryStats(),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryStats() {
    final totalAttendees = _engagementData.fold(0, (sum, data) => sum + data.attendeeCount);
    final averageAttendance = totalAttendees / _engagementData.length;
    
    return Row(
      children: [
        Expanded(
          child: _buildStatItem(
            "Total Events",
            "${_engagementData.length}",
            Icons.event_rounded,
            AppTheme.primaryBlue,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _buildStatItem(
            "Total Attendees",
            "$totalAttendees",
            Icons.people_rounded,
            AppTheme.primaryPurple,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _buildStatItem(
            "Average",
            "${averageAttendance.toInt()}",
            Icons.trending_up_rounded,
            AppTheme.success,
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 20.w,
          ),
          SizedBox(height: 4.h),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.white.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  void _submitEngagement() async {
    if (_eventNameController.text.trim().isEmpty || 
        _attendeeCountController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please fill in all fields'),
          backgroundColor: AppTheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      final newEngagement = EngagementData(
        eventName: _eventNameController.text.trim(),
        attendeeCount: int.parse(_attendeeCountController.text.trim()),
        date: DateTime.now(),
      );
      
      setState(() {
        _engagementData.insert(0, newEngagement);
        if (_engagementData.length > 10) {
          _engagementData = _engagementData.take(10).toList();
        }
        _isLoading = false;
      });
      
      _eventNameController.clear();
      _attendeeCountController.clear();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Engagement data added successfully!'),
          backgroundColor: AppTheme.success,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: AppTheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  int _getMaxAttendance() {
    if (_engagementData.isEmpty) return 100;
    return _engagementData.map((data) => data.attendeeCount).reduce((a, b) => a > b ? a : b);
  }

  Color _getBarColor(int index) {
    final colors = [
      AppTheme.primaryBlue,
      AppTheme.primaryPurple,
      AppTheme.primaryPink,
      AppTheme.success,
      AppTheme.warning,
    ];
    return colors[index % colors.length];
  }
}

class EngagementData {
  final String eventName;
  final int attendeeCount;
  final DateTime date;

  EngagementData({
    required this.eventName,
    required this.attendeeCount,
    required this.date,
  });
}
