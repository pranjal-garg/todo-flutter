import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class RElevatedButtonTheme {
  static ElevatedButtonThemeData elevatedButtonTheme = ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
    padding: EdgeInsets.symmetric(vertical: 2),
    backgroundColor: Colors.black,
    foregroundColor: Colors.white,
    textStyle: GoogleFonts.urbanist(
      fontSize: 20,
      letterSpacing: -0.3,
      fontWeight: FontWeight.w600,
    ),
  ));
}
