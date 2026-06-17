import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_state.dart';
import 'ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  final state = await AppState.load();
  runApp(ScootTrackApp(state: state));
}

class ScootTrackApp extends StatelessWidget {
  const ScootTrackApp({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    const mint = Color(0xFFB8F36A);
    const ink = Color(0xFF111512);
    final scheme = ColorScheme.fromSeed(
      seedColor: mint,
      brightness: Brightness.dark,
      surface: const Color(0xFF181D19),
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ScootTrack',
      theme: ThemeData(
        colorScheme: scheme,
        scaffoldBackgroundColor: ink,
        useMaterial3: true,
        fontFamily: 'Arial',
        cardTheme: const CardThemeData(
          elevation: 0,
          color: Color(0xFF1B211C),
          margin: EdgeInsets.zero,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF222923),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home: AnimatedBuilder(
        animation: state,
        builder: (_, _) => state.onboardingComplete
            ? AppShell(state: state)
            : OnboardingScreen(state: state),
      ),
    );
  }
}
