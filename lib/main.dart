import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // Import Firebase core package
import 'package:flutter/foundation.dart';
//import 'package:intern/login.dart';
import 'package:intern/login_page.dart'; // Import for kIsWeb constant

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyAwffMPcDpiCX0rSf0AOxdaNLZ78S1M2I4",
        appId: "1:1065307703648:android:13a25d812d439a0c827605",
        messagingSenderId: "1065307703648",
        projectId: "hostel-a3f23",
      ),
    );
  } else {
    await Firebase.initializeApp();
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Navigate to LoginPage after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    });

    return Scaffold(
      backgroundColor: Colors.white, // Set the background color of the splash screen
      body: Center(
        child: Image.asset(
          'assets/hoslogo.png', // Path to your logo image in the assets folder
          width: 150, // Adjust size as needed
          height: 150,
        ),
      ),
    );
  }
}
