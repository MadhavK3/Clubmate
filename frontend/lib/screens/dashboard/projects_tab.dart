import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';
import 'package:smart_club_hub/screens/project_detail/project_detail_screen.dart';

class ProjectsTab extends StatefulWidget {
  const ProjectsTab({super.key});

  @override
  State<ProjectsTab> createState() => _ProjectsTabState();
}

class _ProjectsTabState extends State<ProjectsTab> {
  final List<ProjectData> _projects = [
    ProjectData(
      title: "Smart Campus App",
      description: "Mobile app for campus navigation and services",
      progress: 0.75,
      members: 8,
      deadline: DateTime.now().add(const Duration(days: 15)),
      category: "Mobile Development",
      color: AppTheme.primaryPurple,
    ),
    ProjectData(
      title: "AI Chatbot Integration",
      description: "Integrating AI chatbot for student support",
      progress: 0.45,
      members: 5,
      deadline: DateTime.now().add(const Duration(days: 25)),
      category: "AI/ML",
      color: AppTheme.primaryBlue,
    ),
    ProjectData(
      title: "Eco-Friendly Initiative",
      description: "Digital platform for sustainability tracking",
      progress: 0.90,
      members: 12,
      deadline: DateTime.now().add(const Duration(days: 5)),
      category: "Sustainability",
      color: AppTheme.primaryPink,
    ),
    ProjectData(
      title: "VR Learning Environment",
      description: "Virtual reality educational platform",
      progress: 0.30,
      members: 6,
      deadline: DateTime.now().add(const Duration(days: 45)),
      category: "VR/AR",
      color: AppTheme.secondaryPurple,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightBackground,
      body: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            FadeInDown(
              child: Row(
                children: [
                  Text(
                    "Active Projects",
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
                      "${_projects.length} Projects",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.lightText,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 14.h),

            // Stats Cards
            FadeInUp(
              child: Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      title: "Total Projects",
                      value: "12",
                      icon: Icons.folder_copy_rounded,
                      color: AppTheme.primaryPurple,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _buildStatCard(
                      title: "Active Members",
                      value: "31",
                      icon: Icons.people_rounded,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 14.h),

            // Projects List
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: _projects.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: _buildProjectCard(_projects[index]),
                  );
                },
              ),
            ),
          ],
        ),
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
      backgroundColor: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(14.w),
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
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                    fontSize: 13.sp,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectCard(ProjectData project) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ProjectDetailScreen(
                    projectName: project.title,
                    projectDescription: project.description,
                    progress: project.progress,
                    status: "Active",
                    projectColor: project.color,
                  )),
        );
      },
      child: GlassCard(
        backgroundColor: Colors.white,
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    width: 12.w,
                    height: 12.h,
                    decoration: BoxDecoration(
                      color: project.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          project.title,
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.lightText,
                                  ),
                        ),
                        Text(
                          project.category,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: project.color,
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: project.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Text(
                      "${project.members} members",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: project.color,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10.h),

              // Description
              Text(
                project.description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey,
                      height: 1.4,
                    ),
              ),

              SizedBox(height: 12.h),

              // Progress
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Progress",
                        style:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey,
                                ),
                      ),
                      Text(
                        "${(project.progress * 100).toInt()}%",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: project.color,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4.r),
                    child: LinearProgressIndicator(
                      value: project.progress,
                      backgroundColor: Colors.grey.withOpacity(0.2),
                      valueColor:
                          AlwaysStoppedAnimation<Color>(project.color),
                      minHeight: 6.h,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16.h),

              // Footer
              Row(
                children: [
                  Icon(
                    Icons.schedule_rounded,
                    size: 16.w,
                    color: Colors.grey,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    "Due ${_formatDeadline(project.deadline)}",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey,
                        ),
                  ),
                  const Spacer(),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: project.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      _getStatus(project.progress),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: project.color,
                            fontWeight: FontWeight.w600,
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

  String _formatDeadline(DateTime deadline) {
    final now = DateTime.now();
    final difference = deadline.difference(now).inDays;

    if (difference < 0) {
      return "Overdue";
    } else if (difference == 0) {
      return "Today";
    } else if (difference == 1) {
      return "Tomorrow";
    } else {
      return "in $difference days";
    }
  }

  String _getStatus(double progress) {
    if (progress >= 0.9) return "Almost Done";
    if (progress >= 0.6) return "In Progress";
    if (progress >= 0.3) return "Getting Started";
    return "Planning";
  }
}

class ProjectData {
  final String title;
  final String description;
  final double progress;
  final int members;
  final DateTime deadline;
  final String category;
  final Color color;

  ProjectData({
    required this.title,
    required this.description,
    required this.progress,
    required this.members,
    required this.deadline,
    required this.category,
    required this.color,
  });
}