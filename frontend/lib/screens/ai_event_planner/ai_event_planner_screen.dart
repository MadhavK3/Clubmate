import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/animated_gradient_background.dart';
import 'package:smart_club_hub/widgets/neumorphism_card.dart';

class AIEventPlannerScreen extends StatefulWidget {
  const AIEventPlannerScreen({super.key});

  @override
  State<AIEventPlannerScreen> createState() => _AIEventPlannerScreenState();
}

class _AIEventPlannerScreenState extends State<AIEventPlannerScreen>
    with TickerProviderStateMixin {
  late AnimationController _aiController;
  
  String _selectedCategory = "Tech Talk";
  bool _isGenerating = false;
  Map<String, dynamic>? _generatedPlan;

  final List<String> _eventCategories = [
    "Tech Talk",
    "Workshop",
    "Seminar",
    "Hackathon",
    "Networking",
    "Conference",
  ];

  final List<Map<String, dynamic>> _aiSuggestions = [
    {
      "title": "AI-Powered Development Workshop",
      "description": "Learn to build intelligent applications with AI integration",
      "date": "Dec 28, 2024",
      "duration": "3 hours",
      "budget": "\$500",
      "attendees": "50-75",
      "collaborators": ["CS Club", "AI Society"],
      "resources": ["Laptops", "Projector", "Snacks"],
      "speakers": ["Dr. Sarah Chen", "Tech Lead from Google"],
    },
    {
      "title": "Blockchain & Cryptocurrency Seminar",
      "description": "Understanding the future of digital currencies and blockchain technology",
      "date": "Jan 5, 2025",
      "duration": "2 hours",
      "budget": "\$300",
      "attendees": "30-50",
      "collaborators": ["Finance Club", "Crypto Society"],
      "resources": ["Presentation Setup", "Refreshments"],
      "speakers": ["Blockchain Expert", "Crypto Trader"],
    },
    {
      "title": "Mobile App Development Hackathon",
      "description": "24-hour coding competition to build innovative mobile applications",
      "date": "Jan 15, 2025",
      "duration": "24 hours",
      "budget": "\$800",
      "attendees": "100+",
      "collaborators": ["Mobile Dev Club", "Design Society"],
      "resources": ["Workspace", "Food", "Prizes", "Mentors"],
      "speakers": ["Senior Developers", "Startup Founders"],
    },
  ];

  @override
  void initState() {
    super.initState();
    _aiController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
  }

  @override
  void dispose() {
    _aiController.dispose();
    super.dispose();
  }

  void _generatePlan() async {
    setState(() {
      _isGenerating = true;
    });
    
    _aiController.forward();
    
    // Simulate AI processing
    await Future.delayed(const Duration(milliseconds: 3000));
    
    setState(() {
      _isGenerating = false;
      _generatedPlan = _aiSuggestions.firstWhere(
        (suggestion) => suggestion["title"].contains(_selectedCategory) ||
                       _selectedCategory.contains("Tech") && suggestion["title"].contains("AI"),
        orElse: () => _aiSuggestions[0],
      );
    });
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
                  child: Column(
                    children: [
                      // Event Category Selection
                      _buildCategorySelection(),
                      
                      SizedBox(height: 20.h),
                      
                      // Generate Plan Button
                      _buildGenerateButton(),
                      
                      SizedBox(height: 20.h),
                      
                      // Generated Plan
                      if (_generatedPlan != null) _buildGeneratedPlan(),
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
                  "AI Event Planner",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Let AI help you plan the perfect event",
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
              Icons.psychology_rounded,
              color: Colors.white,
              size: 24.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySelection() {
    return FadeInUp(
      child: NeumorphismCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Event Category",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: _eventCategories.map((category) {
                final isSelected = _selectedCategory == category;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedCategory = category;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                    decoration: BoxDecoration(
                      gradient: isSelected 
                          ? LinearGradient(
                              colors: [AppTheme.primaryBlue, AppTheme.primaryPurple],
                            )
                          : null,
                      color: isSelected ? null : Colors.grey[100],
                      borderRadius: BorderRadius.circular(25.r),
                      border: Border.all(
                        color: isSelected ? Colors.transparent : Colors.grey[300]!,
                        width: 1,
                      ),
                      boxShadow: isSelected ? [
                        BoxShadow(
                          color: AppTheme.primaryBlue.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ] : null,
                    ),
                    child: Text(
                      category,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: isSelected ? Colors.white : Colors.grey[700],
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGenerateButton() {
    return FadeInUp(
      delay: const Duration(milliseconds: 200),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _isGenerating ? null : _generatePlan,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primaryPurple,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(vertical: 16.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.r),
            ),
            elevation: 8,
          ),
          child: _isGenerating
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 20.w,
                      height: 20.h,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      "AI is thinking...",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.auto_awesome_rounded,
                      size: 20.sp,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      "Generate AI Plan",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildGeneratedPlan() {
    return FadeInUp(
      delay: const Duration(milliseconds: 400),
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
                    Icons.auto_awesome_rounded,
                    color: Colors.white,
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    "AI-Generated Event Plan",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            
            // Event Title
            Text(
              _generatedPlan!["title"],
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryPurple,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              _generatedPlan!["description"],
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
                height: 1.5,
              ),
            ),
            SizedBox(height: 20.h),
            
            // Event Details
            _buildDetailRow("Date", _generatedPlan!["date"], Icons.calendar_today_rounded),
            _buildDetailRow("Duration", _generatedPlan!["duration"], Icons.access_time_rounded),
            _buildDetailRow("Budget", _generatedPlan!["budget"], Icons.account_balance_wallet_rounded),
            _buildDetailRow("Expected Attendees", _generatedPlan!["attendees"], Icons.people_rounded),
            
            SizedBox(height: 20.h),
            
            // Collaborators
            _buildSectionTitle("Recommended Collaborators"),
            SizedBox(height: 8.h),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: (_generatedPlan!["collaborators"] as List).map((collaborator) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15.r),
                    border: Border.all(
                      color: AppTheme.primaryBlue.withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    collaborator,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.primaryBlue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
            
            SizedBox(height: 20.h),
            
            // Resources
            _buildSectionTitle("Required Resources"),
            SizedBox(height: 8.h),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: (_generatedPlan!["resources"] as List).map((resource) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryPink.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15.r),
                    border: Border.all(
                      color: AppTheme.primaryPink.withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    resource,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.primaryPink,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
            
            SizedBox(height: 20.h),
            
            // Speakers
            _buildSectionTitle("Suggested Speakers"),
            SizedBox(height: 8.h),
            ...(_generatedPlan!["speakers"] as List).map((speaker) {
              return Container(
                margin: EdgeInsets.only(bottom: 8.h),
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.person_rounded,
                      color: AppTheme.primaryPurple,
                      size: 20.sp,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      speaker,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
            
            SizedBox(height: 20.h),
            
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Event saved to calendar!')),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Text("Save Plan"),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Event created successfully!')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryPurple,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Text("Create Event"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppTheme.primaryBlue,
            size: 20.sp,
          ),
          SizedBox(width: 12.w),
          Text(
            "$label: ",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.bold,
        color: AppTheme.primaryPurple,
      ),
    );
  }
}
