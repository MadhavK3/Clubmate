import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/screens/auth/login_screen.dart';
import 'package:smart_club_hub/widgets/gradient_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _animationController;
  int _currentPage = 0;

  final List<OnboardingData> _onboardingData = [
    OnboardingData(
      title: "Smart Collaboration",
      subtitle: "Connect, collaborate, and create amazing experiences together",
      description: "Bring your club members together with intelligent tools that enhance communication and productivity.",
      lottieAsset: "assets/lottie/collaboration.json",
      gradient: const LinearGradient(
        colors: [AppTheme.primaryPurple, AppTheme.primaryBlue],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    OnboardingData(
      title: "AI-Powered Insights",
      subtitle: "Make data-driven decisions with intelligent analytics",
      description: "Get personalized recommendations, smart event planning, and real-time insights to grow your club.",
      lottieAsset: "assets/lottie/ai_analytics.json",
      gradient: const LinearGradient(
        colors: [AppTheme.primaryBlue, AppTheme.primaryPink],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    OnboardingData(
      title: "Gamified Engagement",
      subtitle: "Level up your club experience with achievements and rewards",
      description: "Motivate members with XP points, badges, leaderboards, and exciting challenges.",
      lottieAsset: "assets/lottie/gamification.json",
      gradient: const LinearGradient(
        colors: [AppTheme.primaryPink, AppTheme.secondaryPurple],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    OnboardingData(
      title: "Real-time Analytics",
      subtitle: "Track progress and measure impact with beautiful dashboards",
      description: "Visualize your club's growth, engagement metrics, and success stories with stunning charts.",
      lottieAsset: "assets/lottie/analytics.json",
      gradient: const LinearGradient(
        colors: [AppTheme.secondaryPurple, AppTheme.secondaryBlue],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _animationController.repeat();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _navigateToLogin();
    }
  }

  void _navigateToLogin() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const LoginScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: _onboardingData[_currentPage].gradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Skip Button
              Padding(
                padding: EdgeInsets.all(20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(width: 60),
                    Text(
                      "Smart Club Hub",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    FadeInRight(
                      child: TextButton(
                        onPressed: _navigateToLogin,
                        child: Text(
                          "Skip",
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // PageView
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemCount: _onboardingData.length,
                  itemBuilder: (context, index) {
                    return _buildOnboardingPage(_onboardingData[index]);
                  },
                ),
              ),
              
              // Page Indicator and Navigation
              Padding(
                padding: EdgeInsets.all(30.w),
                child: Column(
                  children: [
                    // Page Indicators
                    FadeInUp(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _onboardingData.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: EdgeInsets.symmetric(horizontal: 4.w),
                            width: _currentPage == index ? 24.w : 8.w,
                            height: 8.h,
                            decoration: BoxDecoration(
                              color: _currentPage == index
                                  ? Colors.white
                                  : Colors.white.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                          ),
                        ),
                      ),
                    ),
                    
                    SizedBox(height: 40.h),
                    
                    // Get Started Button
                    FadeInUp(
                      delay: const Duration(milliseconds: 200),
                      child: GradientButton(
                        onPressed: _nextPage,
                        text: _currentPage == _onboardingData.length - 1
                            ? "Get Started"
                            : "Next",
                        width: double.infinity,
                        height: 56.h,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOnboardingPage(OnboardingData data) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 16.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          // Lottie Animation
          FadeInDown(
            duration: const Duration(milliseconds: 800),
            child: Container(
              width: 300.w,
              height: 300.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: Container(
                  color: Colors.white.withOpacity(0.1),
                  child: Center(
                    child: Icon(
                      _getIconForPage(data.title),
                      size: 120.w,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          SizedBox(height: 60.h),
          
          // Title
          FadeInUp(
            delay: const Duration(milliseconds: 300),
            child: Text(
              data.title,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          SizedBox(height: 16.h),
          
          // Subtitle
          FadeInUp(
            delay: const Duration(milliseconds: 400),
            child: Text(
              data.subtitle,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white.withOpacity(0.9),
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          SizedBox(height: 24.h),
          
          // Description
          FadeInUp(
            delay: const Duration(milliseconds: 500),
            child: Text(
              data.description,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.white.withOpacity(0.8),
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForPage(String title) {
    switch (title) {
      case "Smart Collaboration":
        return Icons.people_alt_rounded;
      case "AI-Powered Insights":
        return Icons.psychology_rounded;
      case "Gamified Engagement":
        return Icons.emoji_events_rounded;
      case "Real-time Analytics":
        return Icons.analytics_rounded;
      default:
        return Icons.star_rounded;
    }
  }
}

class OnboardingData {
  final String title;
  final String subtitle;
  final String description;
  final String lottieAsset;
  final LinearGradient gradient;

  OnboardingData({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.lottieAsset,
    required this.gradient,
  });
}
