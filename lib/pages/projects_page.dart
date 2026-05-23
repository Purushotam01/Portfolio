import 'package:flutter/material.dart';
import '../widgets/glass_card.dart';
import '../models/site_data.dart';
import '../theme/theme.dart';

class ProjectsPage extends StatefulWidget {
  const ProjectsPage({Key? key}) : super(key: key);

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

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
  final projects = siteData.projects;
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
              "My Projects",
              style: sectionTitleStyle,
                      ),
                      SizedBox(height: 8),
            Text(
              "A collection of my recent work and side projects",
              style: TextStyle(
                color: Colors.white.withOpacity(0.6),
                fontSize: 16,
              ),
            ),
            SizedBox(height: 30),
            isMobile
                ? Column(
                    children: projects.asMap().entries.map((entry) {
                      final index = entry.key;
                      final project = entry.value;
                      return Padding(
                        padding: EdgeInsets.only(bottom: 20),
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.0, end: 1.0),
                          duration: Duration(milliseconds: 400 + (index * 100)),
                          curve: Curves.easeOut,
                          builder: (context, value, child) {
                            return Transform.scale(
                              scale: value,
                              child: Opacity(
                                opacity: value,
                                child: _buildProjectCard(project, isMobile),
                              ),
                            );
                          },
                        ),
                      );
                    }).toList(),
                  )
                : Column(
                    children: _buildProjectRows(projects),
                  ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildProjectRows(List<Map<String, String>> projects) {
    List<Widget> rows = [];
    for (int i = 0; i < projects.length; i += 3) {
      List<Widget> rowChildren = [];
      for (int j = i; j < i + 3 && j < projects.length; j++) {
        final project = projects[j];
        final index = j;
        rowChildren.add(
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                right: j % 3 < 2 ? 10 : 0,
                left: j % 3 > 0 ? 10 : 0,
              ),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: Duration(milliseconds: 400 + (index * 100)),
                curve: Curves.easeOut,
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: value,
                    child: Opacity(
                      opacity: value,
                      child: _buildProjectCard(project, false),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      }
      rows.add(
        Padding(
          padding: EdgeInsets.only(bottom: 20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: rowChildren,
          ),
        ),
      );
    }
    return rows;
  }

  Widget _buildProjectCard(Map<String, String> project, bool isMobile) {
    return Container(
      width: isMobile ? double.infinity : null,
      height: isMobile ? null : 242, // Increased height to fix 20px overflow
      child: GlassCard(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: accentGradient,
                  ),
                  child: Icon(
                    Icons.code,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    project['title']!,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: neonCyan,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Flexible(
              child: Text(
                project['desc']!,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 15,
                  height: 1.6,
                ),
              ),
            ),
            SizedBox(height: 16),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.white.withOpacity(0.05),
                border: Border.all(
                  color: neonPurple.withOpacity(0.3),
                  width: 1,
                  ),
                ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.build,
                    size: 14,
                    color: neonCyan.withOpacity(0.8),
                  ),
                  SizedBox(width: 6),
                  Text(
                    "Flutter · Firebase · WebRTC",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.7),
                    ),
                  ),
        ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
