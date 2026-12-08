import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';

class CommunityWallScreen extends StatefulWidget {
  const CommunityWallScreen({super.key});

  @override
  State<CommunityWallScreen> createState() => _CommunityWallScreenState();
}

class _CommunityWallScreenState extends State<CommunityWallScreen> {
  final List<WallPost> _posts = [
    WallPost(
      id: "1",
      author: "Tech Club",
      authorAvatar: "TC",
      content: "🚀 Exciting news! Our hackathon team won first place at the regional competition! Proud of all participants who showcased amazing AI solutions.",
      imageUrl: "https://via.placeholder.com/400x300",
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      likes: 45,
      comments: 12,
      isLiked: false,
      type: PostType.achievement,
    ),
    WallPost(
      id: "2",
      author: "Design Society",
      authorAvatar: "DS",
      content: "🎨 Join us for our weekly design critique session tomorrow at 3 PM in the Design Lab. Bring your latest projects for feedback!",
      imageUrl: null,
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      likes: 23,
      comments: 8,
      isLiked: true,
      type: PostType.event,
    ),
    WallPost(
      id: "3",
      author: "Sarah Chen",
      authorAvatar: "SC",
      content: "Just completed my internship at Google! The experience was incredible. Thanks to everyone who helped me prepare for the interviews. #grateful",
      imageUrl: "https://via.placeholder.com/400x300",
      timestamp: DateTime.now().subtract(const Duration(hours: 8)),
      likes: 67,
      comments: 19,
      isLiked: false,
      type: PostType.personal,
    ),
    WallPost(
      id: "4",
      author: "Business Club",
      authorAvatar: "BC",
      content: "📊 Our entrepreneurship workshop series is back! Learn from successful startup founders and pitch your ideas. Limited seats available!",
      imageUrl: null,
      timestamp: DateTime.now().subtract(const Duration(hours: 12)),
      likes: 34,
      comments: 15,
      isLiked: false,
      type: PostType.workshop,
    ),
    WallPost(
      id: "5",
      author: "Alex Rodriguez",
      authorAvatar: "AR",
      content: "🎵 Just released my first EP! Check out the link in my bio. Special thanks to the Music Society for all the support and collaboration.",
      imageUrl: "https://via.placeholder.com/400x300",
      timestamp: DateTime.now().subtract(const Duration(hours: 18)),
      likes: 89,
      comments: 24,
      isLiked: true,
      type: PostType.creative,
    ),
  ];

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
              
              // Trending Topics
              _buildTrendingTopics(),
              
              // Posts Feed
              Expanded(
                child: _buildPostsFeed(),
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
            "Community Wall",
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
              Icons.wallpaper_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingTopics() {
    final trendingTopics = [
      {"tag": "#Hackathon2024", "posts": "23 posts"},
      {"tag": "#DesignCritique", "posts": "15 posts"},
      {"tag": "#InternshipSuccess", "posts": "31 posts"},
      {"tag": "#MusicRelease", "posts": "8 posts"},
    ];

    return Container(
      height: 60.h,
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: trendingTopics.length,
        itemBuilder: (context, index) {
          final topic = trendingTopics[index];
          return FadeInLeft(
            delay: Duration(milliseconds: 100 * index),
            child: Container(
              margin: EdgeInsets.only(right: 12.w),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    topic["tag"] as String,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    topic["posts"] as String,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 10.sp,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPostsFeed() {
    return ListView.builder(
      padding: EdgeInsets.all(20.w),
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return FadeInUp(
          delay: Duration(milliseconds: 100 * index),
          child: Padding(
            padding: EdgeInsets.only(bottom: 20.h),
            child: _buildPostCard(post),
          ),
        );
      },
    );
  }

  Widget _buildPostCard(WallPost post) {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Post Header
            Row(
              children: [
                Container(
                  width: 50.w,
                  height: 50.h,
                  decoration: BoxDecoration(
                    gradient: AppTheme.cardGradient,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      post.authorAvatar,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.author,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            _formatTimestamp(post.timestamp),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                            decoration: BoxDecoration(
                              color: _getPostTypeColor(post.type).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Text(
                              _getPostTypeText(post.type),
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: _getPostTypeColor(post.type),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.more_horiz_rounded,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16.h),
            
            // Post Content
            Text(
              post.content,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                height: 1.5,
              ),
            ),
            
            // Post Image
            if (post.imageUrl != null) ...[
              SizedBox(height: 16.h),
              Container(
                width: double.infinity,
                height: 200.h,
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
                    _getPostTypeIcon(post.type),
                    size: 48.w,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ),
            ],
            
            SizedBox(height: 16.h),
            
            // Post Actions
            Row(
              children: [
                GestureDetector(
                  onTap: () => _toggleLike(post),
                  child: Row(
                    children: [
                      Icon(
                        post.isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        color: post.isLiked ? AppTheme.error : Colors.grey,
                        size: 20.w,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        "${post.likes}",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 24.w),
                Row(
                  children: [
                    Icon(
                      Icons.chat_bubble_outline_rounded,
                      color: Colors.grey,
                      size: 20.w,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      "${post.comments}",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Icon(
                  Icons.share_rounded,
                  color: Colors.grey,
                  size: 20.w,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _toggleLike(WallPost post) {
    setState(() {
      final index = _posts.indexWhere((p) => p.id == post.id);
      if (index != -1) {
        _posts[index] = WallPost(
          id: post.id,
          author: post.author,
          authorAvatar: post.authorAvatar,
          content: post.content,
          imageUrl: post.imageUrl,
          timestamp: post.timestamp,
          likes: post.isLiked ? post.likes - 1 : post.likes + 1,
          comments: post.comments,
          isLiked: !post.isLiked,
          type: post.type,
        );
      }
    });
  }

  Color _getPostTypeColor(PostType type) {
    switch (type) {
      case PostType.achievement:
        return AppTheme.warning;
      case PostType.event:
        return AppTheme.primaryPurple;
      case PostType.personal:
        return AppTheme.primaryBlue;
      case PostType.workshop:
        return AppTheme.success;
      case PostType.creative:
        return AppTheme.primaryPink;
    }
  }

  String _getPostTypeText(PostType type) {
    switch (type) {
      case PostType.achievement:
        return "Achievement";
      case PostType.event:
        return "Event";
      case PostType.personal:
        return "Personal";
      case PostType.workshop:
        return "Workshop";
      case PostType.creative:
        return "Creative";
    }
  }

  IconData _getPostTypeIcon(PostType type) {
    switch (type) {
      case PostType.achievement:
        return Icons.emoji_events_rounded;
      case PostType.event:
        return Icons.event_rounded;
      case PostType.personal:
        return Icons.person_rounded;
      case PostType.workshop:
        return Icons.school_rounded;
      case PostType.creative:
        return Icons.palette_rounded;
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inMinutes < 1) {
      return "Just now";
    } else if (difference.inMinutes < 60) {
      return "${difference.inMinutes}m ago";
    } else if (difference.inHours < 24) {
      return "${difference.inHours}h ago";
    } else if (difference.inDays < 7) {
      return "${difference.inDays}d ago";
    } else {
      return "${timestamp.day}/${timestamp.month}/${timestamp.year}";
    }
  }
}

class WallPost {
  final String id;
  final String author;
  final String authorAvatar;
  final String content;
  final String? imageUrl;
  final DateTime timestamp;
  final int likes;
  final int comments;
  final bool isLiked;
  final PostType type;

  WallPost({
    required this.id,
    required this.author,
    required this.authorAvatar,
    required this.content,
    this.imageUrl,
    required this.timestamp,
    required this.likes,
    required this.comments,
    required this.isLiked,
    required this.type,
  });
}

enum PostType {
  achievement,
  event,
  personal,
  workshop,
  creative,
}
