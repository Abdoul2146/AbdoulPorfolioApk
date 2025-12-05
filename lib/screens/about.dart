import 'package:flutter/material.dart';

// --- The Summary Screen Widget ---
class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 10),
              Center(
                child: Text(
                  'Abdulhakim Abdurrazak Sulaiman',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              _buildSectionTitle(theme, 'Professional Summary'),
              const SizedBox(height: 10),
              Center(
                child: Text(
                  'A passionate Flutter Developer and Cybersecurity Enthusiast with a strong foundation in building robust and user-friendly mobile applications. Adept at problem-solving and committed to continuous learning in dynamic tech environments.',
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                ),
              ),
              Divider(color: theme.dividerColor, height: 40),
              _buildSectionTitle(theme, 'Education'),
              const SizedBox(height: 16),
              EducationTile(
                title: 'B.Eng Computer Engineering',
                subtitle: 'Ahmadu Bello University Zaria, 2023',
                theme: theme,
              ),
              Divider(color: theme.dividerColor, height: 40),
              _buildSectionTitle(theme, 'Soft Skills'),
              const SizedBox(height: 16),
              SoftSkillsWrapper(
                skills: [
                  'Problem-solving',
                  'Teamwork',
                  'Communication',
                  'Adaptability',
                  'Critical Thinking',
                ],
                theme: theme,
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(ThemeData theme, String title) {
    return Text(
      title,
      style: theme.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

// --- Custom Widget for Education Entry ---
class EducationTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final ThemeData theme;

  const EducationTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Icon (styled to match the image)
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.primaryColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.school_outlined,
            color: theme.colorScheme.onPrimary,
            size: 24,
          ),
        ),
        const SizedBox(width: 16),
        // Text details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// --- Custom Widget for Soft Skills Chips/Wrapper ---
class SoftSkillsWrapper extends StatelessWidget {
  final List<String> skills;
  final ThemeData theme;

  const SoftSkillsWrapper({
    super.key,
    required this.skills,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    // We use Wrap to arrange the chips neatly, allowing them to flow to the next line.
    return Wrap(
      spacing: 8.0, // Horizontal space between chips
      runSpacing: 10.0, // Vertical space between lines of chips
      children: skills.map((skill) => _buildSkillChip(skill)).toList(),
    );
  }

  Widget _buildSkillChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: theme.primaryColor,
        borderRadius: BorderRadius.circular(10), // Rounded corners
      ),
      child: Text(
        text,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
