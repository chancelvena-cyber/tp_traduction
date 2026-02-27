import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TraduireButton extends StatelessWidget {
  final void Function() onPressed;
  const TraduireButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: Color(0xFF4A5A50),
      height: 60,
      child: Text(
        "traduire",
        style: GoogleFonts.inter(color: Colors.white, fontSize: 20),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    );
  }
}
