import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/animated_gradient_background.dart';
import 'package:smart_club_hub/widgets/neumorphism_card.dart';

class AIGrowthAdvisorScreen extends StatefulWidget {
  const AIGrowthAdvisorScreen({super.key});

  @override
  State<AIGrowthAdvisorScreen> createState() => _AIGrowthAdvisorScreenState();
}

class _AIGrowthAdvisorScreenState extends State<AIGrowthAdvisorScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _typingController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _typingAnimation;
  
  bool _isGenerating = false;
  final List<ChatMessage> _messages = [];
  final TextEditingController _messageController = TextEditingController();

  final List<Map<String, dynamic>> _quickTips = [
    {
      "title": "Collaboration Boost",
      "tip": "Host collaboration events with XYZ Club for higher reach and engagement.",
      "icon": Icons.handshake_rounded,
      "color": AppTheme.primaryBlue,
      "action": "Plan Collaboration Event",
    },
    {
      "title": "Reward System",
      "tip": "Reward top 3 contributors to boost engagement and motivation.",
      "icon": Icons.emoji_events_rounded,
      "color": AppTheme.primaryPink,
      "action": "Set Up Rewards",
    },
    {
      "title": "Skill Development",
      "tip": "Organize workshops on trending technologies to attract new members.",
      "icon": Icons.school_rounded,
      "color": AppTheme.primaryPurple,
      "action": "Plan Workshop",
    },
    {
      "title": "Alumni Network",
      "tip": "Connect with successful alumni for mentorship and industry insights.",
      "icon": Icons.people_rounded,
      "color": AppTheme.secondaryBlue,
      "action": "Reach Out to Alumni",
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _typingController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    
    _typingAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _typingController,
      curve: Curves.easeInOut,
    ));
    
    _animationController.forward();
    _initializeChat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _typingController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _initializeChat() {
    _messages.add(ChatMessage(
      text: "Hello! I'm your AI Club Growth Advisor. I'm here to help you grow your club and increase member engagement. What would you like to know?",
      isBot: true,
      timestamp: DateTime.now(),
    ));
  }

  void _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;
    
    final userMessage = _messageController.text.trim();
    _messageController.clear();
    
    setState(() {
      _messages.add(ChatMessage(
        text: userMessage,
        isBot: false,
        timestamp: DateTime.now(),
      ));
      _isGenerating = true;
    });
    
    // Simulate AI thinking
    await Future.delayed(const Duration(milliseconds: 2000));
    
    // Generate AI response based on user input
    String aiResponse = _generateAIResponse(userMessage);
    
    setState(() {
      _messages.add(ChatMessage(
        text: aiResponse,
        isBot: true,
        timestamp: DateTime.now(),
      ));
      _isGenerating = false;
    });
  }

  String _generateAIResponse(String userInput) {
    final input = userInput.toLowerCase();
    
    if (input.contains('engagement') || input.contains('participation')) {
      return "Based on your club's data, I recommend:\n\n1. Host evening events (higher turnout)\n2. Create smaller, focused workshops\n3. Implement a points-based reward system\n4. Send personalized event reminders\n\nWould you like me to help you plan any of these strategies?";
    } else if (input.contains('members') || input.contains('recruitment')) {
      return "To attract new members, consider:\n\n1. Partner with other clubs for joint events\n2. Create beginner-friendly workshops\n3. Showcase success stories of current members\n4. Use social media to highlight club activities\n5. Offer mentorship programs\n\nWhich approach interests you most?";
    } else if (input.contains('events') || input.contains('planning')) {
      return "For successful event planning:\n\n1. Survey members for topic preferences\n2. Choose optimal timing (avoid exam periods)\n3. Prepare backup plans for technical issues\n4. Follow up with attendees for feedback\n5. Document lessons learned for future events\n\nWhat type of event are you planning?";
    } else if (input.contains('budget') || input.contains('finance')) {
      return "Smart budget management tips:\n\n1. Track all expenses in real-time\n2. Set aside 20% for unexpected costs\n3. Seek sponsorships from local businesses\n4. Use free resources when possible\n5. Plan events with varying budget requirements\n\nWould you like help with budget planning for a specific event?";
    } else {
      return "That's an interesting question! Based on my analysis of successful clubs, I suggest focusing on:\n\n1. Clear communication with members\n2. Regular feedback collection\n3. Diverse event offerings\n4. Strong leadership structure\n5. Community building activities\n\nIs there a specific area you'd like to explore further?";
    }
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
                            // Quick Tips
                            _buildQuickTips(),
                            
                            SizedBox(height: 20.h),
                            
                            // Chat Interface
                            _buildChatInterface(),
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
                  "AI Growth Advisor",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Get personalized growth strategies",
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

  Widget _buildQuickTips() {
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
                    Icons.lightbulb_rounded,
                    color: Colors.white,
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    "Quick Growth Tips",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            ..._quickTips.map((tip) {
              return Container(
                margin: EdgeInsets.only(bottom: 12.h),
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: tip["color"].withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: tip["color"].withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      tip["icon"],
                      color: tip["color"],
                      size: 24.sp,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tip["title"],
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: tip["color"],
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            tip["tip"],
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey[600],
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("${tip["action"]} - Coming Soon!")),
                        );
                      },
                      child: Text(
                        "Try",
                        style: TextStyle(
                          color: tip["color"],
                          fontWeight: FontWeight.bold,
                        ),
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

  Widget _buildChatInterface() {
    return FadeInUp(
      delay: const Duration(milliseconds: 200),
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
                    Icons.chat_rounded,
                    color: Colors.white,
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    "Chat with AI Advisor",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            
            // Chat Messages
            Container(
              height: 300.h,
              child: ListView.builder(
                itemCount: _messages.length + (_isGenerating ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index < _messages.length) {
                    return _buildChatMessage(_messages[index]);
                  } else {
                    return _buildTypingIndicator();
                  }
                },
              ),
            ),
            
            SizedBox(height: 16.h),
            
            // Message Input
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: "Ask about club growth strategies...",
                      hintStyle: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 14.sp,
                      ),
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25.r),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 12.h,
                      ),
                    ),
                    maxLines: null,
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                SizedBox(width: 12.w),
                Container(
                  width: 48.w,
                  height: 48.h,
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: _isGenerating ? null : _sendMessage,
                    icon: _isGenerating
                        ? SizedBox(
                            width: 20.w,
                            height: 20.h,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Icon(
                            Icons.send_rounded,
                            color: Colors.white,
                            size: 20.sp,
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

  Widget _buildChatMessage(ChatMessage message) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      child: Row(
        mainAxisAlignment: message.isBot ? MainAxisAlignment.start : MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (message.isBot) ...[
            Container(
              width: 32.w,
              height: 32.h,
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.psychology_rounded,
                color: Colors.white,
                size: 16.sp,
              ),
            ),
            SizedBox(width: 8.w),
          ],
          Flexible(
            child: Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: message.isBot ? Colors.grey[100] : AppTheme.primaryBlue,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Text(
                message.text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: message.isBot ? Colors.black87 : Colors.white,
                  height: 1.4,
                ),
              ),
            ),
          ),
          if (!message.isBot) ...[
            SizedBox(width: 8.w),
            Container(
              width: 32.w,
              height: 32.h,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.person_rounded,
                color: Colors.grey[600],
                size: 16.sp,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return AnimatedBuilder(
      animation: _typingAnimation,
      builder: (context, child) {
        return Container(
          margin: EdgeInsets.only(bottom: 12.h),
          child: Row(
            children: [
              Container(
                width: 32.w,
                height: 32.h,
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.psychology_rounded,
                  color: Colors.white,
                  size: 16.sp,
                ),
              ),
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildTypingDot(0),
                    SizedBox(width: 4.w),
                    _buildTypingDot(1),
                    SizedBox(width: 4.w),
                    _buildTypingDot(2),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTypingDot(int index) {
    return AnimatedBuilder(
      animation: _typingAnimation,
      builder: (context, child) {
        final delay = index * 0.2;
        final animationValue = (_typingAnimation.value - delay).clamp(0.0, 1.0);
        final opacity = (animationValue * 2 - 1).abs();
        
        return Container(
          width: 8.w,
          height: 8.h,
          decoration: BoxDecoration(
            color: Colors.grey[400]?.withOpacity(opacity),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }
}

class ChatMessage {
  final String text;
  final bool isBot;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isBot,
    required this.timestamp,
  });
}
