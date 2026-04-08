import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
// Ensure these paths match your folder structure exactly
import 'package:teacher_setting_module/screens/teacher_settings_screen.dart';
import 'package:teacher_setting_module/screens/app_settings_screen.dart';
import 'package:teacher_setting_module/screens/notifications_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase (Use your actual project credentials)
  await Supabase.initialize(
    url: 'https://xyz.supabase.co',
    anonKey: 'your-public-anon-key',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TinySteps',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const TeacherSettingsScreen(),
        '/app-settings': (context) => const AppSettingsScreen(),
        '/notifications': (context) => const NotificationsScreen(),
      },
    );
  }
}
