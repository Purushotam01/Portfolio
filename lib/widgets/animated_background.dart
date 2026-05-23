import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/theme.dart';

class AnimatedBackground extends StatefulWidget {
  @override
  _AnimatedBackgroundState createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late AnimationController _gradientController;
  late AnimationController _particleController;
  final List<Particle> _particles = [];

  @override
  void initState() {
    super.initState();
    
    // Gradient animation
    _gradientController = AnimationController(
      duration: Duration(seconds: 10),
      vsync: this,
    )..repeat();
    
    // Particle animation
    _particleController = AnimationController(
      duration: Duration(seconds: 20),
      vsync: this,
    )..repeat();
    
    // Initialize particles
    final random = math.Random();
    for (int i = 0; i < 15; i++) {
      _particles.add(Particle(
        x: random.nextDouble(),
        y: random.nextDouble(),
        size: random.nextDouble() * 3 + 1,
        speed: random.nextDouble() * 0.5 + 0.2,
        color: [
          neonCyan,
          neonPurple,
          neonPink,
        ][random.nextInt(3)],
      ));
    }
  }

  @override
  void dispose() {
    _gradientController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    
    return AnimatedBuilder(
      animation: Listenable.merge([_gradientController, _particleController]),
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.lerp(darkBgStart, darkBgEnd, 
                  (math.sin(_gradientController.value * 2 * math.pi) + 1) / 2)!,
                Color.lerp(darkBgEnd, Color(0xFF16213E),
                  (math.sin(_gradientController.value * 2 * math.pi) + 1) / 2)!,
                Color.lerp(Color(0xFF16213E), darkBgStart,
                  (math.sin(_gradientController.value * 2 * math.pi) + 1) / 2)!,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: CustomPaint(
            painter: ParticlePainter(
              particles: _particles,
              animationValue: _particleController.value,
            ),
            size: size,
          ),
        );
      },
    );
  }
}

class Particle {
  double x;
  double y;
  double size;
  double speed;
  Color color;
  double angle;

  Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.color,
  }) : angle = math.Random().nextDouble() * 2 * math.pi;
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;
  final double animationValue;

  ParticlePainter({
    required this.particles,
    required this.animationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      // Update particle position
      particle.x += math.cos(particle.angle) * particle.speed * 0.01;
      particle.y += math.sin(particle.angle) * particle.speed * 0.01;
      
      // Wrap around edges
      if (particle.x < 0) particle.x = 1;
      if (particle.x > 1) particle.x = 0;
      if (particle.y < 0) particle.y = 1;
      if (particle.y > 1) particle.y = 0;
      
      // Draw particle with glow
      final paint = Paint()
        ..color = particle.color.withOpacity(0.3)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, particle.size * 2);
      
      canvas.drawCircle(
        Offset(particle.x * size.width, particle.y * size.height),
        particle.size,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

