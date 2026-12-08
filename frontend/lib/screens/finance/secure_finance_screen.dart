import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/screens/dashboard/finances_tab.dart';

class SecureFinanceScreen extends StatefulWidget {
  const SecureFinanceScreen({super.key});

  @override
  State<SecureFinanceScreen> createState() => _SecureFinanceScreenState();
}

class _SecureFinanceScreenState extends State<SecureFinanceScreen>
    with TickerProviderStateMixin {
  late AnimationController _unlockController;
  late Animation<double> _unlockAnimation;
  final TextEditingController _accessCodeController = TextEditingController();
  bool _isUnlocked = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _unlockController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _unlockAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _unlockController,
      curve: Curves.easeOutBack,
    ));
  }

  @override
  void dispose() {
    _unlockController.dispose();
    _accessCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.primaryPurple,
              AppTheme.primaryBlue,
              AppTheme.primaryPink,
            ],
          ),
        ),
        child: SafeArea(
          child: _isUnlocked ? _buildUnlockedContent() : _buildLockedContent(),
        ),
      ),
    );
  }

  Widget _buildLockedContent() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Lock Icon
          Container(
            width: 120.w,
            height: 120.h,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Icon(
              Icons.lock_rounded,
              color: Colors.white,
              size: 60.sp,
            ),
          ),
          
          SizedBox(height: 40.h),
          
          // Title
          Text(
            "Secure Finance Access",
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          
          SizedBox(height: 16.h),
          
          // Description
          Text(
            "Enter the access code to view financial information",
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.white.withOpacity(0.8),
            ),
            textAlign: TextAlign.center,
          ),
          
          SizedBox(height: 40.h),
          
          // Access Code Input
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: TextField(
              controller: _accessCodeController,
              obscureText: true,
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                hintText: "Enter access code",
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
                prefixIcon: Icon(
                  Icons.security_rounded,
                  color: Colors.white.withOpacity(0.6),
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 16.h,
                ),
              ),
            ),
          ),
          
          SizedBox(height: 30.h),
          
          // Verify Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _verifyAccessCode,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppTheme.primaryPurple,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: _isLoading
                  ? SizedBox(
                      height: 20.h,
                      width: 20.w,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppTheme.primaryPurple,
                        ),
                      ),
                    )
                  : Text(
                      "Verify Access",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUnlockedContent() {
    return AnimatedBuilder(
      animation: _unlockAnimation,
      child: Column(
        children: [
          // Success Header
          Container(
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
                  child: Text(
                    "Finance Dashboard",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Container(
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: AppTheme.success.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.verified_rounded,
                    color: AppTheme.success,
                    size: 20.sp,
                  ),
                ),
              ],
            ),
          ),
          
          // Finance Content
          Expanded(
            child: FinancesTab(),
          ),
        ],
      ),
      builder: (context, child) {
        return Transform.scale(
          scale: 0.8 + (_unlockAnimation.value * 0.2),
          child: Opacity(
            opacity: _unlockAnimation.value,
            child: child,
          ),
        );
      },
    );
  }

  Future<void> _verifyAccessCode() async {
    if (_accessCodeController.text.isEmpty) {
      _showSnackBar("Please enter an access code", isError: true);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // Mock verification - replace with actual backend call
    if (_accessCodeController.text == "1234") {
      setState(() {
        _isUnlocked = true;
        _isLoading = false;
      });
      _unlockController.forward();
      _showSnackBar("Access granted successfully!");
    } else {
      setState(() {
        _isLoading = false;
      });
      _showSnackBar("Invalid access code", isError: true);
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppTheme.error : AppTheme.success,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}