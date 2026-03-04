import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final EdgeInsetsGeometry padding;

  const SectionHeader({
    Key? key,
    required this.title,
    this.padding = const EdgeInsets.only(bottom: 14, top: 10, left: 2),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Color textColor =
        isDark ? Colors.deepPurpleAccent.shade200 : Colors.deepPurple.shade700;

    return Padding(
      padding: padding,
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w800,
          fontSize: 22,
          color: textColor,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}
