import 'package:flutter/material.dart';
import 'package:monex/core/constants/color_constants.dart';
import 'package:google_fonts/google_fonts.dart';

class SocialButtons extends StatelessWidget {
  final void Function()? onpressed;
  final String buttontitle;
  final String imagename;
  const SocialButtons({super.key, 
  required this.buttontitle,
   this.onpressed,
    required this.imagename});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      decoration: BoxDecoration(
        border: Border.all(),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Image.asset(
                imagename,
                fit: BoxFit.contain,
                height: 25,
                width: 25,
              ),
          TextButton(
            onPressed: onpressed,
            child: Text(
              buttontitle,
              style: GoogleFonts.inter(
                fontSize: 19,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
