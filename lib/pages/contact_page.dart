import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/glass_card.dart';
import '../widgets/neon_button.dart';
import '../models/site_data.dart';
import '../theme/theme.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({Key? key}) : super(key: key);

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> with SingleTickerProviderStateMixin {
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

  void _launchEmail() async {
    final uri = Uri.parse('mailto:${siteData.email}');
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void _launchPhone() async {
    final uri = Uri.parse('tel:${siteData.phone}');
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 800;

    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.all(isMobile ? 20 : 40),
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Get In Touch",
              style: sectionTitleStyle,
            ),
            SizedBox(height: 8),
            Text(
              "Let's work together on your next project",
              style: TextStyle(
                color: Colors.white.withOpacity(0.6),
                fontSize: 16,
              ),
            ),
            SizedBox(height: 40),
            
            // Contact Cards Grid - Responsive Layout
            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final isTablet = width >= 800 && width < 1200;
                final isDesktop = width >= 1200;
                
                if (isDesktop) {
                  // Desktop: 4 cards in one row with equal width
                  return Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(right: 10),
                          child: _buildContactCard(
                            icon: Icons.email_outlined,
                            title: "Email",
                            value: siteData.email,
                            onTap: _launchEmail,
                            color: neonCyan,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: _buildContactCard(
                            icon: Icons.phone_outlined,
                            title: "Phone",
                            value: siteData.phone,
                            onTap: _launchPhone,
                            color: neonPurple,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: _buildContactCard(
                            icon: Icons.code_outlined,
                            title: "GitHub",
                            value: "Visit Profile",
                            onTap: () => _launchUrl(siteData.github),
                            color: neonPink,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(left: 10),
                          child: _buildContactCard(
                            icon: Icons.business_center_outlined,
                            title: "LinkedIn",
                            value: "Connect",
                            onTap: () => _launchUrl(siteData.linkedin),
                            color: neonCyan,
                          ),
                        ),
                      ),
                    ],
                  );
                } else if (isTablet) {
                  // Tablet: 2 columns (2 rows of 2 cards)
                  return Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(right: 10, bottom: 20),
                              child: _buildContactCard(
                                icon: Icons.email_outlined,
                                title: "Email",
                                value: siteData.email,
                                onTap: _launchEmail,
                                color: neonCyan,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(left: 10, bottom: 20),
                              child: _buildContactCard(
                                icon: Icons.phone_outlined,
                                title: "Phone",
                                value: siteData.phone,
                                onTap: _launchPhone,
                                color: neonPurple,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(right: 10),
                              child: _buildContactCard(
                                icon: Icons.code_outlined,
                                title: "GitHub",
                                value: "Visit Profile",
                                onTap: () => _launchUrl(siteData.github),
                                color: neonPink,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(left: 10),
                              child: _buildContactCard(
                                icon: Icons.business_center_outlined,
                                title: "LinkedIn",
                                value: "Connect",
                                onTap: () => _launchUrl(siteData.linkedin),
                                color: neonCyan,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                } else {
                  // Mobile: 1 or 2 columns
                  return width < 600
                      ? Column(
                          children: [
                            _buildContactCard(
                              icon: Icons.email_outlined,
                              title: "Email",
                              value: siteData.email,
                              onTap: _launchEmail,
                              color: neonCyan,
                            ),
                            SizedBox(height: 20),
                            _buildContactCard(
                              icon: Icons.phone_outlined,
                              title: "Phone",
                              value: siteData.phone,
                              onTap: _launchPhone,
                              color: neonPurple,
                            ),
                            SizedBox(height: 20),
                            _buildContactCard(
                              icon: Icons.code_outlined,
                              title: "GitHub",
                              value: "Visit Profile",
                              onTap: () => _launchUrl(siteData.github),
                              color: neonPink,
                            ),
                            SizedBox(height: 20),
                            _buildContactCard(
                              icon: Icons.business_center_outlined,
                              title: "LinkedIn",
                              value: "Connect",
                              onTap: () => _launchUrl(siteData.linkedin),
                              color: neonCyan,
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.only(right: 10, bottom: 20),
                                    child: _buildContactCard(
                                      icon: Icons.email_outlined,
                                      title: "Email",
                                      value: siteData.email,
                                      onTap: _launchEmail,
                                      color: neonCyan,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.only(left: 10, bottom: 20),
                                    child: _buildContactCard(
                                      icon: Icons.phone_outlined,
                                      title: "Phone",
                                      value: siteData.phone,
                                      onTap: _launchPhone,
                                      color: neonPurple,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.only(right: 10),
                                    child: _buildContactCard(
                                      icon: Icons.code_outlined,
                                      title: "GitHub",
                                      value: "Visit Profile",
                                      onTap: () => _launchUrl(siteData.github),
                                      color: neonPink,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.only(left: 10),
                                    child: _buildContactCard(
                                      icon: Icons.business_center_outlined,
                                      title: "LinkedIn",
                                      value: "Connect",
                                      onTap: () => _launchUrl(siteData.linkedin),
                                      color: neonCyan,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                }
              },
            ),
            
            SizedBox(height: 40),
            
            // Call to Action
            Center(
              child: GlassCard(
                padding: EdgeInsets.all(32),
                child: Column(
                  children: [
                    Text(
                      "Ready to start a project?",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: neonCyan,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Feel free to reach out if you want to collaborate or just say hello!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 24),
                    NeonButton(
                      text: "Send Email",
                      onTap: _launchEmail,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
    required Color color,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 400),
      curve: Curves.easeOut,
      builder: (context, animValue, child) {
        return Transform.scale(
          scale: animValue,
          child: Opacity(
            opacity: animValue,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                width: 280,
                child: GlassCard(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: LinearGradient(
                            colors: [
                              color.withOpacity(0.3),
                              color.withOpacity(0.1),
                            ],
                          ),
                          border: Border.all(
                            color: color.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          icon,
                          color: color,
                          size: 28,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.6),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8),
                      SelectableText(
                        value,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: color,
                        ),
                      ),
                    ],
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
