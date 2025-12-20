import 'package:flutter/material.dart';
import 'package:monex/core/Widgets/common_text.dart';
import 'package:monex/core/Widgets/extensions/extensions.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:monex/core/constants/color_constants.dart';

class ExpenseWidget extends StatefulWidget {
  final String title;
  final String rupesstitle;


  const ExpenseWidget({
    super.key,
    required this.title,
    required this.rupesstitle,
  
  });

  @override
  State<ExpenseWidget> createState() => _AccountWidgetState();
}

class _AccountWidgetState extends State<ExpenseWidget> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isSelected = !isSelected;
        });
      },
      child: SizedBox(
        height: 100,
        width: 180,
        child: Card(
          color: ColorConstants.PrimaryColor.withOpacity(0.8),
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                4.0.h,

                CommonText(
                  text: widget.title,
                  Tstyle: GoogleFonts.inter(
                    color:Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                5.0.h,
                CommonText(
                  text: widget.rupesstitle,
                  Tstyle: GoogleFonts.inter(
                  color:Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
