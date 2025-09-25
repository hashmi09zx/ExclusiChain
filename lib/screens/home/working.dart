import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Working extends StatefulWidget {
  const Working({super.key});

  @override
  State<Working> createState() => _WorkingState();
}

class _WorkingState extends State<Working> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "How ",
                    style: GoogleFonts.notoSans(
                      fontSize: 26,
                      color: const Color.fromRGBO(119, 255, 0, 1),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(
                    text: "It Works",
                    style: GoogleFonts.notoSans(
                      fontSize: 26,
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            "Don’t worry, here’s the beginner’s guide to the NFT world",
            style: GoogleFonts.dmSans(
              fontSize: 18,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        buildGuideCard("assets/Icon.png", "Ownership Verification",
            "Brands list products on the blockchain with unique IDs, ensuring authenticity and traceability. This prevents counterfeiting and allows public verification."),
        buildGuideCard("assets/Icon2.png", "OwnerShip Transfer",
            "When a buyer purchases a product, they verify via OTP, and ownership updates on the blockchain. This links the product securely to their mobile number."),
        buildGuideCard("assets/Icon3.png", "Marketplace",
            "During resale, the new buyer verifies via OTP, and the smart contract transfers ownership. This ensures a transparent and trustless exchange."),
      ],
    );
  }

  Widget buildGuideCard(String imagePath, String title, String description) {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 30),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Image.asset(
            imagePath,
            height: 200,
            width: 200,
          ), // NFT image
          SizedBox(height: 12),
          Text(
            title,
            style: GoogleFonts.dmSans(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 6),
          Text(
            description,
            style: GoogleFonts.dmSans(fontSize: 14, color: Colors.white70),
            textAlign: TextAlign.justify,
          ),
        ],
      ),
    );
  }
}
