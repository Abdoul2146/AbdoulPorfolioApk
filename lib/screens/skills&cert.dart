import 'package:flutter/material.dart';

// --- The Skills & Certifications Screen Widget ---
class SkillsCertificationsScreen extends StatelessWidget {
  const SkillsCertificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // --- Header Section (Title, Subtitle, Avatar) ---
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Subtitle
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Skills & Certifications',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'My technical abilities and Certifications.',
                          style: theme.textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // ---------------------------------------------
              // --- 1. Technical Skills Section ---
              // ---------------------------------------------
              Text(
                'Technical Skills',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Mobile Development
              _buildSkillCategory(
                theme,
                title: 'MOBILE DEVELOPMENT',
                skills: 'Flutter, Dart, Provider, BLoC, Riverpod, Firebase',
              ),
              const SizedBox(height: 20),

              // APIs & Integrations
              _buildSkillCategory(
                theme,
                title: 'APIS & INTEGRATIONS',
                skills: 'REST APIs, GraphQL, JSON, Payment Gateway Integration',
              ),
              const SizedBox(height: 20),

              // Platforms
              _buildSkillCategory(
                theme,
                title: 'PLATFORMS',
                skills: 'Android, Desktop, Web',
              ),
              const SizedBox(height: 20),

              // Systems & Networking
              _buildSkillCategory(
                theme,
                title: 'SYSTEMS & NETWORKING',
                skills:
                    'Linux (Ubuntu, Kali, OpenEuler), Windows, Computer Networking',
              ),
              const SizedBox(height: 20),

              // Other Tools
              _buildSkillCategory(
                theme,
                title: 'OTHER TOOLS',
                skills: 'Git, GitHub, Docker, VS Code, Android Studio',
              ),

              const SizedBox(height: 40),

              // ---------------------------------------------
              // --- 2. Certifications Section ---
              // ---------------------------------------------
              Text(
                'Certifications',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Networking & Infrastructure
              _buildCertificationCategory(
                theme,
                'NETWORKING & INFRASTRUCTURE',
                ['Cisco Certified Network Associate (CCNA 1-3)'],
              ),
              const SizedBox(height: 20),

              // Cybersecurity & Cloud
              _buildCertificationCategory(theme, 'CYBERSECURITY & CLOUD', [
                'Google CyberSecurity',
                'AWS Cloud Foundation',
              ]),
              const SizedBox(height: 20),

              // Software Engineering & AI
              _buildCertificationCategory(
                theme,
                'SOFTWARE ENGINEERING & AI tools',
                ['ALX Software Engineering (Backend)', 'ALX AiCE'],
              ),

              const SizedBox(height: 50), // Extra space above bottom nav
            ],
          ),
        ),
      ),
    );
  }

  // --- Helper Widget for Skill Category ---
  Widget _buildSkillCategory(
    ThemeData theme, {
    required String title,
    required String skills,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(skills, style: theme.textTheme.bodyLarge?.copyWith(height: 1.4)),
      ],
    );
  }

  // --- Helper Widget for Certification Category (uses Bullet Points) ---
  Widget _buildCertificationCategory(
    ThemeData theme,
    String title,
    List<String> certs,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: certs
              .map((cert) => _buildBulletPoint(theme, cert))
              .toList(),
        ),
      ],
    );
  }

  // --- Helper Widget for a single list item with a bullet point ---
  Widget _buildBulletPoint(ThemeData theme, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('• ', style: theme.textTheme.bodyLarge),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
