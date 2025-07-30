import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:open_book_fixed/Main-Pages/Login.dart';
import 'package:open_book_fixed/Main-Pages/homepage.dart';
import 'package:open_book_fixed/firebase_options.dart';
import 'package:open_book_fixed/Main-Pages/splash_screen.dart'; // أضف هذا

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        fontFamily: "Inter",
        appBarTheme: AppBarTheme(elevation: 20),
        scaffoldBackgroundColor: Color(0xFFF5F5F5),
      ),
      home: SplashScreen(),
      routes: {
        "Login": (context) => Loging(),
        "homepage": (context) => Homepage(),
      },
    );
  }
}
