import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StyledText extends StatelessWidget {
  const StyledText({
    super.key,
    required this.text,
    required this.fs,
    this.textAlign = TextAlign.center,
    this.color,
  });
  final double fs;
  final Color? color;
  final String text;
  final TextAlign textAlign;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.lato(
        fontSize: fs,
        fontWeight: FontWeight.w500,
        color: color,
        decoration: TextDecoration.none,
      ),
      textAlign: textAlign,
    );
  }
}
