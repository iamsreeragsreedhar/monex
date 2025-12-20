import 'package:flutter/material.dart';
import 'package:monex/core/Widgets/common_text.dart';
import 'package:monex/core/Widgets/extensions/extensions.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:monex/core/constants/color_constants.dart';

class AccountWidget extends StatefulWidget {
  final String title;
  final String rupesstitle;

  const AccountWidget({
    super.key,
    required this.title,
    required this.rupesstitle,
  });

  @override
  State<AccountWidget> createState() => _AccountWidgetState();
}

class _AccountWidgetState extends State<AccountWidget> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isSelected = !isSelected;
        });
      },
      child: Container(
        height: 130,
        width: 150,
        child: Card(
          color: isSelected
              ? Colors.white
              : ColorConstants.PrimaryColor.withOpacity(0.8),
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                5.0.h,
                Icon(
                  Icons.wallet_outlined,
                  color: isSelected ? Colors.black : Colors.white,
                ),
                CommonText(
                  text: widget.title,
                  Tstyle: GoogleFonts.inter(
                    color: isSelected ? Colors.black : Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                20.0.h,
                CommonText(
                  text: widget.rupesstitle,
                  Tstyle: GoogleFonts.inter(
                    color: isSelected ? Colors.black : Colors.white,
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
