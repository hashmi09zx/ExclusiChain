import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class HeroButtons extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const HeroButtons({Key? key, required this.text, required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: Colors.grey,
            width: 2,
          ),
      ),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(
          LucideIcons.rocket, // Rocket icon
          color: Colors.white,
          size: 18,
        ),
        label: Text(
          text, // Dynamic text
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey.shade800, // Dark gray background
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12), // Button size
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // Rounded corners
          ),
          elevation: 0, // No shadow
        ),
      ),
    );
  }
}
