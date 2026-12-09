import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/animated_gradient_background.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';

class ChatGroupsScreen extends StatefulWidget {
  const ChatGroupsScreen({super.key});

  @override
  State<ChatGroupsScreen> createState() => _ChatGroupsScreenState();
}

class _ChatGroupsScreenState extends State<ChatGroupsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<ChatGroup> _groups = [
    ChatGroup(
      id: '1',
      name: 'AI/ML Discussion',
      domain: 'Technology',
      memberCount: 24,
      lastMessage: 'Hey everyone! Check out this new TensorFlow update',
      lastMessageTime: DateTime.now().subtract(const Duration(minutes: 5)),
      isOnline: true,
      domainColor: Colors.blue,
    ),
    ChatGroup(
      id: '2',
      name: 'Business Strategy',
      domain: 'Business',
      memberCount: 18,
      lastMessage: 'Great insights on market analysis',
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 2)),
      isOnline: false,
      domainColor: Colors.green,
    ),
    ChatGroup(
      id: '3',
      name: 'Design & UX',
      domain: 'Design',
      memberCount: 15,
      lastMessage: 'New Figma templates are amazing!',
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 1)),
      isOnline: true,
      domainColor: Colors.purple,
    ),
    ChatGroup(
      id: '4',
      name: 'Data Science',
      domain: 'Technology',
      memberCount: 32,
      lastMessage: 'Python vs R for data analysis?',
      lastMessageTime: DateTime.now().subtract(const Duration(minutes: 30)),
      isOnline: true,
      domainColor: Colors.orange,
    ),
    ChatGroup(
      id: '5',
      name: 'Marketing & Growth',
      domain: 'Marketing',
      memberCount: 12,
      lastMessage: 'Social media trends for 2024',
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 3)),
      isOnline: false,
      domainColor: Colors.pink,
    ),
  ];

  final List<String> _domains = ['All', 'Technology', 'Business', 'Design', 'Marketing'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _domains.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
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
              _buildHeader(),
              _buildSearchBar(),
              _buildDomainTabs(),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: _domains.map((domain) => _buildGroupsList(domain)).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showCreateGroupDialog,
        backgroundColor: AppTheme.primaryPurple,
        child: const Icon(Icons.add, color: Colors.white),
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
              icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Chat Groups',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Connect with domain experts',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: const Icon(
                Icons.chat_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return FadeInDown(
      delay: const Duration(milliseconds: 100),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: TextField(
            controller: _searchController,
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: false,
              hintText: 'Search groups...',
              hintStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
              prefixIcon: Icon(
                Icons.search_rounded,
                color: Colors.white.withOpacity(0.6),
              ),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _searchQuery = '';
                        });
                      },
                      icon: Icon(
                        Icons.clear_rounded,
                        color: Colors.white.withOpacity(0.6),
                      ),
                    )
                  : null,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDomainTabs() {
    return FadeInDown(
      delay: const Duration(milliseconds: 200),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 16.h),
        child: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white.withOpacity(0.6),
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          tabs: _domains.map((domain) => Tab(text: domain)).toList(),
        ),
      ),
    );
  }

  Widget _buildGroupsList(String domain) {
    final filteredGroups = _groups.where((group) {
      final matchesDomain = domain == 'All' || group.domain == domain;
      final matchesSearch = _searchQuery.isEmpty ||
          group.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          group.domain.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesDomain && matchesSearch;
    }).toList();

    if (filteredGroups.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.chat_bubble_outline_rounded,
              size: 64.w,
              color: Colors.white.withOpacity(0.5),
            ),
            SizedBox(height: 16.h),
            Text(
              'No groups found',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.white.withOpacity(0.7),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Create a new group to get started',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white.withOpacity(0.5),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      itemCount: filteredGroups.length,
      itemBuilder: (context, index) {
        return FadeInUp(
          delay: Duration(milliseconds: 100 * index),
          child: _buildGroupCard(filteredGroups[index]),
        );
      },
    );
  }

  Widget _buildGroupCard(ChatGroup group) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      child: GlassCard(
        backgroundColor: Colors.white.withOpacity(0.1),
        child: ListTile(
          contentPadding: EdgeInsets.all(16.w),
          leading: Container(
            width: 50.w,
            height: 50.w,
            decoration: BoxDecoration(
              color: group.domainColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: group.domainColor.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.group_rounded,
                  color: group.domainColor,
                  size: 20.w,
                ),
                SizedBox(height: 2.h),
                Text(
                  group.memberCount.toString(),
                  style: TextStyle(
                    color: group.domainColor,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          title: Row(
            children: [
              Expanded(
                child: Text(
                  group.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (group.isOnline)
                Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 4.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: group.domainColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  group.domain,
                  style: TextStyle(
                    color: group.domainColor,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                group.lastMessage,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white.withOpacity(0.7),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4.h),
              Text(
                _formatTime(group.lastMessageTime),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 10.sp,
                ),
              ),
            ],
          ),
          onTap: () {
            // TODO: Navigate to chat screen
            _showSnackBar('Opening ${group.name}...');
          },
        ),
      ),
    );
  }

  void _showCreateGroupDialog() {
    final TextEditingController nameController = TextEditingController();
    String selectedDomain = 'Technology';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: const Text('Create New Group'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Group Name',
                hintText: 'e.g., AI/ML Discussion',
              ),
            ),
            SizedBox(height: 16.h),
            DropdownButtonFormField<String>(
              value: selectedDomain,
              decoration: const InputDecoration(
                labelText: 'Domain',
              ),
              items: _domains.skip(1).map((domain) {
                return DropdownMenuItem(
                  value: domain,
                  child: Text(domain),
                );
              }).toList(),
              onChanged: (value) {
                selectedDomain = value!;
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                setState(() {
                  _groups.add(ChatGroup(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    name: nameController.text,
                    domain: selectedDomain,
                    memberCount: 1,
                    lastMessage: 'Group created!',
                    lastMessageTime: DateTime.now(),
                    isOnline: true,
                    domainColor: _getDomainColor(selectedDomain),
                  ));
                });
                Navigator.pop(context);
                _showSnackBar('Group "${nameController.text}" created successfully!');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryPurple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: const Text('Create', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Color _getDomainColor(String domain) {
    switch (domain) {
      case 'Technology':
        return Colors.blue;
      case 'Business':
        return Colors.green;
      case 'Design':
        return Colors.purple;
      case 'Marketing':
        return Colors.pink;
      default:
        return Colors.grey;
    }
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.success,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

class ChatGroup {
  final String id;
  final String name;
  final String domain;
  final int memberCount;
  final String lastMessage;
  final DateTime lastMessageTime;
  final bool isOnline;
  final Color domainColor;

  ChatGroup({
    required this.id,
    required this.name,
    required this.domain,
    required this.memberCount,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.isOnline,
    required this.domainColor,
  });
}
