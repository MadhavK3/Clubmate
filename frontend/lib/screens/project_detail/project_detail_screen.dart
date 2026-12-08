import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/animated_gradient_background.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';

class ProjectDetailScreen extends StatefulWidget {
  final String projectName;
  final String projectDescription;
  final double progress;
  final String status;
  final Color projectColor;

  const ProjectDetailScreen({
    super.key,
    required this.projectName,
    required this.projectDescription,
    required this.progress,
    required this.status,
    required this.projectColor,
  });

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  final List<TaskData> _tasks = [
    TaskData(
      title: "UI/UX Design",
      description: "Create wireframes and mockups",
      isCompleted: true,
      assignee: "Alice Johnson",
    ),
    TaskData(
      title: "Backend Development",
      description: "Implement API endpoints",
      isCompleted: true,
      assignee: "Bob Smith",
    ),
    TaskData(
      title: "Frontend Integration",
      description: "Connect frontend with backend",
      isCompleted: false,
      assignee: "Carol Davis",
    ),
    TaskData(
      title: "Testing & QA",
      description: "Perform comprehensive testing",
      isCompleted: false,
      assignee: "David Wilson",
    ),
  ];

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
              // App Bar
              Padding(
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
                      child: Text(
                        widget.projectName,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.more_vert_rounded,
                        color: Colors.white,
                        size: 24.w,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Project Overview Card
                      FadeInUp(
                        child: GlassCard(
                          backgroundColor: Colors.white.withOpacity(0.4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 12.w,
                                    height: 12.h,
                                    decoration: BoxDecoration(
                                      color: widget.projectColor,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  SizedBox(width: 12.w),
                                  Expanded(
                                    child: Text(
                                      widget.status,
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        color: widget.projectColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                    decoration: BoxDecoration(
                                      color: widget.projectColor.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(20.r),
                                    ),
                                    child: Text(
                                      "${(widget.progress * 100).toInt()}%",
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        color: widget.projectColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              
                              SizedBox(height: 16.h),
                              
                              Text(
                                widget.projectDescription,
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: Colors.grey[800],
                                  height: 1.5,
                                ),
                              ),
                              
                              SizedBox(height: 20.h),
                              
                              // Progress Bar
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Project Progress",
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.grey[800],
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8.r),
                                    child: LinearProgressIndicator(
                                      value: widget.progress,
                                      backgroundColor: Colors.grey.withOpacity(0.2),
                                      valueColor: AlwaysStoppedAnimation<Color>(widget.projectColor),
                                      minHeight: 8.h,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      SizedBox(height: 24.h),
                      
                      // Team Members
                      FadeInUp(
                        delay: const Duration(milliseconds: 200),
                        child: Text(
                          "Team Members",
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      
                      SizedBox(height: 16.h),
                      
                      FadeInUp(
                        delay: const Duration(milliseconds: 300),
                        child: GlassCard(
                          backgroundColor: Colors.white.withOpacity(0.4),
                          child: Column(
                            children: [
                              _buildTeamMember(
                                name: "Alice Johnson",
                                role: "UI/UX Designer",
                                avatar: "A",
                                color: AppTheme.primaryPurple,
                              ),
                              _buildTeamMember(
                                name: "Bob Smith",
                                role: "Backend Developer",
                                avatar: "B",
                                color: AppTheme.primaryBlue,
                              ),
                              _buildTeamMember(
                                name: "Carol Davis",
                                role: "Frontend Developer",
                                avatar: "C",
                                color: AppTheme.primaryPink,
                              ),
                              _buildTeamMember(
                                name: "David Wilson",
                                role: "QA Tester",
                                avatar: "D",
                                color: AppTheme.secondaryPurple,
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      SizedBox(height: 24.h),
                      
                      // Tasks
                      FadeInUp(
                        delay: const Duration(milliseconds: 400),
                        child: Text(
                          "Tasks",
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      
                      SizedBox(height: 16.h),
                      
                      ..._tasks.asMap().entries.map((entry) {
                        final index = entry.key;
                        final task = entry.value;
                        return FadeInUp(
                          delay: Duration(milliseconds: 500 + (index * 100)),
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: _buildTaskCard(task),
                          ),
                        );
                      }).toList(),
                      
                      SizedBox(height: 24.h),
                      
                      // Action Buttons
                      FadeInUp(
                        delay: const Duration(milliseconds: 800),
                        child: Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {},
                                icon: Icon(Icons.add_rounded, size: 20.w),
                                label: Text("Add Task"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: widget.projectColor,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  padding: EdgeInsets.symmetric(vertical: 16.h),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {},
                                icon: Icon(Icons.share_rounded, size: 20.w),
                                label: Text("Share"),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: BorderSide(color: Colors.white.withOpacity(0.3)),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  padding: EdgeInsets.symmetric(vertical: 16.h),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      SizedBox(height: 40.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTeamMember({
    required String name,
    required String role,
    required String avatar,
    required Color color,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Row(
        children: [
          Container(
            width: 50.w,
            height: 50.h,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                avatar,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                  ),
                ),
                Text(
                  role,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.message_rounded,
              color: Colors.grey[600],
              size: 20.w,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(TaskData task) {
    return GlassCard(
      backgroundColor: Colors.white.withOpacity(0.4),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            Container(
              width: 24.w,
              height: 24.h,
              decoration: BoxDecoration(
                color: task.isCompleted ? AppTheme.success : Colors.grey[300],
                shape: BoxShape.circle,
              ),
              child: task.isCompleted
                  ? Icon(
                      Icons.check_rounded,
                      color: Colors.white,
                      size: 16.w,
                    )
                  : null,
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: task.isCompleted ? Colors.grey[600] : Colors.grey[800],
                      decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  Text(
                    task.description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    "Assigned to: ${task.assignee}",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey[500],
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TaskData {
  final String title;
  final String description;
  final bool isCompleted;
  final String assignee;

  TaskData({
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.assignee,
  });
}