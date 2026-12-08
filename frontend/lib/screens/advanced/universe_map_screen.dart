import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';

class UniverseMapScreen extends StatefulWidget {
  const UniverseMapScreen({super.key});

  @override
  State<UniverseMapScreen> createState() => _UniverseMapScreenState();
}

class _UniverseMapScreenState extends State<UniverseMapScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _pulseController;
  
  final List<ClubNode> _clubs = [
    ClubNode(
      id: "tech_club",
      name: "Tech Club",
      position: Offset(0.2, 0.3),
      size: 80,
      connections: 12,
      members: 156,
      isActive: true,
      color: AppTheme.primaryPurple,
    ),
    ClubNode(
      id: "design_club",
      name: "Design Society",
      position: Offset(0.7, 0.2),
      size: 60,
      connections: 8,
      members: 89,
      isActive: true,
      color: AppTheme.primaryBlue,
    ),
    ClubNode(
      id: "business_club",
      name: "Business Club",
      position: Offset(0.5, 0.7),
      size: 70,
      connections: 15,
      members: 234,
      isActive: true,
      color: AppTheme.primaryPink,
    ),
    ClubNode(
      id: "music_club",
      name: "Music Society",
      position: Offset(0.3, 0.8),
      size: 50,
      connections: 6,
      members: 67,
      isActive: false,
      color: AppTheme.secondaryPurple,
    ),
    ClubNode(
      id: "sports_club",
      name: "Sports Club",
      position: Offset(0.8, 0.6),
      size: 90,
      connections: 18,
      members: 312,
      isActive: true,
      color: AppTheme.success,
    ),
    ClubNode(
      id: "art_club",
      name: "Art Collective",
      position: Offset(0.1, 0.6),
      size: 55,
      connections: 4,
      members: 45,
      isActive: true,
      color: AppTheme.warning,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    
    _animationController.repeat();
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pulseController.dispose();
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
              
              // Universe Map
              Expanded(
                child: _buildUniverseMap(),
              ),
              
              // Stats Panel
              _buildStatsPanel(),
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
            "Club Universe",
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
              Icons.explore_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUniverseMap() {
    return Container(
      margin: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: Stack(
          children: [
            // Background Stars
            ...List.generate(50, (index) {
              return Positioned(
                left: (index * 37.0) % 1.sw,
                top: (index * 73.0) % 1.sh,
                child: AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    final opacity = (1.0 + (index % 3 - 1) * 0.3) * 
                        (0.3 + 0.7 * _animationController.value);
                    return Container(
                      width: 2.w,
                      height: 2.h,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(opacity),
                        shape: BoxShape.circle,
                      ),
                    );
                  },
                ),
              );
            }),
            
            // Club Nodes
            ..._clubs.map((club) => _buildClubNode(club)).toList(),
            
            // Connections
            ..._buildConnections(),
          ],
        ),
      ),
    );
  }

  Widget _buildClubNode(ClubNode club) {
    return Positioned(
      left: club.position.dx * (1.sw - 120.w),
      top: club.position.dy * (1.sh - 200.h),
      child: GestureDetector(
        onTap: () => _showClubDetails(club),
        child: AnimatedBuilder(
          animation: _pulseController,
          builder: (context, child) {
            final scale = club.isActive ? 1.0 + 0.1 * _pulseController.value : 1.0;
            return Transform.scale(
              scale: scale,
              child: Container(
                width: club.size.w,
                height: club.size.h,
                decoration: BoxDecoration(
                  color: club.color,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: club.color.withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    club.name.split(' ').map((word) => word[0]).join(),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  List<Widget> _buildConnections() {
    final connections = <Widget>[];
    
    // Create connections between active clubs
    final activeClubs = _clubs.where((club) => club.isActive).toList();
    
    for (int i = 0; i < activeClubs.length; i++) {
      for (int j = i + 1; j < activeClubs.length; j++) {
        final club1 = activeClubs[i];
        final club2 = activeClubs[j];
        
        connections.add(
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return CustomPaint(
                size: Size(1.sw, 1.sh),
                painter: ConnectionPainter(
                  start: Offset(
                    club1.position.dx * (1.sw - 120.w) + club1.size.w / 2,
                    club1.position.dy * (1.sh - 200.h) + club1.size.h / 2,
                  ),
                  end: Offset(
                    club2.position.dx * (1.sw - 120.w) + club2.size.w / 2,
                    club2.position.dy * (1.sh - 200.h) + club2.size.h / 2,
                  ),
                  progress: _animationController.value,
                ),
              );
            },
          ),
        );
      }
    }
    
    return connections;
  }

  Widget _buildStatsPanel() {
    final totalMembers = _clubs.fold(0, (sum, club) => sum + club.members);
    final totalConnections = _clubs.fold(0, (sum, club) => sum + club.connections);
    
    return Container(
      margin: EdgeInsets.all(20.w),
      child: GlassCard(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            children: [
              Text(
                "Universe Statistics",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: _buildStatItem(
                      title: "Total Clubs",
                      value: "${_clubs.length}",
                      icon: Icons.groups_rounded,
                      color: AppTheme.primaryPurple,
                    ),
                  ),
                  Expanded(
                    child: _buildStatItem(
                      title: "Active Clubs",
                      value: "${_clubs.where((c) => c.isActive).length}",
                      icon: Icons.radio_button_checked_rounded,
                      color: AppTheme.success,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(
                    child: _buildStatItem(
                      title: "Total Members",
                      value: "$totalMembers",
                      icon: Icons.people_rounded,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                  Expanded(
                    child: _buildStatItem(
                      title: "Connections",
                      value: "$totalConnections",
                      icon: Icons.link_rounded,
                      color: AppTheme.primaryPink,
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

  Widget _buildStatItem({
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

  void _showClubDetails(ClubNode club) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        ),
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(height: 20.h),
              
              // Club Avatar
              Container(
                width: 80.w,
                height: 80.h,
                decoration: BoxDecoration(
                  color: club.color,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    club.name.split(' ').map((word) => word[0]).join(),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              
              SizedBox(height: 16.h),
              
              Text(
                club.name,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              SizedBox(height: 8.h),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.people_rounded,
                    size: 16.w,
                    color: Colors.grey,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    "${club.members} members",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Icon(
                    Icons.link_rounded,
                    size: 16.w,
                    color: Colors.grey,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    "${club.connections} connections",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 20.h),
              
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: club.color),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      child: Text(
                        "View Profile",
                        style: TextStyle(color: club.color),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: club.color,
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
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ConnectionPainter extends CustomPainter {
  final Offset start;
  final Offset end;
  final double progress;

  ConnectionPainter({
    required this.start,
    required this.end,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(start.dx, start.dy);
    
    final controlPoint = Offset(
      (start.dx + end.dx) / 2,
      (start.dy + end.dy) / 2 - 50,
    );
    
    path.quadraticBezierTo(controlPoint.dx, controlPoint.dy, end.dx, end.dy);
    
    canvas.drawPath(path, paint);
    
    // Animated pulse effect
    if (progress > 0) {
      final pulsePaint = Paint()
        ..color = Colors.white.withOpacity(0.6)
        ..strokeWidth = 3
        ..style = PaintingStyle.stroke;
      
      final pathMetrics = path.computeMetrics();
      for (final pathMetric in pathMetrics) {
        final tangent = pathMetric.getTangentForOffset(
          pathMetric.length * progress,
        );
        if (tangent != null) {
          canvas.drawCircle(
            tangent.position,
            5,
            pulsePaint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class ClubNode {
  final String id;
  final String name;
  final Offset position;
  final double size;
  final int connections;
  final int members;
  final bool isActive;
  final Color color;

  ClubNode({
    required this.id,
    required this.name,
    required this.position,
    required this.size,
    required this.connections,
    required this.members,
    required this.isActive,
    required this.color,
  });
}
