import 'package:exclusi_chain/widgets/menu.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          'assets/image 5.png',
          width: 50,
          height: 50,
          fit: BoxFit.fill,
        ),
        SizedBox(width: 4),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "EXCLUSI",
                style: GoogleFonts.notoSans(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              TextSpan(
                text: "CHAIN",
                style: GoogleFonts.notoSans(
                  fontSize: 18,
                  color: Color.fromRGBO(119, 255, 0, 1),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        Spacer(),
        MenuWithNav(),
      ],
    );
  }
}