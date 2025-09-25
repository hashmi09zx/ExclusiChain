import 'package:exclusi_chain/screens/auth/signup.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Color.fromARGB(255, 0, 0, 0),
        primaryColor: Colors.white,
        textTheme: TextTheme(
          displayLarge: GoogleFonts.rubikMonoOne(
            fontSize: 22,
            color: Colors.white,
          ),
          bodyLarge: GoogleFonts.dmSans(
            fontSize: 22,
            color: Colors.white,
          ),
          bodyMedium: GoogleFonts.dmSans(
            fontSize: 16,
            color: const Color.fromRGBO(119, 255, 0, 1),
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF1D1D1B),
          foregroundColor: Colors.white,
        ),
      ),
      home: CreateAccountScreen(),
    );
  }
}