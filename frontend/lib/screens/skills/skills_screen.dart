import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';

class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  final List<SkillData> _skills = [
    SkillData(
      name: "Flutter Development",
      category: "Mobile Development",
      level: 0.75,
      hoursSpent: 120,
      projects: 8,
      icon: Icons.phone_android_rounded,
      color: AppTheme.primaryBlue,
      description: "Cross-platform mobile app development using Flutter framework",
    ),
    SkillData(
      name: "Machine Learning",
      category: "AI/Data Science",
      level: 0.60,
      hoursSpent: 80,
      projects: 5,
      icon: Icons.psychology_rounded,
      color: AppTheme.primaryPurple,
      description: "Building and training machine learning models",
    ),
    SkillData(
      name: "UI/UX Design",
      category: "Design",
      level: 0.85,
      hoursSpent: 150,
      projects: 12,
      icon: Icons.design_services_rounded,
      color: AppTheme.primaryPink,
      description: "Creating intuitive and beautiful user interfaces",
    ),
    SkillData(
      name: "Backend Development",
      category: "Web Development",
      level: 0.70,
      hoursSpent: 100,
      projects: 6,
      icon: Icons.storage_rounded,
      color: AppTheme.success,
      description: "Server-side development and database management",
    ),
  ];

  final List<CertificateData> _certificates = [
    CertificateData(
      title: "Google Cloud Professional Developer",
      issuer: "Google Cloud",
      date: DateTime(2024, 6, 15),
      credentialId: "GCP-PD-2024-001",
      imageUrl: "https://via.placeholder.com/300x200",
      isVerified: true,
    ),
    CertificateData(
      title: "AWS Solutions Architect",
      issuer: "Amazon Web Services",
      date: DateTime(2024, 4, 20),
      credentialId: "AWS-SA-2024-002",
      imageUrl: "https://via.placeholder.com/300x200",
      isVerified: true,
    ),
    CertificateData(
      title: "Flutter Development Bootcamp",
      issuer: "Udemy",
      date: DateTime(2024, 2, 10),
      credentialId: "FLUTTER-UD-2024-003",
      imageUrl: "https://via.placeholder.com/300x200",
      isVerified: true,
    ),
  ];

  final List<IntegrationData> _integrations = [
    IntegrationData(
      name: "GitHub",
      description: "Track your coding projects and contributions",
      icon: Icons.code_rounded,
      color: AppTheme.primaryPurple,
      isConnected: true,
      stats: "45 repos, 1,250 commits",
    ),
    IntegrationData(
      name: "Google Colab",
      description: "Share your machine learning notebooks",
      icon: Icons.science_rounded,
      color: AppTheme.primaryBlue,
      isConnected: false,
      stats: "Connect to sync your ML projects",
    ),
    IntegrationData(
      name: "Figma",
      description: "Showcase your design portfolio",
      icon: Icons.palette_rounded,
      color: AppTheme.primaryPink,
      isConnected: true,
      stats: "12 designs, 8 prototypes",
    ),
    IntegrationData(
      name: "LinkedIn Learning",
      description: "Track your course progress and certificates",
      icon: Icons.school_rounded,
      color: AppTheme.success,
      isConnected: false,
      stats: "Connect to sync your learning",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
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
              
              // Tabs
              _buildTabs(),
              
              // Tab Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildSkillsTab(),
                    _buildCertificatesTab(),
                    _buildIntegrationsTab(),
                    _buildRecommendationsTab(),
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
            "Skills Hub",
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
              Icons.school_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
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
        isScrollable: true,
        tabs: const [
          Tab(text: "Skills"),
          Tab(text: "Certificates"),
          Tab(text: "Integrations"),
          Tab(text: "Recommendations"),
        ],
      ),
    );
  }

  Widget _buildSkillsTab() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Skills Overview
          FadeInDown(
            child: _buildSkillsOverview(),
          ),
          
          SizedBox(height: 20.h),
          
          // Skills List
          Expanded(
            child: ListView.builder(
              itemCount: _skills.length,
              itemBuilder: (context, index) {
                return FadeInUp(
                  delay: Duration(milliseconds: 100 * index),
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: _buildSkillCard(_skills[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsOverview() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Skills Overview",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                Expanded(
                  child: _buildOverviewMetric(
                    title: "Total Skills",
                    value: "${_skills.length}",
                    icon: Icons.star_rounded,
                    color: AppTheme.primaryPurple,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildOverviewMetric(
                    title: "Hours Learned",
                    value: "${_skills.fold(0, (sum, skill) => sum + skill.hoursSpent)}",
                    icon: Icons.timer_rounded,
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Expanded(
                  child: _buildOverviewMetric(
                    title: "Projects",
                    value: "${_skills.fold(0, (sum, skill) => sum + skill.projects)}",
                    icon: Icons.work_rounded,
                    color: AppTheme.primaryPink,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildOverviewMetric(
                    title: "Avg Level",
                    value: "${(_skills.fold(0.0, (sum, skill) => sum + skill.level) / _skills.length * 100).toInt()}%",
                    icon: Icons.trending_up_rounded,
                    color: AppTheme.success,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewMetric({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 20.w,
          ),
          SizedBox(height: 8.h),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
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

  Widget _buildSkillCard(SkillData skill) {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  width: 50.w,
                  height: 50.h,
                  decoration: BoxDecoration(
                    color: skill.color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    skill.icon,
                    color: skill.color,
                    size: 24.w,
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        skill.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        skill.category,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: skill.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    "${(skill.level * 100).toInt()}%",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: skill.color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16.h),
            
            // Description
            Text(
              skill.description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey,
                height: 1.4,
              ),
            ),
            
            SizedBox(height: 16.h),
            
            // Progress Bar
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Skill Level",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "${(skill.level * 100).toInt()}%",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: skill.color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4.r),
                  child: LinearProgressIndicator(
                    value: skill.level,
                    backgroundColor: Colors.grey.withOpacity(0.2),
                    valueColor: AlwaysStoppedAnimation<Color>(skill.color),
                    minHeight: 8.h,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16.h),
            
            // Stats
            Row(
              children: [
                Expanded(
                  child: _buildSkillStat(
                    icon: Icons.timer_rounded,
                    value: "${skill.hoursSpent}h",
                    label: "Hours",
                  ),
                ),
                Expanded(
                  child: _buildSkillStat(
                    icon: Icons.work_rounded,
                    value: "${skill.projects}",
                    label: "Projects",
                  ),
                ),
                Expanded(
                  child: _buildSkillStat(
                    icon: Icons.star_rounded,
                    value: "${_getSkillLevel(skill.level)}",
                    label: "Level",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillStat({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          size: 16.w,
          color: Colors.grey,
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildCertificatesTab() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Certificates Overview
          FadeInDown(
            child: _buildCertificatesOverview(),
          ),
          
          SizedBox(height: 20.h),
          
          // Certificates Grid
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                childAspectRatio: 1.2,
                crossAxisSpacing: 16.w,
                mainAxisSpacing: 16.h,
              ),
              itemCount: _certificates.length,
              itemBuilder: (context, index) {
                return FadeInUp(
                  delay: Duration(milliseconds: 100 * index),
                  child: _buildCertificateCard(_certificates[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCertificatesOverview() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Row(
          children: [
            Expanded(
              child: _buildOverviewMetric(
                title: "Total Certificates",
                value: "${_certificates.length}",
                icon: Icons.verified_rounded,
                color: AppTheme.success,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: _buildOverviewMetric(
                title: "Verified",
                value: "${_certificates.where((c) => c.isVerified).length}",
                icon: Icons.check_circle_rounded,
                color: AppTheme.primaryBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCertificateCard(CertificateData certificate) {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Certificate Image
            Container(
              width: double.infinity,
              height: 100.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.primaryPurple.withOpacity(0.8),
                    AppTheme.primaryBlue.withOpacity(0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Center(
                child: Icon(
                  Icons.verified_rounded,
                  size: 40.w,
                  color: Colors.white,
                ),
              ),
            ),
            
            SizedBox(height: 12.h),
            
            // Certificate Info
            Text(
              certificate.title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            
            SizedBox(height: 4.h),
            
            Text(
              certificate.issuer,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey,
              ),
            ),
            
            SizedBox(height: 8.h),
            
            Row(
              children: [
                Icon(
                  Icons.calendar_today_rounded,
                  size: 12.w,
                  color: Colors.grey,
                ),
                SizedBox(width: 4.w),
                Text(
                  _formatDate(certificate.date),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
                ),
                const Spacer(),
                if (certificate.isVerified)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: AppTheme.success.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      "Verified",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.success,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
            
            const Spacer(),
            
            // View Certificate Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AppTheme.primaryPurple),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: Text(
                  "View Certificate",
                  style: TextStyle(color: AppTheme.primaryPurple),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIntegrationsTab() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Integrations Overview
          FadeInDown(
            child: _buildIntegrationsOverview(),
          ),
          
          SizedBox(height: 20.h),
          
          // Integrations List
          Expanded(
            child: ListView.builder(
              itemCount: _integrations.length,
              itemBuilder: (context, index) {
                return FadeInUp(
                  delay: Duration(milliseconds: 100 * index),
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: _buildIntegrationCard(_integrations[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIntegrationsOverview() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Row(
          children: [
            Expanded(
              child: _buildOverviewMetric(
                title: "Connected",
                value: "${_integrations.where((i) => i.isConnected).length}",
                icon: Icons.link_rounded,
                color: AppTheme.success,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: _buildOverviewMetric(
                title: "Available",
                value: "${_integrations.length}",
                icon: Icons.apps_rounded,
                color: AppTheme.primaryBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIntegrationCard(IntegrationData integration) {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Row(
          children: [
            Container(
              width: 50.w,
              height: 50.h,
              decoration: BoxDecoration(
                color: integration.color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                integration.icon,
                color: integration.color,
                size: 24.w,
              ),
            ),
            
            SizedBox(width: 16.w),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    integration.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    integration.description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    integration.stats,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: integration.isConnected 
                          ? AppTheme.success 
                          : Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: integration.isConnected
                    ? AppTheme.success.withOpacity(0.2)
                    : AppTheme.primaryPurple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                integration.isConnected ? "Connected" : "Connect",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: integration.isConnected
                      ? AppTheme.success
                      : AppTheme.primaryPurple,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendationsTab() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Recommendations Header
          FadeInDown(
            child: Text(
              "Recommended Learning Paths",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          
          SizedBox(height: 20.h),
          
          // Recommendations List
          Expanded(
            child: ListView(
              children: [
                FadeInUp(
                  child: _buildRecommendationCard(
                    title: "Full-Stack Developer Path",
                    description: "Master both frontend and backend development",
                    duration: "6 months",
                    skills: ["React", "Node.js", "MongoDB", "AWS"],
                    progress: 0.3,
                  ),
                ),
                SizedBox(height: 16.h),
                FadeInUp(
                  delay: const Duration(milliseconds: 100),
                  child: _buildRecommendationCard(
                    title: "AI/ML Specialist",
                    description: "Dive deep into artificial intelligence and machine learning",
                    duration: "8 months",
                    skills: ["Python", "TensorFlow", "PyTorch", "Data Science"],
                    progress: 0.1,
                  ),
                ),
                SizedBox(height: 16.h),
                FadeInUp(
                  delay: const Duration(milliseconds: 200),
                  child: _buildRecommendationCard(
                    title: "DevOps Engineer",
                    description: "Learn infrastructure and deployment automation",
                    duration: "4 months",
                    skills: ["Docker", "Kubernetes", "CI/CD", "Cloud Platforms"],
                    progress: 0.0,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendationCard({
    required String title,
    required String description,
    required String duration,
    required List<String> skills,
    required double progress,
  }) {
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
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: const Icon(
                    Icons.lightbulb_rounded,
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
                        title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        duration,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey,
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
                    "${(progress * 100).toInt()}%",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.primaryPurple,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 12.h),
            
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey,
                height: 1.4,
              ),
            ),
            
            SizedBox(height: 16.h),
            
            // Skills Tags
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: skills.map((skill) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    skill,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.primaryBlue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
            
            if (progress > 0) ...[
              SizedBox(height: 16.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(4.r),
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.grey.withOpacity(0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryPurple),
                  minHeight: 6.h,
                ),
              ),
            ],
            
            SizedBox(height: 16.h),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: Text(
                  progress > 0 ? "Continue Learning" : "Start Learning Path",
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getSkillLevel(double level) {
    if (level >= 0.8) return "Expert";
    if (level >= 0.6) return "Advanced";
    if (level >= 0.4) return "Intermediate";
    return "Beginner";
  }

  String _formatDate(DateTime date) {
    final months = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return "${months[date.month - 1]} ${date.year}";
  }
}

class SkillData {
  final String name;
  final String category;
  final double level;
  final int hoursSpent;
  final int projects;
  final IconData icon;
  final Color color;
  final String description;

  SkillData({
    required this.name,
    required this.category,
    required this.level,
    required this.hoursSpent,
    required this.projects,
    required this.icon,
    required this.color,
    required this.description,
  });
}

class CertificateData {
  final String title;
  final String issuer;
  final DateTime date;
  final String credentialId;
  final String imageUrl;
  final bool isVerified;

  CertificateData({
    required this.title,
    required this.issuer,
    required this.date,
    required this.credentialId,
    required this.imageUrl,
    required this.isVerified,
  });
}

class IntegrationData {
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final bool isConnected;
  final String stats;

  IntegrationData({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.isConnected,
    required this.stats,
  });
}
