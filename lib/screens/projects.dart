import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

// --- Reusable Color Constants ---
// const Color _primaryTextColor = Color(0xFF1E1E1E); // Dark text color
// const Color _accentColor = Color(0xFFE48B25); // The orange-brown color
// const Color _backgroundColor = Color(0xFFF9F8F6); // Very light beige background
// const Color _softCardBgColor = Color(
//   0xFFF0EBE5,
// ); // Light beige for link buttons
// const Color _cardColor = Colors.white; // White for the main project card

// --- The Projects Screen Widget ---
class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  // Dummy data for the projects list
  final List<Map<String, dynamic>> projects = const [
    {
      'imagePath': 'assets/StudyPal.png', // Replace with your asset path
      'technologies': 'Flutter . Dart . Firebase . riverpod',
      'title': 'StudyPal',
      'description':
          'A fully functional personalized AI tutoring app with user authentication, Subjects catalog, Quizzes, and topics based on Nigerian Curriculum.',
      'hasDemo': false,
      'url': 'https://github.com/Abdoul2146/StudyPal',
    },
    {
      'imagePath': 'assets/AI_Note.jpg', // Replace with your asset path
      'technologies':
          'Flutter . Whisper_Model . Gemini-Api . Provider . Firebase',
      'title': 'AI-Note-Taker and task manager',
      'description':
          'A mobile app transcribing lectures and meetings into notes with high accuracy translation into Hausa or Yoruba.',
      'hasDemo': false,
      'url': 'https://github.com/Abdoul2146/AI-NOTE-TAKER',
    },
    {
      'imagePath': 'assets/NetConnect.png', // Replace with your asset path
      'technologies': 'Flutter . Shared Preferences . FastAPI . JWT . SQLite',
      'title': 'NetConnect',
      'description': 'A LAN-Based realtime messaging and file sharing app .',
      'hasDemo': false,
      'url': 'https://github.com/Abdoul2146/NetConnnect_Client',
    },
  ];

  // Helper to launch URLs
  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        title: Text(
          'Featured Projects',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        itemCount: projects.length,
        itemBuilder: (context, index) {
          final project = projects[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: ProjectCard(
              imagePath: project['imagePath']!,
              technologies: project['technologies']!,
              title: project['title']!,
              description: project['description']!,
              hasDemo: project['hasDemo']!,
              onViewGithub: () { 
                _launchUrl('url');
              },
              onWatchDemo: () {},
              theme: theme,
            ),
          );
        },
      ),
    );
  }
}

// --- Custom Project Card Widget ---
class ProjectCard extends StatelessWidget {
  final String imagePath;
  final String technologies;
  final String title;
  final String description;
  final bool hasDemo;
  final VoidCallback onViewGithub;
  final VoidCallback onWatchDemo;
  final ThemeData theme;

  const ProjectCard({
    super.key,
    required this.imagePath,
    required this.technologies,
    required this.title,
    required this.description,
    required this.hasDemo,
    required this.onViewGithub,
    required this.onWatchDemo,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: theme.cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // --- Project Image / Screenshot ---
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imagePath, // Replace with your actual image
              // Using Image.asset with a placeholder path for example
              fit: BoxFit.cover,
              height: 200, // Fixed height for visual consistency
              width: double.infinity,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- Technologies/Stack ---
                Text(
                  technologies,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: theme.primaryColor,
                  ),
                ),

                const SizedBox(height: 8),

                // --- Project Title ---
                Text(
                  title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                // --- Project Description ---
                Text(
                  description,
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.4),
                ),

                const SizedBox(height: 20),

                // --- Action Buttons (Links) ---
                Wrap(
                  spacing: 16.0,
                  children: [
                    // GitHub Button (Always present)
                    _buildActionButton(
                      icon: Icons.code,
                      text: 'View on GitHub',
                      onPressed: onViewGithub,
                      theme: theme,
                    ),

                    // Watch Demo Button (Conditional)
                    if (hasDemo)
                      _buildActionButton(
                        icon: Icons.play_circle_outline,
                        text: 'Watch Demo',
                        onPressed: onWatchDemo,
                        theme: theme,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget for the action links (View on GitHub, Watch Demo)
  Widget _buildActionButton({
    required IconData icon,
    required String text,
    required VoidCallback onPressed,
    required ThemeData theme,
  }) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: theme.primaryColor, size: 18),
      label: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: theme.primaryColor,
        ),
      ),
      style: TextButton.styleFrom(
        foregroundColor: theme.colorScheme.surface,
        padding: EdgeInsets.zero,
        alignment: Alignment.centerLeft,
      ),
    );
  }
}
