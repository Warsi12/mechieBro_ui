import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:mechie_bro/core/constants/app_theme.dart';
import 'package:mechie_bro/features/splash/presentation/pages/splash_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Load environment variables
  // Note: Ensure .env is added to pubspec assets
  try {
    await dotenv.load(fileName: ".env");
  } catch (e) {
    // Fail silently or log if .env missing (default values might be used)
    debugPrint("Warning: .env file not found or could not be loaded.");
  }

  runApp(const ProviderScope(child: MechieBroApp()));
}

class MechieBroApp extends StatelessWidget {
  const MechieBroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MechieBro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeData,
      home: const SplashPage(),
    );
  }
}
