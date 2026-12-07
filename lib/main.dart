import 'package:firebase_core/firebase_core.dart';
import 'package:fixify/app/app_theme.dart';
import 'package:fixify/controllers/auth_controller.dart';
import 'package:fixify/controllers/theme_controller.dart';
import 'package:fixify/firebase_options.dart';
import 'package:fixify/views/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<void> main() async {
  Get.put(AuthController());
  Get.put(ThemeController());
  runApp(const MyApp());
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      themeMode: ThemeMode.light,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}
