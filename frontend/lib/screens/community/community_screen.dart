import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  final List<AlumniData> _alumni = [
    AlumniData(
      name: "Dr. Sarah Mitchell",
      role: "Senior Software Engineer",
      company: "Google",
      graduationYear: "2018",
      avatar: "SM",
      expertise: ["AI/ML", "Cloud Computing"],
      isAvailable: true,
      linkedInUrl: "linkedin.com/in/sarah-mitchell",
    ),
    AlumniData(
      name: "Alex Chen",
      role: "Product Manager",
      company: "Microsoft",
      graduationYear: "2019",
      avatar: "AC",
      expertise: ["Product Strategy", "UX Design"],
      isAvailable: true,
      linkedInUrl: "linkedin.com/in/alex-chen",
    ),
    AlumniData(
      name: "Maria Rodriguez",
      role: "Data Scientist",
      company: "Netflix",
      graduationYear: "2020",
      avatar: "MR",
      expertise: ["Data Science", "Machine Learning"],
      isAvailable: false,
      linkedInUrl: "linkedin.com/in/maria-rodriguez",
    ),
    AlumniData(
      name: "David Park",
      role: "Startup Founder",
      company: "TechFlow",
      graduationYear: "2017",
      avatar: "DP",
      expertise: ["Entrepreneurship", "Venture Capital"],
      isAvailable: true,
      linkedInUrl: "linkedin.com/in/david-park",
    ),
  ];

  final List<MentorshipData> _mentorshipOpportunities = [
    MentorshipData(
      title: "Career Guidance Session",
      mentor: "Dr. Sarah Mitchell",
      description: "Get insights on career paths in tech industry",
      duration: "1 hour",
      availableSlots: 3,
      date: DateTime.now().add(const Duration(days: 5)),
    ),
    MentorshipData(
      title: "Product Management Workshop",
      mentor: "Alex Chen",
      description: "Learn the fundamentals of product management",
      duration: "2 hours",
      availableSlots: 1,
      date: DateTime.now().add(const Duration(days: 8)),
    ),
    MentorshipData(
      title: "Startup Pitch Review",
      mentor: "David Park",
      description: "Get feedback on your startup ideas",
      duration: "30 mins",
      availableSlots: 5,
      date: DateTime.now().add(const Duration(days: 12)),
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
              _buildHeader(),
              
              // Tabs
              _buildTabs(),
              
              // Tab Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildAlumniTab(),
                    _buildMentorshipTab(),
                    _buildNetworkingTab(),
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
            "Community Hub",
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
              Icons.people_alt_rounded,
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
        tabs: const [
          Tab(text: "Alumni"),
          Tab(text: "Mentorship"),
          Tab(text: "Networking"),
        ],
      ),
    );
  }

  Widget _buildAlumniTab() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Alumni Stats
          FadeInDown(
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    title: "Total Alumni",
                    value: "156",
                    icon: Icons.school_rounded,
                    color: Colors.amberAccent,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildStatCard(
                    title: "Available Mentors",
                    value: "23",
                    icon: Icons.people_rounded,
                    color: Colors.cyanAccent,
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 20.h),
          
          // Search Bar
          FadeInUp(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                ),
              ),
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: false,
                  hintText: "Search alumni by name, company, or expertise...",
                  hintStyle: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: Colors.white.withOpacity(0.6),
                  ),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12.h),
                ),
              ),
            ),
          ),
          
          SizedBox(height: 20.h),
          
          // Alumni List
          Expanded(
            child: ListView.builder(
              itemCount: _alumni.length,
              itemBuilder: (context, index) {
                return FadeInUp(
                  delay: Duration(milliseconds: 100 * index),
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: _buildAlumniCard(_alumni[index]),
                  ),
                );
              },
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
                color: Colors.white.withOpacity(0.85),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlumniCard(AlumniData alumni) {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Stack(
                  children: [
                    Container(
                      width: 60.w,
                      height: 60.h,
                      decoration: BoxDecoration(
                        gradient: AppTheme.cardGradient,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          alumni.avatar,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    if (alumni.isAvailable)
                      Positioned(
                        bottom: 2.h,
                        right: 2.w,
                        child: Container(
                          width: 16.w,
                          height: 16.h,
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
                
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        alumni.name,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        alumni.role,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                      Text(
                        alumni.company,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.white.withOpacity(0.9),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppTheme.warning.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    alumni.graduationYear,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.warning,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16.h),
            
            // Expertise Tags
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: alumni.expertise.map((skill) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    skill,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
            
            SizedBox(height: 16.h),
            
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: alumni.isAvailable ? () {} : null,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.white.withOpacity(0.6)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: const Text(
                      "Connect",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: const Text(
                      "View Profile",
                      style: TextStyle(color: Colors.white),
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

  Widget _buildMentorshipTab() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Mentorship Stats
          FadeInDown(
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    title: "Active Sessions",
                    value: "8",
                    icon: Icons.psychology_rounded,
                    color: AppTheme.success,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildStatCard(
                    title: "Completed",
                    value: "42",
                    icon: Icons.check_circle_rounded,
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 20.h),
          
          // Mentorship Opportunities
          Expanded(
            child: ListView.builder(
              itemCount: _mentorshipOpportunities.length,
              itemBuilder: (context, index) {
                return FadeInUp(
                  delay: Duration(milliseconds: 100 * index),
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: _buildMentorshipCard(_mentorshipOpportunities[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMentorshipCard(MentorshipData mentorship) {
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
                    Icons.school_rounded,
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
                        mentorship.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "with ${mentorship.mentor}",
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
                    color: mentorship.availableSlots > 0
                        ? AppTheme.success.withOpacity(0.2)
                        : AppTheme.error.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    "${mentorship.availableSlots} slots",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: mentorship.availableSlots > 0
                          ? AppTheme.success
                          : AppTheme.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 12.h),
            
            Text(
              mentorship.description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey,
                height: 1.4,
              ),
            ),
            
            SizedBox(height: 16.h),
            
            Row(
              children: [
                Icon(
                  Icons.access_time_rounded,
                  size: 16.w,
                  color: Colors.grey,
                ),
                SizedBox(width: 6.w),
                Text(
                  mentorship.duration,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
                ),
                SizedBox(width: 16.w),
                Icon(
                  Icons.calendar_today_rounded,
                  size: 16.w,
                  color: Colors.grey,
                ),
                SizedBox(width: 6.w),
                Text(
                  _formatDate(mentorship.date),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16.h),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: mentorship.availableSlots > 0 ? () {} : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: mentorship.availableSlots > 0
                      ? AppTheme.primaryPurple
                      : Colors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: Text(
                  mentorship.availableSlots > 0
                      ? "Book Session"
                      : "Fully Booked",
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNetworkingTab() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Networking Stats
          FadeInDown(
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    title: "Connections",
                    value: "89",
                    icon: Icons.link_rounded,
                    color: AppTheme.primaryPurple,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildStatCard(
                    title: "This Month",
                    value: "12",
                    icon: Icons.trending_up_rounded,
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 20.h),
          
          // Networking Opportunities
          Expanded(
            child: ListView(
              children: [
                FadeInUp(
                  child: _buildNetworkingCard(
                    title: "Industry Mixer",
                    description: "Connect with professionals from various tech companies",
                    date: "Dec 15, 2024",
                    location: "Tech Hub Downtown",
                    attendees: 150,
                    type: "In-Person",
                  ),
                ),
                SizedBox(height: 16.h),
                FadeInUp(
                  delay: const Duration(milliseconds: 100),
                  child: _buildNetworkingCard(
                    title: "Virtual Coffee Chat",
                    description: "Casual networking session with alumni and industry experts",
                    date: "Dec 18, 2024",
                    location: "Online",
                    attendees: 50,
                    type: "Virtual",
                  ),
                ),
                SizedBox(height: 16.h),
                FadeInUp(
                  delay: const Duration(milliseconds: 200),
                  child: _buildNetworkingCard(
                    title: "Startup Showcase",
                    description: "Present your ideas and connect with potential investors",
                    date: "Dec 22, 2024",
                    location: "Innovation Center",
                    attendees: 80,
                    type: "In-Person",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNetworkingCard({
    required String title,
    required String description,
    required String date,
    required String location,
    required int attendees,
    required String type,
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
                    gradient: AppTheme.cardGradient,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    type == "Virtual" ? Icons.video_call_rounded : Icons.event_rounded,
                    color: Colors.white,
                    size: 24.w,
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
                        "$attendees attendees",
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
                    color: type == "Virtual"
                        ? AppTheme.primaryBlue.withOpacity(0.2)
                        : AppTheme.primaryPurple.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    type,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: type == "Virtual"
                          ? AppTheme.primaryBlue
                          : AppTheme.primaryPurple,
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
            
            Row(
              children: [
                Icon(
                  Icons.calendar_today_rounded,
                  size: 16.w,
                  color: Colors.grey,
                ),
                SizedBox(width: 6.w),
                Text(
                  date,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
                ),
                SizedBox(width: 16.w),
                Icon(
                  Icons.location_on_rounded,
                  size: 16.w,
                  color: Colors.grey,
                ),
                SizedBox(width: 6.w),
                Text(
                  location,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16.h),
            
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppTheme.primaryPurple),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: Text(
                      "Learn More",
                      style: TextStyle(color: AppTheme.primaryPurple),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: const Text(
                      "Register",
                      style: TextStyle(color: Colors.white),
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

  String _formatDate(DateTime date) {
    final months = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return "${months[date.month - 1]} ${date.day}";
  }
}

class AlumniData {
  final String name;
  final String role;
  final String company;
  final String graduationYear;
  final String avatar;
  final List<String> expertise;
  final bool isAvailable;
  final String linkedInUrl;

  AlumniData({
    required this.name,
    required this.role,
    required this.company,
    required this.graduationYear,
    required this.avatar,
    required this.expertise,
    required this.isAvailable,
    required this.linkedInUrl,
  });
}

class MentorshipData {
  final String title;
  final String mentor;
  final String description;
  final String duration;
  final int availableSlots;
  final DateTime date;

  MentorshipData({
    required this.title,
    required this.mentor,
    required this.description,
    required this.duration,
    required this.availableSlots,
    required this.date,
  });
}
