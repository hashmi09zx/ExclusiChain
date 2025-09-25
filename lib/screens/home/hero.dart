import 'package:exclusi_chain/screens/transfer_owner/transfer_owner.dart';
import 'package:exclusi_chain/screens/verify_owner.dart';
import 'package:exclusi_chain/widgets/hero_buttons.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HeroPage extends StatelessWidget {
  const HeroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset('assets/Group 4.png', height: 320,),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "Own What’s Rare, Verify What’s ",
                style: GoogleFonts.notoSans(
                  fontSize: 26,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              TextSpan(
                text: "Real.",
                style: GoogleFonts.notoSans(
                  fontSize: 26,
                  color: Color.fromRGBO(119, 255, 0, 1),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          "ExclusiChain is a platform that allows you to verify & transfer the ownership of limited edition exclusive products of our collaborated brands. You can also sell or buy these products on the platform.",
          style: GoogleFonts.dmSans(
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        HeroButtons(
          text: "Verify Ownership",
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => VerifyOwnershipScreen()));  
          },
        ),
        const SizedBox(height: 16),
        HeroButtons(
          text: "Transfer Ownership",
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => TransferOwnershipScreen()));
          },
        ),
      ],
    );
  }
}
