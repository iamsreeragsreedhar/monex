import 'package:flutter/material.dart';
import 'package:monex/core/Widgets/common_text.dart';
import 'package:monex/core/Widgets/extensions/extensions.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:monex/core/constants/color_constants.dart';

class addAccountWidget extends StatelessWidget {
  void Function()? onTapped;

  addAccountWidget({super.key, required this.onTapped});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTapped,
      child: Container(
        height: 140,
        width: 130,
        child: Card(
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: onTapped,
              icon: Icon(Icons.add, size: 40),
            ),
          ),
        ),
      ),
    );
  }
}
