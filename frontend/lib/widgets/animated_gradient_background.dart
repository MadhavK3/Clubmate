import 'package:flutter/material.dart';
import 'dart:math' as math;

class AnimatedGradientBackground extends StatefulWidget {
  final Widget child;
  final List<Color> colors;
  final Duration duration;
  final bool enableAnimation;

  const AnimatedGradientBackground({
    super.key,
    required this.child,
    required this.colors,
    this.duration = const Duration(seconds: 3),
    this.enableAnimation = true,
  });

  @override
  State<AnimatedGradientBackground> createState() => _AnimatedGradientBackgroundState();
}

class _AnimatedGradientBackgroundState extends State<AnimatedGradientBackground>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    
    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    if (widget.enableAnimation) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(
                -1.0 + math.sin(_animation.value * 2 * math.pi) * 0.1,
                -1.0 + math.cos(_animation.value * 2 * math.pi) * 0.1,
              ),
              end: Alignment(
                1.0 + math.cos(_animation.value * 2 * math.pi) * 0.1,
                1.0 + math.sin(_animation.value * 2 * math.pi) * 0.1,
              ),
              colors: widget.colors,
              stops: widget.colors.asMap().entries.map((entry) {
                int index = entry.key;
                int total = widget.colors.length;
                double baseStop = index / (total - 1);
                double animationOffset = math.sin(_animation.value * math.pi + index) * 0.05;
                return (baseStop + animationOffset).clamp(0.0, 1.0);
              }).toList(),
            ),
          ),
          child: Stack(
            children: [
              // Floating particles effect
              ...List.generate(8, (index) {
                return Positioned(
                  left: (math.sin(_animation.value * 2 * math.pi + index) * 0.5 + 0.5) * MediaQuery.of(context).size.width,
                  top: (math.cos(_animation.value * 2 * math.pi + index) * 0.5 + 0.5) * MediaQuery.of(context).size.height,
                  child: Opacity(
                    opacity: 0.1 + math.sin(_animation.value * 4 * math.pi + index) * 0.05,
                    child: Container(
                      width: 20 + math.sin(_animation.value * math.pi + index) * 10,
                      height: 20 + math.sin(_animation.value * math.pi + index) * 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.colors[index % widget.colors.length],
                        boxShadow: [
                          BoxShadow(
                            color: widget.colors[index % widget.colors.length].withOpacity(0.3),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              // Main content
              widget.child,
            ],
          ),
        );
      },
    );
  }
}