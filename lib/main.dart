
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:userfeedback/features/auth/servise/authwrapper.dart';
import 'package:userfeedback/features/feedback/screen/exportscreen.dart';

import 'package:userfeedback/features/feedback/screen/medialcollectionscreen.dart';
import 'package:userfeedback/features/feedback/screen/thanksscreen.dart';
import 'package:userfeedback/features/feedback/servise/test/biometric.dart';


void main() async{

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Feedback App',

      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C4CE3),
          primary: const Color(0xFF6C4CE3),
          secondary: const Color(0xFF9B87F5),
          surface: Colors.white,
        ),

        scaffoldBackgroundColor:
        const Color(0xFFF8F7FC),

        fontFamily: 'Roboto',

        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color(0xFF202033),
          ),

          headlineMedium: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF202033),
          ),

          titleLarge: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF202033),
          ),

          bodyLarge: TextStyle(
            fontSize: 16,
            color: Color(0xFF555469),
          ),



          bodyMedium: TextStyle(
            fontSize: 14,
            color: Color(0xFF77758A),
          ),
        ),

        // APP BAR
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF8F7FC),
          foregroundColor: Color(0xFF202033),
          elevation: 0,
          centerTitle: false,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6C4CE3),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 56),
            elevation: 0,
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 18,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: Color(0xFFE8E5EF),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: Color(0xFFE8E5EF),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: Color(0xFF6C4CE3),
              width: 1.5,
            ),
          ),
        ),
      ),

      home: ExportScreen()//BiometricTest()//AuthWrapper(       )
    );
  }
}
