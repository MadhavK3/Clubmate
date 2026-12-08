import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animate_do/animate_do.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/animated_gradient_background.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';
import 'package:smart_club_hub/widgets/gradient_button.dart';
import 'package:smart_club_hub/models/profile_models.dart';
// import 'package:smart_club_hub/services/profile_backend_service.dart'; // Original import - commented out
import 'package:smart_club_hub/services/ai_task_allocator.dart';
import 'package:smart_club_hub/screens/engagement/student_engagement_screen.dart';


// ====================================================================
// FIX: MOCK ProfileBackendService for Frontend Demo/Testing
// This mock simulates the backend service calls.
// In a real application, you would replace this with a production service.
// ====================================================================

// --- Mock Data ---
final mockMembers = [
  Member(
    id: '1',
    name: 'Alice Johnson',
    department: 'Computer Science',
    year: 'BE',
    role: 'Core',
    skills: ['Flutter', 'UI/UX', 'Leadership', 'Networking'],
    aiSuggestedTasks: ['Develop UI', 'Team Coordination', 'App Testing'],
    status: 'Active',
    createdAt: DateTime.now().subtract(const Duration(days: 100)),
    updatedAt: DateTime.now(),
    email: 'alice@example.com',
    phone: '1234567890',
  ),
  Member(
    id: '2',
    name: 'Bob Smith',
    department: 'Finance',
    year: 'TE',
    role: 'Treasurer',
    skills: ['Finance', 'Marketing', 'Content Writing'],
    aiSuggestedTasks: ['Budget Report', 'Social Media Campaign', 'Newsletter'],
    status: 'Active',
    createdAt: DateTime.now().subtract(const Duration(days: 80)),
    updatedAt: DateTime.now(),
    email: 'bob@example.com',
    phone: '0987654321',
  ),
  Member(
    id: '3',
    name: 'Carol Davis',
    department: 'Design',
    year: 'SE',
    role: 'Designer',
    skills: ['UI/UX', 'Graphic Design', 'Photography'],
    aiSuggestedTasks: ['Poster Design', 'Wireframes', 'Event Photoshoot'],
    status: 'Inactive',
    createdAt: DateTime.now().subtract(const Duration(days: 50)),
    updatedAt: DateTime.now(),
    email: 'carol@example.com',
    phone: '1122334455',
  ),
];

final mockTasks = [
  Task(id: 't1', taskTitle: 'Implement Login Screen', description: 'Develop and integrate the animated login screen', assignedTo: 'Alice Johnson', assignedBy: 'Admin', status: 'In Progress', deadline: DateTime.now(), createdAt: DateTime.now(), updatedAt: DateTime.now(), priority: 'High', requiredSkills: ['Flutter'], category: 'Development'),
  Task(id: 't2', taskTitle: 'Finalize Event Budget', description: 'Prepare the financial report for the upcoming event', assignedTo: 'Bob Smith', assignedBy: 'Admin', status: 'Pending', deadline: DateTime.now(), createdAt: DateTime.now(), updatedAt: DateTime.now(), priority: 'Medium', requiredSkills: ['Finance'], category: 'Finance'),
  Task(id: 't3', taskTitle: 'Design Event Poster', description: 'Create a compelling poster for the hackathon event', assignedTo: 'Carol Davis', assignedBy: 'Admin', status: 'Completed', deadline: DateTime.now(), createdAt: DateTime.now(), updatedAt: DateTime.now(), priority: 'Low', requiredSkills: ['Graphic Design'], category: 'Marketing'),
];

// --- Mock Service Implementation ---
class ProfileBackendService {
  void initialize() {
    // Mock initialization
  }

  Future<Map<String, dynamic>?> getCurrentUser() async {
    // Mock current user data
    return {'email': 'admin@example.com'};
  }
  
  Future<Member?> getCurrentUserProfile() async {
    // Mock current user profile
    return mockMembers.first;
  }
  
  Future<List<Member>> getAllMembers() async {
    return Future.delayed(const Duration(milliseconds: 500), () => mockMembers);
  }

  Future<List<Task>> getAllTasks() async {
    return Future.delayed(const Duration(milliseconds: 500), () => mockTasks);
  }

  Future<List<SkillAnalytics>> getSkillAnalytics() async {
    // Use the actual allocator logic on mock data
    final analytics = AITaskAllocator.getTopSkills(mockMembers);
    return Future.delayed(const Duration(milliseconds: 500), () => analytics);
  }
  
  Future<Map<String, dynamic>> getDashboardStats() async {
    final totalMembers = mockMembers.length;
    final pendingTasks = mockTasks.where((t) => t.status.toLowerCase() == 'pending' || t.status.toLowerCase() == 'in progress').length;
    return Future.delayed(const Duration(milliseconds: 500), () => {
      'totalMembers': totalMembers,
      'pendingTasks': pendingTasks,
      'totalTasks': mockTasks.length,
    });
  }

  Future<void> generateAISuggestionsForAllMembers() async {
    // Mock generation process
    await Future.delayed(const Duration(milliseconds: 1000));
  }

  Future<String> saveMemberProfile(Member member) async {
    // Mock save
    return 'mock_id_${DateTime.now().millisecondsSinceEpoch}';
  }

  Future<void> updateMemberAISuggestions(String memberId, List<String> suggestions) async {
    // Mock update
    await Future.delayed(const Duration(milliseconds: 100));
  }
}
// ====================================================================

class AdminDashboardScreen extends ConsumerStatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  ConsumerState<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  List<Member> _members = [];
  List<Task> _tasks = [];
  List<SkillAnalytics> _skillAnalytics = [];
  Map<String, dynamic> _dashboardStats = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadDashboardData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadDashboardData() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Use the Mocked Service
      final profileService = ProfileBackendService();
      profileService.initialize();
      
      final futures = await Future.wait([
        profileService.getAllMembers(),
        profileService.getAllTasks(),
        profileService.getSkillAnalytics(),
        profileService.getDashboardStats(),
      ]);

      setState(() {
        _members = futures[0] as List<Member>;
        _tasks = futures[1] as List<Task>;
        _skillAnalytics = futures[2] as List<SkillAnalytics>;
        _dashboardStats = futures[3] as Map<String, dynamic>;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showErrorSnackBar('Failed to load dashboard data: $e');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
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
              _buildHeader(),
              _buildTabBar(),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildOverviewTab(),
                    _buildMembersTab(),
                    _buildAnalyticsTab(),
                    _buildTasksTab(),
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
    return FadeInDown(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Icon(
                Icons.arrow_back_rounded,
                color: Colors.white,
                size: 24.w,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Admin Dashboard',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'AI-Powered Club Management',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                '${_members.length} Members',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return FadeInDown(
      delay: const Duration(milliseconds: 100),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(25.r),
        ),
        child: TabBar(
          controller: _tabController,
          indicator: BoxDecoration(
            color: AppTheme.primaryPurple,
            borderRadius: BorderRadius.circular(25.r),
          ),
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white.withOpacity(0.7),
          labelStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          tabs: const [
            Tab(text: 'Overview'),
            Tab(text: 'Members'),
            Tab(text: 'Analytics'),
            Tab(text: 'Tasks'),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewTab() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          _buildStatsCards(),
          SizedBox(height: 20.h),
          _buildRecentActivity(),
          SizedBox(height: 20.h),
          _buildQuickActions(),
        ],
      ),
    );
  }

  Widget _buildStatsCards() {
    return FadeInUp(
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              title: 'Total Members',
              value: '${_dashboardStats['totalMembers'] ?? 0}',
              icon: Icons.people_rounded,
              color: AppTheme.primaryPurple,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: _buildStatCard(
              title: 'Active Tasks',
              value: '${_dashboardStats['pendingTasks'] ?? 0}',
              icon: Icons.task_rounded,
              color: AppTheme.primaryBlue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return GlassCard(
      backgroundColor: Colors.white.withOpacity(0.4),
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
                color: Colors.white.withOpacity(0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivity() {
    return FadeInUp(
      delay: const Duration(milliseconds: 200),
      child: GlassCard(
        backgroundColor: Colors.white.withOpacity(0.4),
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Recent Activity',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16.h),
              ..._tasks.take(5).map((task) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: Row(
                  children: [
                    Container(
                      width: 8.w,
                      height: 8.h,
                      decoration: BoxDecoration(
                        color: _getTaskStatusColor(task.status),
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            task.taskTitle,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            'Assigned to: ${task.assignedTo}',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.white.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: _getTaskStatusColor(task.status).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Text(
                        task.status,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: _getTaskStatusColor(task.status),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              )).toList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return FadeInUp(
      delay: const Duration(milliseconds: 300),
      child: GlassCard(
        backgroundColor: Colors.white.withOpacity(0.4),
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Quick Actions',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: GradientButton(
                      text: 'Generate AI Tasks',
                      onPressed: _generateAITasks,
                      textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _assignTasks,
                      icon: Icon(Icons.assignment_rounded, size: 16.w),
                      label: Text('Assign Tasks'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.primaryPurple,
                        side: BorderSide(color: AppTheme.primaryPurple),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _navigateToEngagement,
                      icon: Icon(Icons.analytics_rounded, size: 16.w),
                      label: Text('Student Engagement'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.primaryBlue,
                        side: BorderSide(color: AppTheme.primaryBlue),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMembersTab() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          _buildMembersGrid(),
        ],
      ),
    );
  }

  Widget _buildMembersGrid() {
    return FadeInUp(
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          childAspectRatio: 0.8,
        ),
        itemCount: _members.length,
        itemBuilder: (context, index) {
          final member = _members[index];
          return _buildMemberCard(member);
        },
      ),
    );
  }

  Widget _buildMemberCard(Member member) {
    return GlassCard(
      backgroundColor: Colors.white.withOpacity(0.4),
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
                    gradient: AppTheme.primaryGradient,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      member.name.isNotEmpty ? member.name[0].toUpperCase() : 'M',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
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
                        member.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        member.role,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Text(
              member.department,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.white.withOpacity(0.7),
              ),
            ),
            SizedBox(height: 8.h),
            Wrap(
              spacing: 4.w,
              runSpacing: 4.h,
              children: member.skills.take(3).map((skill) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryPurple.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    skill,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.primaryPurple,
                      fontSize: 10.sp,
                    ),
                  ),
                );
              }).toList(),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${member.aiSuggestedTasks.length} AI Tasks',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: member.status == 'Active'
                        ? AppTheme.success.withOpacity(0.2)
                        : Colors.grey.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    member.status,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: member.status == 'Active' ? AppTheme.success : Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalyticsTab() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          _buildSkillDistributionChart(),
          SizedBox(height: 20.h),
          _buildTopSkillsList(),
        ],
      ),
    );
  }

  Widget _buildSkillDistributionChart() {
    return FadeInUp(
      child: GlassCard(
        backgroundColor: Colors.white.withOpacity(0.4),
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Skill Distribution',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20.h),
              SizedBox(
                height: 200.h,
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: _skillAnalytics.isNotEmpty
                        ? _skillAnalytics.first.count.toDouble() + 1
                        : 10,
                    barTouchData: BarTouchData(enabled: false),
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
                          reservedSize: 30,
                          getTitlesWidget: (double value, TitleMeta meta) {
                            if (value.toInt() < _skillAnalytics.length) {
                              return Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  _skillAnalytics[value.toInt()].skill,
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Colors.white.withOpacity(0.7),
                                  ),
                                ),
                              );
                            }
                            return const Text('');
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 30,
                          getTitlesWidget: (double value, TitleMeta meta) {
                            return Text(
                              value.toInt().toString(),
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Colors.white.withOpacity(0.7),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    barGroups: _skillAnalytics.asMap().entries.map((entry) {
                      final index = entry.key;
                      final skill = entry.value;
                      final colors = [
                        AppTheme.primaryPurple,
                        AppTheme.primaryBlue,
                        AppTheme.primaryPink,
                        AppTheme.secondaryPurple,
                        AppTheme.secondaryBlue,
                      ];
                      
                      return BarChartGroupData(
                        x: index,
                        barRods: [
                          BarChartRodData(
                            toY: skill.count.toDouble(),
                            color: colors[index % colors.length],
                            width: 20.w,
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopSkillsList() {
    return FadeInUp(
      delay: const Duration(milliseconds: 200),
      child: GlassCard(
        backgroundColor: Colors.white.withOpacity(0.4),
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Top Skills',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16.h),
              ..._skillAnalytics.take(5).map((skill) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: Row(
                  children: [
                    Container(
                      width: 8.w,
                      height: 8.h,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryPurple,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        skill.skill,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(
                      '${skill.count} members',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.white.withOpacity(0.6),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      '${skill.percentage.toStringAsFixed(1)}%',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.primaryPurple,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              )).toList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTasksTab() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          _buildTaskAssignmentView(),
        ],
      ),
    );
  }

  Widget _buildTaskAssignmentView() {
    return FadeInUp(
      child: GlassCard(
        backgroundColor: Colors.white.withOpacity(0.4),
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'AI Task Assignments',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16.h),
              ..._members.map((member) => Padding(
                padding: EdgeInsets.only(bottom: 16.h),
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 32.w,
                            height: 32.h,
                            decoration: BoxDecoration(
                              gradient: AppTheme.primaryGradient,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                member.name.isNotEmpty ? member.name[0].toUpperCase() : 'M',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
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
                                  member.name,
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '${member.skills.length} skills',
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Colors.white.withOpacity(0.6),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryPurple.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Text(
                              '${member.aiSuggestedTasks.length} tasks',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppTheme.primaryPurple,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (member.aiSuggestedTasks.isNotEmpty) ...[
                        SizedBox(height: 12.h),
                        Wrap(
                          spacing: 8.w,
                          runSpacing: 8.h,
                          children: member.aiSuggestedTasks.take(3).map((task) {
                            return Container(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryBlue.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Text(
                                task,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppTheme.primaryBlue,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ],
                  ),
                ),
              )).toList(),
            ],
          ),
        ),
      ),
    );
  }

  Color _getTaskStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return AppTheme.success;
      case 'pending':
        return AppTheme.warning;
      case 'in progress':
        return AppTheme.info;
      default:
        return Colors.grey;
    }
  }

  Future<void> _generateAITasks() async {
    try {
      final profileService = ProfileBackendService();
      profileService.initialize();
      setState(() {
        _isLoading = true;
      });
      await profileService.generateAISuggestionsForAllMembers();
      await _loadDashboardData();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('AI tasks generated successfully!'),
          backgroundColor: AppTheme.success,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      _showErrorSnackBar('Failed to generate AI tasks: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _assignTasks() async {
    // Navigate to task assignment screen
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Task assignment feature coming soon!'),
        backgroundColor: AppTheme.info,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _navigateToEngagement() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const StudentEngagementScreen(),
      ),
    );
  }
}