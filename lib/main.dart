import 'package:flutter/material.dart';
import 'widgets/app_nav.dart';

final ValueNotifier<ThemeMode> themeModeNotifier = ValueNotifier(
  ThemeMode.light,
);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeModeNotifier,
      builder: (context, mode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Abdoul Portfolio',
          home: const AppNav(),
          theme: ThemeData(
            brightness: Brightness.light,
            primaryColor: const Color(0xFFE48B25),
            scaffoldBackgroundColor: const Color(0xFFF9F8F6),
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primaryColor: const Color(0xFFE48B25),
            scaffoldBackgroundColor: const Color(0xFF181818),
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepOrange,
              brightness: Brightness.dark,
            ),
          ),
          themeMode: mode,
        );
      },
    );
  }
}
