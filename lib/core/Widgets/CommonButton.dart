import 'package:flutter/material.dart';
import 'package:monex/core/constants/color_constants.dart';
import 'package:google_fonts/google_fonts.dart';

class Commonbutton extends StatelessWidget {
  final void Function()? onpressed;
  final String buttontitle;
  const Commonbutton({super.key, required this.buttontitle, this.onpressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      decoration: BoxDecoration(
        color: ColorConstants.PrimaryColor,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.4),
            blurRadius: 6,
            spreadRadius: 1,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: TextButton(
        onPressed: onpressed,
        child: Text(
          buttontitle,
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
