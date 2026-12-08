import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NeumorphismCard extends StatefulWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final bool isPressed;
  final Color? backgroundColor;
  final double borderRadius;

  const NeumorphismCard({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.onTap,
    this.isPressed = false,
    this.backgroundColor,
    this.borderRadius = 20,
  });

  @override
  State<NeumorphismCard> createState() => _NeumorphismCardState();
}

class _NeumorphismCardState extends State<NeumorphismCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    if (widget.onTap != null) {
      setState(() => _isPressed = true);
      _animationController.forward();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    if (widget.onTap != null) {
      setState(() => _isPressed = false);
      _animationController.reverse();
      widget.onTap!();
    }
  }

  void _handleTapCancel() {
    if (widget.onTap != null) {
      setState(() => _isPressed = false);
      _animationController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = widget.backgroundColor ?? 
        (isDark ? const Color(0xFF2D2D3A) : const Color(0xFFF0F0F3));
    
    final shadowColor = isDark 
        ? const Color(0xFF1A1A1A) 
        : const Color(0xFFA8A8A8);

    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: GestureDetector(
            onTapDown: _handleTapDown,
            onTapUp: _handleTapUp,
            onTapCancel: _handleTapCancel,
            child: Container(
              width: widget.width,
              height: widget.height,
              margin: widget.margin,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(widget.borderRadius.r),
                boxShadow: [
                  // Outer shadow (bottom-right)
                  BoxShadow(
                    color: shadowColor.withOpacity(0.25),
                    offset: const Offset(8, 8),
                    blurRadius: 16,
                    spreadRadius: 0,
                  ),
                  // Outer shadow (top-left)
                  BoxShadow(
                    color: Colors.white.withOpacity(isDark ? 0.05 : 0.8),
                    offset: const Offset(-8, -8),
                    blurRadius: 16,
                    spreadRadius: 0,
                  ),
                  // Inner shadow (subtle)
                  if (_isPressed || widget.isPressed)
                    BoxShadow(
                      color: shadowColor.withOpacity(0.15),
                      offset: const Offset(4, 4),
                      blurRadius: 8,
                      spreadRadius: -2,
                    ),
                ],
              ),
              child: Padding(
                padding: widget.padding ?? EdgeInsets.all(20.w),
                child: widget.child,
              ),
            ),
          ),
        );
      },
    );
  }
}
