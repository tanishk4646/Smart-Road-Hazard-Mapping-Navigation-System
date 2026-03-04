import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PreferenceToggle extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  const PreferenceToggle({
    Key? key,
    required this.title,
    required this.icon,
    required this.value,
    required this.onChanged,
    required Color activeColor,
    required Color iconColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final toggleColor =
        isDark ? Colors.deepPurpleAccent.shade700 : Colors.deepPurple;

    return SwitchListTile(
      activeColor: toggleColor,
      secondary: Icon(icon, color: toggleColor, size: 26),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          fontSize: 16,
          color: isDark ? Colors.white70 : Colors.black87,
        ),
      ),
      value: value,
      onChanged: onChanged,
    );
  }
}
