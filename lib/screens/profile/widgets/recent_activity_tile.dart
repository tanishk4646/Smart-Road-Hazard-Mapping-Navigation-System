import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RecentActivityTile extends StatelessWidget {
  final String type;
  final String description;
  final String date;
  final Color color;

  const RecentActivityTile({
    Key? key,
    required this.type,
    required this.description,
    required this.date,
    required this.color,
  }) : super(key: key);

  IconData _getIcon() {
    switch (type.toLowerCase()) {
      case 'pothole report':
        return Icons.report_problem_outlined;
      case 'detection':
        return Icons.search_outlined;
      case 'complaint':
        return Icons.feedback_outlined;
      case 'resolution':
        return Icons.check_circle_outline;
      default:
        return Icons.history_edu_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white.withOpacity(0.07),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
      elevation: 0,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.15),
          child: Icon(_getIcon(), color: color),
        ),
        title: Text(
          type,
          style: GoogleFonts.poppins(
              color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16),
        ),
        subtitle: Text(
          description,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14),
        ),
        trailing: Text(
          date,
          style: GoogleFonts.poppins(color: Colors.white54, fontSize: 12),
        ),
      ),
    );
  }
}
