import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomFab extends StatelessWidget {
  final VoidCallback? onPressed;
  const CustomFab({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: onPressed,
      backgroundColor: Colors.blue[500],
      icon: Icon(Icons.add, color: Colors.white),
      label: Text(
        "Add Task",
        style: GoogleFonts.urbanist(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }
}
