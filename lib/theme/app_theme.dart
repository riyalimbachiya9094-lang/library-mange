import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {

  static ThemeData lightTheme = ThemeData(

    primaryColor: Color(0xff8b5cf6),

    scaffoldBackgroundColor: Color(0xfff5f3ff),

    textTheme: GoogleFonts.poppinsTextTheme(),

    inputDecorationTheme: InputDecorationTheme(

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),

      filled: true,
      fillColor: Colors.white,

    ),

  );
}