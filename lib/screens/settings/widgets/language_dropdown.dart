import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LanguageDropdown extends StatelessWidget {
  final String currentLanguage;
  final ValueChanged<String> onChanged;
  final List<String> languages;

  const LanguageDropdown({
    Key? key,
    required this.currentLanguage,
    required this.onChanged,
    this.languages = const ['English', 'Marathi', 'Hindi'],
    required Color accentColor,
    required Color iconColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorText = isDark ? Colors.white70 : Colors.black87;
    final colorIcon =
        isDark ? Colors.deepPurpleAccent.shade200 : Colors.deepPurple;

    return Card(
      color:
          isDark ? Colors.deepPurple.shade700.withOpacity(0.3) : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(19)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
        child: Row(
          children: [
            Icon(Icons.language, color: colorIcon, size: 28),
            const SizedBox(width: 16),
            Text(
              'Language',
              style: GoogleFonts.poppins(
                  color: colorText, fontWeight: FontWeight.w600, fontSize: 16),
            ),
            const Spacer(),
            DropdownButton<String>(
              dropdownColor: isDark ? Colors.deepPurple.shade900 : Colors.white,
              value: currentLanguage,
              iconEnabledColor: colorIcon,
              underline: Container(), // Removes default underline
              style: GoogleFonts.poppins(
                color: colorText,
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
              onChanged: (String? newLang) {
                if (newLang != null) {
                  onChanged(newLang);
                }
              },
              items: languages
                  .map(
                    (lang) => DropdownMenuItem(
                      value: lang,
                      child: Text(lang),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
