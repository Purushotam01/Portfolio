import 'package:flutter/material.dart';
import '../widgets/glass_card.dart';
import '../theme/theme.dart';

class ExperiencePage extends StatefulWidget {
  const ExperiencePage({Key? key}) : super(key: key);

  @override
  State<ExperiencePage> createState() => _ExperiencePageState();
}

class _ExperiencePageState extends State<ExperiencePage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  final List<Map<String, dynamic>> experiences = [
    {
      'company': 'Bilvaleaf Private Limited',
      'role': 'Flutter Developer',
      'when': 'Oct 2023 - Present',
      'bullets': [
        'Built real-time voice chat application with WebRTC and Firebase',
        'Implemented text chat, media sharing and notification flows',
        'Optimized app performance and user experience',
        'Collaborated with cross-functional teams on feature development',
      ],
    },
    {
      'company': 'Stacknize Solution LLP',
      'role': 'Flutter Developer Trainee',
      'when': 'Jul 2023 - Oct 2023',
      'bullets': [
        'Built music apps and WebGL game integration',
        'Worked on payment integrations and optimizations',
        'Learned best practices in Flutter development',
        'Contributed to multiple client projects',
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 800;

    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 20 : 40),
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Experience",
              style: sectionTitleStyle,
            ),
            SizedBox(height: 8),
            Text(
              "My professional journey and achievements",
              style: TextStyle(
                color: Colors.white.withOpacity(0.6),
                fontSize: 16,
              ),
            ),
            SizedBox(height: 30),
            ...experiences.asMap().entries.map((entry) {
              final index = entry.key;
              final exp = entry.value;
              return TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: Duration(milliseconds: 400 + (index * 150)),
                curve: Curves.easeOut,
                builder: (context, value, child) {
                  return Transform.translate(
                    offset: Offset(0, 20 * (1 - value)),
                    child: Opacity(
                      opacity: value,
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 20),
                        child: _jobCard(
                          exp['company'] as String,
                          exp['role'] as String,
                          exp['when'] as String,
                          exp['bullets'] as List<String>,
                        ),
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _jobCard(String company, String role, String when, List<String> bullets) {
    return GlassCard(
      padding: EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: accentGradient,
                ),
                child: Icon(
                  Icons.work_outline,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      company,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: neonCyan,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      role,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: neonPurple.withOpacity(0.2),
                  border: Border.all(
                    color: neonPurple.withOpacity(0.4),
                    width: 1,
                  ),
                ),
                child: Text(
                  when,
                  style: TextStyle(
                    color: neonPurple,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Divider(
            color: Colors.white.withOpacity(0.1),
            thickness: 1,
          ),
          SizedBox(height: 16),
          ...bullets.map((b) => Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: 6, right: 12),
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: neonCyan,
                        boxShadow: [
                          BoxShadow(
                            color: neonCyan.withOpacity(0.5),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Text(
                        b,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 15,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
