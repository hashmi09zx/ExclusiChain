import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SubscribeCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFF1E1E1E), // Dark gray background
        borderRadius: BorderRadius.circular(16),
      ),
      width: 320, // Adjust width as needed
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Logo & Title
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/image 5.png', // Replace with actual logo
                height: 32,
              ),
              SizedBox(width: 6),
              Text(
                "EXCLUSICHAIN",
                style: GoogleFonts.notoSans(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(height: 36),

          // Headline
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: GoogleFonts.dmSans(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
              children: [
                TextSpan(
                  text: "Never ",
                  style: TextStyle(
                    color: Color(0xFF77FF00), // Green text
                  ),
                ),
                TextSpan(text: "Miss A Thing"),
              ],
            ),
          ),
          SizedBox(height: 12),

          // Description
          Text(
            "Join our community of exciting products and get exclusive access to drops, promos, and updates.",
            textAlign: TextAlign.center,
            style: GoogleFonts.dmSans(
              fontSize: 15,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 42),

          // Email Input
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Enter your email here",
                      hintStyle: TextStyle(
                        fontFamily: 'DM Sans',
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF55B600), // Dark Green
                        Color(0xFF77FF00), // Light Green
                      ],
                      stops: [
                        0.2553,
                        0.7763
                      ], // Match the given gradient positions
                    ),
                    shape: BoxShape.circle,
                  ),
                  padding: EdgeInsets.all(10),
                  child: Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
