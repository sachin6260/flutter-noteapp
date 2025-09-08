import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ConfirmDialog extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onConfirmed;
  final String actionLabel;

  const ConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    required this.onConfirmed,
    this.actionLabel = "Delete",
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        title,
        style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
      ),
      content: Text(message, style: GoogleFonts.poppins(fontSize: 14)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("Cancel", style: GoogleFonts.poppins(color: Colors.grey)),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onConfirmed();
          },
          child: Text(
            actionLabel,
            style: GoogleFonts.poppins(color: Colors.red),
          ),
        ),
      ],
    );
  }
}
