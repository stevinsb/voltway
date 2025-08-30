import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:voltway/firebase_options.dart';
import 'package:voltway/splashscreen.dart';
import 'package:voltway/loginpage.dart';
import 'package:voltway/dashboard.dart'; // Add your actual dashboard import

void main() async {
  // This MUST be called before Firebase.initializeApp()
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    print("Firebase initialized successfully");
  } catch (e) {
    print("Firebase initialization failed: $e");
  }
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VoltWay - Piezoelectric EV Charging',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginPage(),
        '/dashboard': (context) => const DashboardPage(), // Fix this route
      },
    );
  }
}
