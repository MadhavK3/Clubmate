import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';

class EventPlannerScreen extends StatefulWidget {
  const EventPlannerScreen({super.key});

  @override
  State<EventPlannerScreen> createState() => _EventPlannerScreenState();
}

class _EventPlannerScreenState extends State<EventPlannerScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  final List<EventData> _events = [
    EventData(
      title: "Tech Talk: AI in Education",
      description: "Learn about the latest AI applications in educational technology",
      date: DateTime.now().add(const Duration(days: 3)),
      time: "2:00 PM",
      location: "Main Auditorium",
      attendees: 45,
      maxAttendees: 100,
      category: "Workshop",
      status: EventStatus.upcoming,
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
      status: EventStatus.upcoming,
    ),
    EventData(
      title: "Monthly Meeting",
      description: "Regular monthly club meeting to discuss upcoming events",
      date: DateTime.now().add(const Duration(days: 10)),
      time: "6:00 PM",
      location: "Conference Hall",
      attendees: 32,
      maxAttendees: 50,
      category: "Meeting",
      status: EventStatus.upcoming,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _selectedDay = DateTime.now();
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
                    _buildCalendarTab(),
                    _buildEventsListTab(),
                    _buildAIInsightsTab(),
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
            "Event Planner",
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
              Icons.event_available_rounded,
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
          Tab(text: "Calendar"),
          Tab(text: "Events"),
          Tab(text: "AI Insights"),
        ],
      ),
    );
  }

  Widget _buildCalendarTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          // Calendar
          FadeInDown(
            child: _buildCalendar(),
          ),
          
          SizedBox(height: 20.h),
          
          // Selected Day Events
          FadeInUp(
            child: _buildSelectedDayEvents(),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendar() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: TableCalendar<EventData>(
          firstDay: DateTime.utc(2020, 1, 1),
          lastDay: DateTime.utc(2030, 12, 31),
          focusedDay: _focusedDay,
          calendarFormat: _calendarFormat,
          eventLoader: _getEventsForDay,
          startingDayOfWeek: StartingDayOfWeek.monday,
          calendarStyle: CalendarStyle(
            outsideDaysVisible: false,
            weekendTextStyle: TextStyle(color: Colors.red.withOpacity(0.8)),
            holidayTextStyle: TextStyle(color: Colors.red.withOpacity(0.8)),
            selectedDecoration: BoxDecoration(
              color: AppTheme.primaryPurple,
              shape: BoxShape.circle,
            ),
            todayDecoration: BoxDecoration(
              color: AppTheme.primaryPurple.withOpacity(0.5),
              shape: BoxShape.circle,
            ),
            defaultDecoration: const BoxDecoration(
              shape: BoxShape.circle,
            ),
            markerDecoration: BoxDecoration(
              color: AppTheme.primaryBlue,
              shape: BoxShape.circle,
            ),
          ),
          headerStyle: HeaderStyle(
            formatButtonVisible: true,
            titleCentered: true,
            formatButtonShowsNext: false,
            formatButtonDecoration: BoxDecoration(
              color: AppTheme.primaryPurple.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12.r),
            ),
            formatButtonTextStyle: TextStyle(
              color: AppTheme.primaryPurple,
              fontWeight: FontWeight.w600,
            ),
            titleTextStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ) ?? const TextStyle(fontWeight: FontWeight.bold),
          ),
          onDaySelected: (selectedDay, focusedDay) {
            setState(() {
              _selectedDay = selectedDay;
              _focusedDay = focusedDay;
            });
          },
          onFormatChanged: (format) {
            setState(() {
              _calendarFormat = format;
            });
          },
          onPageChanged: (focusedDay) {
            _focusedDay = focusedDay;
          },
          selectedDayPredicate: (day) {
            return isSameDay(_selectedDay, day);
          },
        ),
      ),
    );
  }

  Widget _buildSelectedDayEvents() {
    final dayEvents = _getEventsForDay(_selectedDay!);
    
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Events on ${_formatDate(_selectedDay!)}",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            if (dayEvents.isEmpty)
              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.event_busy_rounded,
                      size: 48.w,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "No events scheduled",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              )
            else
              ...dayEvents.map((event) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: _buildEventCard(event, isCompact: true),
                );
              }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildEventsListTab() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Quick Stats
          FadeInDown(
            child: Row(
              children: [
                Expanded(
                  child: _buildQuickStat(
                    title: "Total Events",
                    value: "${_events.length}",
                    icon: Icons.event_rounded,
                    color: AppTheme.primaryPurple,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildQuickStat(
                    title: "This Month",
                    value: "8",
                    icon: Icons.calendar_month_rounded,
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
              itemCount: _events.length,
              itemBuilder: (context, index) {
                return FadeInUp(
                  delay: Duration(milliseconds: 100 * index),
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: _buildEventCard(_events[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAIInsightsTab() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          // AI Insights Card
          FadeInDown(
            child: _buildAIInsightsCard(),
          ),
          
          SizedBox(height: 20.h),
          
          // Event Suggestions
          FadeInUp(
            child: _buildEventSuggestions(),
          ),
          
          SizedBox(height: 20.h),
          
          // Event Analytics
          FadeInUp(
            delay: const Duration(milliseconds: 200),
            child: _buildEventAnalytics(),
          ),
        ],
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

  Widget _buildEventCard(EventData event, {bool isCompact = false}) {
    return GlassCard(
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
                    color: _getStatusColor(event.status),
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (!isCompact)
                        Text(
                          event.category,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: _getCategoryColor(event.category),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: _getStatusColor(event.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    _getStatusText(event.status),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: _getStatusColor(event.status),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            
            if (!isCompact) ...[
              SizedBox(height: 12.h),
              
              // Description
              Text(
                event.description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                  height: 1.4,
                ),
              ),
              
              SizedBox(height: 16.h),
              
              // Details
              _buildEventDetail(
                icon: Icons.access_time_rounded,
                text: event.time,
              ),
              _buildEventDetail(
                icon: Icons.location_on_rounded,
                text: event.location,
              ),
              _buildEventDetail(
                icon: Icons.people_rounded,
                text: "${event.attendees}/${event.maxAttendees} attendees",
              ),
              
              SizedBox(height: 16.h),
              
              // Action Buttons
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
                        "Edit",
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
                        "View Details",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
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

  Widget _buildAIInsightsCard() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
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
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: const Icon(
                    Icons.psychology_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  "AI Insights",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppTheme.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.trending_up_rounded,
                    color: AppTheme.success,
                    size: 16.w,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      "Your event attendance has increased by 23% this month. Keep up the great work!",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.success,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12.h),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppTheme.warning.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.lightbulb_rounded,
                    color: AppTheme.warning,
                    size: 16.w,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      "Consider scheduling more interactive workshops - they have 40% higher engagement.",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.warning,
                        fontWeight: FontWeight.w500,
                      ),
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

  Widget _buildEventSuggestions() {
    final suggestions = [
      "AI & Machine Learning Workshop",
      "Startup Pitch Competition",
      "Networking Mixer with Alumni",
      "Coding Bootcamp for Beginners",
    ];

    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Suggested Events",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            ...suggestions.map((suggestion) {
              return Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: Row(
                  children: [
                    Icon(
                      Icons.lightbulb_outline_rounded,
                      size: 16.w,
                      color: AppTheme.warning,
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        suggestion,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Plan",
                        style: TextStyle(color: AppTheme.primaryPurple),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildEventAnalytics() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Event Analytics",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                Expanded(
                  child: _buildAnalyticItem(
                    title: "Avg Attendance",
                    value: "78%",
                    color: AppTheme.success,
                  ),
                ),
                Expanded(
                  child: _buildAnalyticItem(
                    title: "Member Satisfaction",
                    value: "4.8/5",
                    color: AppTheme.warning,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Expanded(
                  child: _buildAnalyticItem(
                    title: "Event Frequency",
                    value: "2.5/week",
                    color: AppTheme.primaryBlue,
                  ),
                ),
                Expanded(
                  child: _buildAnalyticItem(
                    title: "New Members",
                    value: "+15",
                    color: AppTheme.primaryPurple,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalyticItem({
    required String title,
    required String value,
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

  List<EventData> _getEventsForDay(DateTime day) {
    return _events.where((event) => isSameDay(event.date, day)).toList();
  }

  Color _getStatusColor(EventStatus status) {
    switch (status) {
      case EventStatus.upcoming:
        return AppTheme.primaryBlue;
      case EventStatus.ongoing:
        return AppTheme.success;
      case EventStatus.completed:
        return Colors.grey;
      case EventStatus.cancelled:
        return AppTheme.error;
    }
  }

  String _getStatusText(EventStatus status) {
    switch (status) {
      case EventStatus.upcoming:
        return "Upcoming";
      case EventStatus.ongoing:
        return "Ongoing";
      case EventStatus.completed:
        return "Completed";
      case EventStatus.cancelled:
        return "Cancelled";
    }
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case "Workshop":
        return AppTheme.primaryPurple;
      case "Competition":
        return AppTheme.primaryBlue;
      case "Meeting":
        return AppTheme.primaryPink;
      default:
        return Colors.grey;
    }
  }

  String _formatDate(DateTime date) {
    final months = [
      "January", "February", "March", "April", "May", "June",
      "July", "August", "September", "October", "November", "December"
    ];
    return "${months[date.month - 1]} ${date.day}, ${date.year}";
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
  final EventStatus status;

  EventData({
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.location,
    required this.attendees,
    required this.maxAttendees,
    required this.category,
    required this.status,
  });
}

enum EventStatus { upcoming, ongoing, completed, cancelled }
