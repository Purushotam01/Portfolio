import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:purushotam_portfolio/theme/theme.dart';
import 'pages/home_page.dart';
import 'pages/projects_page.dart';
import 'pages/experience_page.dart';
import 'pages/contact_page.dart';
import 'widgets/animated_background.dart';

void main() {
  runApp(PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Purushotam Portfolio',
      theme: appTheme(),
      debugShowCheckedModeBanner: false,
      home: MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  @override
  _MainShellState createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> with TickerProviderStateMixin {
  int _index = 0;
  late PageController _pageController;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 400),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _onNavTap(int index) {
    if (_index != index) {
      setState(() {
        _index = index;
      });
      _pageController.animateToPage(
        index,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      _fadeController.reset();
      _fadeController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 800;

    final pages = [
      HomePage(
        onContact: () => _onNavTap(3),
        onProjects: () => _onNavTap(1),
      ),
      ProjectsPage(),
      ExperiencePage(),
      ContactPage(),
    ];

    return Scaffold(
      body: Stack(
        children: [
          // Animated Background
          AnimatedBackground(),

          // Main Content
          Column(
            children: [
              // Top Navigation Bar with Glassmorphism
              _buildNavBar(isMobile),

              // Page content with smooth transitions
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics:
                      NeverScrollableScrollPhysics(), // Disable horizontal swipe, allow vertical scroll
                  onPageChanged: (index) {
                    setState(() {
                      _index = index;
                    });
                    _fadeController.reset();
                    _fadeController.forward();
                  },
                  children: pages
                      .map((page) => FadeTransition(
                            opacity: _fadeAnimation,
                            child: page,
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavBar(bool isMobile) {
    return Container(
      margin: EdgeInsets.all(isMobile ? 12 : 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 28,
              vertical: isMobile ? 12 : 16,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withOpacity(0.1),
                  Colors.white.withOpacity(0.05),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 20,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              children: [
                // Logo/Brand
                Text(
                  "Purushotam",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isMobile ? 16 : 20,
                    color: neonCyan,
                    letterSpacing: 1.2,
                    shadows: [
                      Shadow(
                        color: neonCyan.withOpacity(0.5),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                ),
                Spacer(),

                // Navigation Items
                if (!isMobile) ...[
                  _navItem("Home", 0, isMobile),
                  SizedBox(width: 8),
                  _navItem("Projects", 1, isMobile),
                  SizedBox(width: 8),
                  _navItem("Experience", 2, isMobile),
                  SizedBox(width: 8),
                  _navItem("Contact", 3, isMobile),
                ] else
                  _buildMobileMenu(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMobileMenu() {
    return PopupMenuButton<int>(
      icon: Icon(Icons.menu, color: Colors.white),
      color: Colors.black87,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: neonCyan.withOpacity(0.3)),
      ),
      onSelected: _onNavTap,
      itemBuilder: (context) => [
        _buildMenuItem("Home", 0),
        _buildMenuItem("Projects", 1),
        _buildMenuItem("Experience", 2),
        _buildMenuItem("Contact", 3),
      ],
    );
  }

  PopupMenuItem<int> _buildMenuItem(String label, int index) {
    return PopupMenuItem<int>(
      value: index,
      child: Row(
        children: [
          if (_index == index)
            Icon(Icons.circle, size: 8, color: neonCyan)
          else
            SizedBox(width: 8),
          SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: _index == index ? neonCyan : Colors.white,
              fontWeight: _index == index ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _navItem(String label, int idx, bool isMobile) {
    final selected = _index == idx;
    return GestureDetector(
      onTap: () => _onNavTap(idx),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 10 : 16,
          vertical: isMobile ? 6 : 10,
        ),
        decoration: selected
            ? BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [
                    neonCyan.withOpacity(0.2),
                    neonPurple.withOpacity(0.2),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  color: neonCyan.withOpacity(0.5),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: neonCyan.withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 0,
                  ),
                ],
              )
            : null,
        child: Text(
          label,
          style: TextStyle(
            color: selected ? neonCyan : Colors.white70,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            fontSize: isMobile ? 12 : 14,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
