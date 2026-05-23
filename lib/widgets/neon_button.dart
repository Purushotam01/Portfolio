import 'package:flutter/material.dart';
import '../theme/theme.dart';

class NeonButton extends StatefulWidget {
  final String text;
  final VoidCallback onTap;
  final EdgeInsets padding;

  const NeonButton({
    Key? key,
    required this.text,
    required this.onTap,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
  }) : super(key: key);

  @override
  State<NeonButton> createState() => _NeonButtonState();
}

class _NeonButtonState extends State<NeonButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _glowAnimation = Tween<double>(begin: 0.3, end: 0.6).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        _controller.forward();
      },
      onExit: (_) {
        _controller.reverse();
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
      child: Container(
                padding: widget.padding,
        decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
          gradient: LinearGradient(
                    colors: [
                      neonCyan.withOpacity(0.1 + (_glowAnimation.value * 0.1)),
                      neonPurple.withOpacity(0.1 + (_glowAnimation.value * 0.1)),
                    ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
                  border: Border.all(
                    color: neonCyan.withOpacity(0.4 + (_glowAnimation.value * 0.3)),
                    width: 1.5,
                  ),
          boxShadow: [
                    BoxShadow(
                      color: neonCyan.withOpacity(0.2 + (_glowAnimation.value * 0.3)),
                      blurRadius: 20 + (_glowAnimation.value * 15),
                      spreadRadius: 0,
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
          ],
        ),
                child: Text(
                  widget.text,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
