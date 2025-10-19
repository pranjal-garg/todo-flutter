import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RAppBarTheme {
  RAppBarTheme._();
  static AppBarTheme appBarTheme = AppBarTheme(
    backgroundColor: Colors.white,
    centerTitle: true,
    titleTextStyle: GoogleFonts.urbanist(
      fontSize: 15,
      fontWeight: FontWeight.w500,
    ),
  );
}
