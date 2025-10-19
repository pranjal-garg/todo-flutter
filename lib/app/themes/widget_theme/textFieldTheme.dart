import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TextFieldTheme {
  TextFieldTheme._();

  static InputDecorationTheme inputDecorationTheme = InputDecorationTheme(
    hintStyle: GoogleFonts.urbanist(
      fontSize: 20,
      color: Colors.grey,
      letterSpacing: -0.3,
      fontWeight: FontWeight.w600,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: Colors.grey),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: Colors.black),
    ),
  );
}
