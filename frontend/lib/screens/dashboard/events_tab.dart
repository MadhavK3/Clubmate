import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';

class EventsTab extends StatefulWidget {
  const EventsTab({super.key});

  @override
  State<EventsTab> createState() => _EventsTabState();
}

class _EventsTabState extends State<EventsTab> {
  final List<EventData> _events = [
    EventData(
      title: "Tech Talk: AI in Education",
      description:
          "Learn about the latest AI applications in educational technology",
      date: DateTime.now().add(const Duration(days: 3)),
      time: "2:00 PM",
      location: "Main Auditorium",
      attendees: 45,
      maxAttendees: 100,
      category: "Workshop",
      imageUrl: "https://via.placeholder.com/300x200",
    ),
    EventData(
      title: "Hackathon 2024",
      description: "48-hour coding competition with amazing prizes",
      date: DateTime.now().add(const Duration(days: 7)),
      time: "9:00 AM",
      location: "Computer Lab",
      attendees: 78,
      maxAttendees: 80,
      category: "Competition",
      imageUrl: "https://via.placeholder.com/300x200",
    ),
    EventData(
      title: "Networking Meetup",
      description: "Connect with industry professionals and alumni",
      date: DateTime.now().add(const Duration(days: 10)),
      time: "6:00 PM",
      location: "Conference Hall",
      attendees: 32,
      maxAttendees: 50,
      category: "Networking",
      imageUrl: "https://via.placeholder.com/300x200",
    ),
    EventData(
      title: "Project Showcase",
      description: "Present your innovative projects to the community",
      date: DateTime.now().add(const Duration(days: 14)),
      time: "3:00 PM",
      location: "Exhibition Hall",
      attendees: 25,
      maxAttendees: 60,
      category: "Exhibition",
      imageUrl: "https://via.placeholder.com/300x200",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightBackground,
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            FadeInDown(
              child: Row(
                children: [
                  Text(
                    "Upcoming Events",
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
                      "${_events.length} Events",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.lightText,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            // Quick Stats
            FadeInUp(
              child: Row(
                children: [
                  Expanded(
                    child: _buildQuickStat(
                      title: "This Week",
                      value: "3",
                      icon: Icons.event_available_rounded,
                      color: AppTheme.primaryPurple,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _buildQuickStat(
                      title: "Total Attendees",
                      value: "180",
                      icon: Icons.people_rounded,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            // Events List
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: _events.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: _buildEventCard(_events[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStat({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return GlassCard(
      backgroundColor: Colors.white,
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
                    color: Colors.grey,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventCard(EventData event) {
    return GlassCard(
      backgroundColor: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Event Image Placeholder
          Container(
            width: double.infinity,
            height: 120.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  event.category == "Workshop"
                      ? AppTheme.primaryPurple
                      : event.category == "Competition"
                          ? AppTheme.primaryBlue
                          : event.category == "Networking"
                              ? AppTheme.primaryPink
                              : AppTheme.secondaryPurple,
                  Colors.black.withOpacity(0.1),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 12.h,
                  right: 12.w,
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Text(
                      event.category,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ),
                Center(
                  child: Icon(
                    _getCategoryIcon(event.category),
                    size: 48.w,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and Date
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            event.title,
                            style:
                                Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.lightText,
                                    ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            event.description,
                            style:
                                Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: Colors.grey,
                                      height: 1.4,
                                    ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Container(
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryPurple.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Column(
                        children: [
                          Text(
                            event.date.day.toString(),
                            style:
                                Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.primaryPurple,
                                    ),
                          ),
                          Text(
                            _getMonthName(event.date.month),
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppTheme.primaryPurple,
                                      fontWeight: FontWeight.w600,
                                    ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16.h),

                // Event Details
                _buildEventDetail(
                  icon: Icons.access_time_rounded,
                  text: event.time,
                ),
                _buildEventDetail(
                  icon: Icons.location_on_rounded,
                  text: event.location,
                ),

                SizedBox(height: 16.h),

                // Attendees and Action
                Row(
                  children: [
                    const Icon(
                      Icons.people_rounded,
                      size: 16,
                      color: Colors.grey,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      "${event.attendees}/${event.maxAttendees} attendees",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                    const Spacer(),
                    SizedBox(
                      width: 80.w,
                      child: LinearProgressIndicator(
                        value: event.attendees / event.maxAttendees,
                        backgroundColor: Colors.grey.withOpacity(0.2),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          event.attendees >= event.maxAttendees
                              ? AppTheme.error
                              : AppTheme.success,
                        ),
                        minHeight: 4.h,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16.h),

                // Action Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: event.attendees >= event.maxAttendees
                          ? Colors.grey
                          : AppTheme.primaryPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      event.attendees >= event.maxAttendees
                          ? "Fully Booked"
                          : "Register",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventDetail({
    required IconData icon,
    required String text,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16.w,
            color: Colors.grey,
          ),
          SizedBox(width: 8.w),
          Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                ),
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case "Workshop":
        return Icons.school_rounded;
      case "Competition":
        return Icons.emoji_events_rounded;
      case "Networking":
        return Icons.handshake_rounded;
      case "Exhibition":
        return Icons.explore_rounded;
      default:
        return Icons.event_rounded;
    }
  }

  String _getMonthName(int month) {
    const months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec"
    ];
    return months[month - 1];
  }
}

class EventData {
  final String title;
  final String description;
  final DateTime date;
  final String time;
  final String location;
  final int attendees;
  final int maxAttendees;
  final String category;
  final String imageUrl;

  EventData({
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.location,
    required this.attendees,
    required this.maxAttendees,
    required this.category,
    required this.imageUrl,
  });
}