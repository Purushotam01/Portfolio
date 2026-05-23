import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/theme.dart';

class GlassCard extends StatefulWidget {
  final Widget child;
  final double radius;
  final EdgeInsets padding;
  final double blur;
  final Color? borderColor;
  final bool enableHover;
  final double? width;
  final double? height;

  const GlassCard({
    Key? key,
    required this.child,
    this.radius = 20,
    this.padding = const EdgeInsets.all(20),
    this.blur = 15,
    this.borderColor,
    this.enableHover = true,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard> with SingleTickerProviderStateMixin {
  late AnimationController _hoverController;
  late Animation<double> _hoverAnimation;

  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
    _hoverAnimation = CurvedAnimation(
      parent: _hoverController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _hoverController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: widget.enableHover ? (_) {
        _hoverController.forward();
      } : null,
      onExit: widget.enableHover ? (_) {
        _hoverController.reverse();
      } : null,
      child: AnimatedBuilder(
        animation: _hoverAnimation,
        builder: (context, child) {
          final scale = 1.0 + (_hoverAnimation.value * 0.02);
          final glowIntensity = _hoverAnimation.value;
          
          return Transform.scale(
            scale: scale,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(widget.radius),
      child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: widget.blur, sigmaY: widget.blur),
        child: Container(
                  width: widget.width,
                  height: widget.height,
                  padding: widget.padding,
          decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(widget.radius),
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.1 + (glowIntensity * 0.05)),
                        Colors.white.withOpacity(0.05 + (glowIntensity * 0.03)),
                        neonPurple.withOpacity(0.05 + (glowIntensity * 0.05)),
                      ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
                    border: Border.all(
                      color: widget.borderColor ?? 
                        (neonCyan.withOpacity(0.3 + (glowIntensity * 0.2))),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: neonCyan.withOpacity(0.1 + (glowIntensity * 0.2)),
                        blurRadius: 20 + (glowIntensity * 15),
                        spreadRadius: 0,
                        offset: Offset(0, 8),
                      ),
                      BoxShadow(
                        color: neonPurple.withOpacity(0.1 + (glowIntensity * 0.15)),
                        blurRadius: 30 + (glowIntensity * 20),
                        spreadRadius: 0,
                        offset: Offset(0, 12),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 15,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: widget.child,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
