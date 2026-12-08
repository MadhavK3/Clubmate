import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_club_hub/theme/app_theme.dart';

class RadialSpeedDial extends StatefulWidget {
  final List<SpeedDialAction> actions;
  final Color backgroundColor;
  final Color foregroundColor;
  final IconData mainIcon;
  final double size;

  const RadialSpeedDial({
    super.key,
    required this.actions,
    this.backgroundColor = AppTheme.primaryPurple,
    this.foregroundColor = Colors.white,
    this.mainIcon = Icons.add_rounded,
    this.size = 56.0,
  });

  @override
  State<RadialSpeedDial> createState() => _RadialSpeedDialState();
}

class _RadialSpeedDialState extends State<RadialSpeedDial>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 0.125,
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

  void _toggle() {
    setState(() {
      _isOpen = !_isOpen;
      if (_isOpen) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        // Action buttons
        ...widget.actions.asMap().entries.map((entry) {
          final index = entry.key;
          final action = entry.value;
          final angle = (index * 60.0) * (3.14159 / 180); // Convert to radians
          final radius = 80.0;

          return AnimatedBuilder(
            animation: _scaleAnimation,
            builder: (context, child) {
              final scale = _scaleAnimation.value;
              final x = radius * scale * -1 * cos(angle);
              final y = radius * scale * -1 * sin(angle);

              return Transform.translate(
                offset: Offset(x, y),
                child: Transform.scale(
                  scale: scale,
                  child: Container(
                    width: 48.w,
                    height: 48.h,
                    decoration: BoxDecoration(
                      color: action.backgroundColor,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: action.backgroundColor.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(24.r),
                        onTap: () {
                          _toggle();
                          action.onPressed();
                        },
                        child: Icon(
                          action.icon,
                          color: Colors.white,
                          size: 24.w,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        }).toList(),

        // Main FAB
        AnimatedBuilder(
          animation: _rotationAnimation,
          builder: (context, child) {
            return Transform.rotate(
              angle: _rotationAnimation.value * 2 * 3.14159,
              child: Container(
                width: widget.size.w,
                height: widget.size.h,
                decoration: BoxDecoration(
                  color: widget.backgroundColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: widget.backgroundColor.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(widget.size / 2),
                    onTap: _toggle,
                    child: Icon(
                      _isOpen ? Icons.close_rounded : widget.mainIcon,
                      color: widget.foregroundColor,
                      size: 28.w,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class SpeedDialAction {
  final IconData icon;
  final VoidCallback onPressed;
  final Color backgroundColor;

  SpeedDialAction({
    required this.icon,
    required this.onPressed,
    this.backgroundColor = AppTheme.primaryPurple,
  });
}