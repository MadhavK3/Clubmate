import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/animated_gradient_background.dart';
import 'package:smart_club_hub/widgets/neumorphism_card.dart';

class AlumniConnectScreen extends StatefulWidget {
  const AlumniConnectScreen({super.key});

  @override
  State<AlumniConnectScreen> createState() => _AlumniConnectScreenState();
}

class _AlumniConnectScreenState extends State<AlumniConnectScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  
  final List<AlumniData> _alumni = [
    AlumniData(
      name: "Dr. Sarah Chen",
      expertise: "AI/ML Research",
      company: "Google",
      position: "Senior Research Scientist",
      avatar: "SC",
      isAvailable: true,
      contactMethods: ["email", "linkedin", "chat"],
      achievements: ["PhD in Computer Science", "50+ Research Papers", "Tech Innovation Award"],
    ),
    AlumniData(
      name: "Michael Rodriguez",
      expertise: "Software Engineering",
      company: "Microsoft",
      position: "Principal Engineer",
      avatar: "MR",
      isAvailable: true,
      contactMethods: ["email", "linkedin"],
      achievements: ["15+ Years Experience", "Open Source Contributor", "Mentor of 100+ Developers"],
    ),
    AlumniData(
      name: "Dr. Emily Watson",
      expertise: "Data Science",
      company: "Netflix",
      position: "Head of Data Analytics",
      avatar: "EW",
      isAvailable: false,
      contactMethods: ["email"],
      achievements: ["PhD in Statistics", "Netflix Recommendation System", "Data Science Pioneer"],
    ),
    AlumniData(
      name: "James Park",
      expertise: "Product Management",
      company: "Apple",
      position: "Senior Product Manager",
      avatar: "JP",
      isAvailable: true,
      contactMethods: ["email", "linkedin", "chat"],
      achievements: ["MBA from Stanford", "Launched 5+ Products", "Product Strategy Expert"],
    ),
    AlumniData(
      name: "Dr. Lisa Thompson",
      expertise: "Cybersecurity",
      company: "IBM",
      position: "Chief Security Officer",
      avatar: "LT",
      isAvailable: true,
      contactMethods: ["email", "linkedin"],
      achievements: ["PhD in Cybersecurity", "Security Expert", "Industry Speaker"],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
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
              _buildHeader(),
              
              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(20.w),
                  child: AnimatedBuilder(
                    animation: _fadeAnimation,
                    builder: (context, child) {
                      return Opacity(
                        opacity: _fadeAnimation.value,
                        child: Column(
                          children: [
                            // AI Recommendations
                            _buildAIRecommendations(),
                            
                            SizedBox(height: 20.h),
                            
                            // Alumni List
                            _buildAlumniList(),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(20.w),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
              size: 24.sp,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Alumni Connect",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Connect with successful alumni",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 50.w,
            height: 50.h,
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryPurple.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Icon(
              Icons.school_rounded,
              color: Colors.white,
              size: 24.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAIRecommendations() {
    return FadeInUp(
      child: NeumorphismCard(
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
                  child: Icon(
                    Icons.psychology_rounded,
                    color: Colors.white,
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    "AI Recommendations",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Text(
              "Based on your club's upcoming events, we recommend connecting with these alumni:",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 16.h),
            
            // Recommended Alumni
            Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: [
                _buildRecommendedAlumni("Dr. Sarah Chen", "AI Workshop", AppTheme.primaryBlue),
                _buildRecommendedAlumni("James Park", "Product Launch", AppTheme.primaryPink),
                _buildRecommendedAlumni("Dr. Lisa Thompson", "Security Seminar", AppTheme.primaryPurple),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendedAlumni(String name, String event, Color color) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: color.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            "For: $event",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlumniList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Alumni Directory",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 16.h),
        ..._alumni.asMap().entries.map((entry) {
          final index = entry.key;
          final alumni = entry.value;
          return FadeInUp(
            delay: Duration(milliseconds: 200 + (index * 100)),
            child: Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: _buildAlumniCard(alumni),
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildAlumniCard(AlumniData alumni) {
    return NeumorphismCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              // Avatar
              Stack(
                children: [
                  CircleAvatar(
                    radius: 30.r,
                    backgroundColor: alumni.isAvailable ? AppTheme.primaryBlue : Colors.grey,
                    child: Text(
                      alumni.avatar,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (alumni.isAvailable)
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        width: 16.w,
                        height: 16.h,
                        decoration: BoxDecoration(
                          color: AppTheme.success,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
              
              SizedBox(width: 16.w),
              
              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      alumni.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      alumni.position,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.primaryBlue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      alumni.company,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              
              // Status
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: alumni.isAvailable 
                      ? AppTheme.success.withOpacity(0.1)
                      : Colors.grey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  alumni.isAvailable ? "Available" : "Busy",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: alumni.isAvailable ? AppTheme.success : Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          
          SizedBox(height: 16.h),
          
          // Expertise
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: AppTheme.primaryPurple.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.star_rounded,
                  color: AppTheme.primaryPurple,
                  size: 16.sp,
                ),
                SizedBox(width: 8.w),
                Text(
                  "Expertise: ${alumni.expertise}",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.primaryPurple,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 12.h),
          
          // Achievements
          Text(
            "Key Achievements:",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(height: 4.h),
          ...alumni.achievements.map((achievement) {
            return Padding(
              padding: EdgeInsets.only(bottom: 2.h),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    color: AppTheme.success,
                    size: 12.sp,
                  ),
                  SizedBox(width: 6.w),
                  Expanded(
                    child: Text(
                      achievement,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          
          SizedBox(height: 16.h),
          
          // Action Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _showInviteDialog(alumni),
                  icon: Icon(Icons.event_rounded, size: 16.sp),
                  label: Text("Invite for Seminar"),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.primaryBlue,
                    side: BorderSide(color: AppTheme.primaryBlue),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: alumni.isAvailable ? () => _showContactDialog(alumni) : null,
                  icon: Icon(Icons.message_rounded, size: 16.sp),
                  label: Text("Contact"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showInviteDialog(AlumniData alumni) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Invite ${alumni.name}"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: "Event Topic",
                hintText: "e.g., AI in Modern Software Development",
              ),
            ),
            SizedBox(height: 16.h),
            TextField(
              decoration: InputDecoration(
                labelText: "Preferred Date",
                hintText: "e.g., January 15, 2025",
              ),
            ),
            SizedBox(height: 16.h),
            TextField(
              decoration: InputDecoration(
                labelText: "Message",
                hintText: "Personal message to the alumni...",
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Invitation sent to ${alumni.name}!")),
              );
            },
            child: Text("Send Invitation"),
          ),
        ],
      ),
    );
  }

  void _showContactDialog(AlumniData alumni) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Contact ${alumni.name}"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Choose your preferred contact method:"),
            SizedBox(height: 16.h),
            ...alumni.contactMethods.map((method) {
              IconData icon;
              String label;
              switch (method) {
                case "email":
                  icon = Icons.email_rounded;
                  label = "Send Email";
                  break;
                case "linkedin":
                  icon = Icons.link_rounded;
                  label = "Connect on LinkedIn";
                  break;
                case "chat":
                  icon = Icons.chat_rounded;
                  label = "Start Chat";
                  break;
                default:
                  icon = Icons.contact_mail_rounded;
                  label = method;
              }
              
              return ListTile(
                leading: Icon(icon),
                title: Text(label),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Opening $label...")),
                  );
                },
              );
            }).toList(),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Close"),
          ),
        ],
      ),
    );
  }
}

class AlumniData {
  final String name;
  final String expertise;
  final String company;
  final String position;
  final String avatar;
  final bool isAvailable;
  final List<String> contactMethods;
  final List<String> achievements;

  AlumniData({
    required this.name,
    required this.expertise,
    required this.company,
    required this.position,
    required this.avatar,
    required this.isAvailable,
    required this.contactMethods,
    required this.achievements,
  });
}
