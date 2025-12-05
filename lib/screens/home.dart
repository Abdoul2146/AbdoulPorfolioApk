import 'package:flutter/material.dart';
import '../main.dart'; // <-- Import to access themeModeNotifier
import 'package:url_launcher/url_launcher.dart';

// --- The Profile Screen Widget ---
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
    // final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      // Set the background color
      backgroundColor: theme.scaffoldBackgroundColor,

      // Main content body
      body: Stack(
        children: [
          // --- Dark Mode Toggle (Top Left, Highest) ---
          Positioned(
            top: 35,
            left: 16,
            child: ValueListenableBuilder<ThemeMode>(
              valueListenable: themeModeNotifier,
              builder: (context, mode, _) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      mode == ThemeMode.dark
                          ? Icons.dark_mode
                          : Icons.light_mode,
                      color: theme.primaryColor,
                    ),
                    Switch(
                      value: mode == ThemeMode.dark,
                      onChanged: (val) {
                        themeModeNotifier.value = val
                            ? ThemeMode.dark
                            : ThemeMode.light;
                      },
                      activeColor: theme.primaryColor,
                    ),
                  ],
                );
              },
            ),
          ),
          // --- Main Content ---
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 60.0,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  const SizedBox(height: 40), // Space below toggle
                  // --- Headshot Image Widget ---
                  CircleAvatar(
                    radius: 60, // Adjust the size as needed
                    backgroundColor:
                        Colors.grey.shade300, // Placeholder background
                    backgroundImage: const AssetImage(
                      'assets/Abdoul.png',
                    ), // Replace with your image path
                    // OR use NetworkImage for an image from the web:
                    // backgroundImage: const NetworkImage('https://example.com/your_headshot.jpg'),
                  ),

                  // Spacing after headshot
                  const SizedBox(
                    height: 32,
                  ), // Add some space between image and name
                  // --- Name Section ---
                  Text(
                    'Abdulhakim Abdurrazak\nSulaiman',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily:
                          'Roboto', // Use a suitable font, like Roboto Black
                      fontSize: 30,
                      fontWeight: FontWeight.w900, // Extra bold/black weight
                      height: 1.1, // Line height for closer lines
                      color: theme.textTheme.headlineLarge?.color,
                    ),
                  ),

                  // Spacing
                  const SizedBox(height: 16),

                  // --- Title/Enthusiast Section ---
                  Text(
                    'Flutter Developer & Cybersecurity\nEnthusiast',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400, // Regular weight
                      color: theme.textTheme.bodyLarge?.color,
                    ),
                  ),

                  // Spacing
                  const SizedBox(height: 32),

                  // --- Tagline Section ---
                  Text(
                    'Crafting secure & beautiful mobile experiences.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      color: theme.primaryColor,
                    ),
                  ),

                  // Spacing before buttons
                  const SizedBox(height: 48),

                  // --- Buttons Layout ---
                  // Row 1: Email and LinkedIn
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Email Button (Primary Orange)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: CustomButton(
                            text: 'Email',
                            backgroundColor: theme.primaryColor,
                            textColor: Colors.white,
                            onPressed: () {
                              /* Handle Email action */
                              _launchUrl(
                                'mailto:abdulhakim.a.sulaiman50@gmail.com',
                              );
                            },
                          ),
                        ),
                      ),

                      // LinkedIn Button (Secondary Light)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: CustomButton(
                            text: 'LinkedIn',
                            backgroundColor: theme.colorScheme.surface,
                            textColor:
                                theme.textTheme.bodyLarge?.color ??
                                Colors.black,
                            onPressed: () {
                              /* Handle LinkedIn action */
                              _launchUrl(
                                'https://www.linkedin.com/in/abdulhakim-abdurrazak-sulaiman-98bb38242/',
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Spacing between button rows
                  const SizedBox(height: 16),

                  // Row 2: GitHub and X
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // GitHub Button (Secondary Light)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: CustomButton(
                            text: 'GitHub',
                            backgroundColor: theme.colorScheme.surface,
                            textColor:
                                theme.textTheme.bodyLarge?.color ??
                                Colors.black,
                            onPressed: () {
                              /* Handle GitHub action */
                              _launchUrl('https://github.com/Abdoul2146');
                            },
                          ),
                        ),
                      ),

                      // Twitter Button (Secondary Light)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: CustomButton(
                            text: 'X (Twitter)',
                            backgroundColor: theme.primaryColor,
                            textColor: Colors.white,
                            onPressed: () {
                              /* Handle Twitter action */
                              _launchUrl('https://x.com/AbdulhakimASul2');
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Reusable Custom Button Widget ---
class CustomButton extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55, // Fixed height for a comfortable button size
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10), // Subtle rounded corners
          ),
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500, // Medium weight
            color: textColor,
          ),
        ),
      ),
    );
  }
}
