import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/mood_entry.dart';
import 'screens/load_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // CHANGE 1: Set system UI overlay style to show status bar and navigation bar
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFF000000),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  
  // CHANGE 2: Enable edge-to-edge mode
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.edgeToEdge,
  );
  
  // Initialize Hive
  await Hive.initFlutter();
  
  // Register adapter
  Hive.registerAdapter(MoodEntryAdapter());
  
  // Open box
  await Hive.openBox<MoodEntry>('moods');
  
  runApp(const MoodTrakApp());
}

class MoodTrakApp extends StatelessWidget {
  const MoodTrakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MoodTrak',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1a1a1a),
        primaryColor: const Color(0xFF4ade80),
      ),
      home: const LoadScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
