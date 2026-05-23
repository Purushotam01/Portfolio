import 'package:flutter/material.dart';
import '../widgets/glass_card.dart';
import '../widgets/neon_button.dart';
import '../models/site_data.dart';
import '../theme/theme.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onContact;
  final VoidCallback onProjects;

  const HomePage({Key? key, required this.onContact, required this.onProjects}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );
    
    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Interval(0.0, 0.8, curve: Curves.easeOutCubic),
      ),
    );
    
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 800;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: isMobile ? 30 : 60, horizontal: isMobile ? 16 : 60),
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: isMobile
              ? _buildMobileLayout()
              : _buildDesktopLayout(),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left: Text content
          Expanded(
            flex: 6,
          child: _buildContentSection(),
        ),
        SizedBox(width: 40),
        // Right: Image
        Expanded(
          flex: 4,
          child: _buildImageSection(false),
        ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
              children: [
        _buildImageSection(true),
        SizedBox(height: 30),
        _buildContentSection(),
      ],
    );
  }

  Widget _buildContentSection() {
    return GlassCard(
      padding: EdgeInsets.all(32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
          // Greeting
          Text(
            "Hello, I'm",
            style: TextStyle(
              fontSize: 18,
              color: Colors.white.withOpacity(0.6),
              letterSpacing: 2,
            ),
          ),
                      SizedBox(height: 12),
          
          // Name with gradient
          ShaderMask(
            shaderCallback: (bounds) => accentGradient.createShader(bounds),
            child: Text(
              siteData.name,
              style: highlightedTitleStyle.copyWith(
                color: Colors.white,
                fontSize: 42,
              ),
            ),
          ),
          
                      SizedBox(height: 16),
          
          // Title
          Text(
            siteData.title,
            style: mutedSubtitleStyle.copyWith(
              fontSize: 20,
              color: neonCyan.withOpacity(0.9),
            ),
          ),
          
          SizedBox(height: 24),
          
          // Intro
          Text(
            siteData.shortIntro,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withOpacity(0.8),
              height: 1.6,
              letterSpacing: 0.3,
            ),
          ),
          
          SizedBox(height: 32),
          
          // Buttons
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              NeonButton(
                text: "Download CV",
                onTap: () {
                            // implement download or link
                },
              ),
              NeonButton(
                text: "Contact Me",
                onTap: widget.onContact,
              ),
                        ],
          ),
                    ],
                  ),
    );
  }

  Widget _buildImageSection(bool isMobile) {
    final imgSize = isMobile ? 200.0 : 380.0;
    final cardRadius = isMobile ? 100.0 : 190.0;
    
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 1000),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
            child: GlassCard(
            radius: cardRadius,
            padding: EdgeInsets.all(6),
                    child: Container(
                      width: imgSize,
                      height: imgSize,
                      decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: accentGradient,
                boxShadow: [
                  BoxShadow(
                    color: neonCyan.withOpacity(0.3),
                    blurRadius: 30,
                    spreadRadius: 5,
                        ),
                ],
              ),
              child: ClipOval(
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withOpacity(0.3),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/purushotam.png',
                      fit: BoxFit.cover,
                      ),
                    ),
                  ),
              ),
            ),
            ),
        );
      },
    );
  }
}
