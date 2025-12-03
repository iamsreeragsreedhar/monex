import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:monex/core/Widgets/CommonButton.dart';
import 'package:monex/core/Widgets/common_text.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:go_router/go_router.dart';
import 'package:monex/core/constants/color_constants.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/logo/logo.png",
                fit: BoxFit.contain,
                height: 65,
                width: 65,
              ),

              CommonText(
                text: "monex",
                Tstyle: GoogleFonts.inter(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 40),
          Expanded(
            child: IntroductionScreen(
              showDoneButton: false,
              globalFooter: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Commonbutton(
                  buttontitle: "LETS GO",
                  onpressed: () {
                    context.push('/login');
                  },
                ),
              ),
              globalBackgroundColor: Colors.white,
              pages: [
                PageViewModel(
                  titleWidget: Column(
                    children: [
                      CommonText(
                        text: "Note Down Expense",
                        Tstyle: GoogleFonts.inter(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  body: "Daily note your expenses to help manage money",

                  image: LottieBuilder.asset(
                    "assets/onBoarding/onboarding1.json",
                  ),
                ),
                PageViewModel(
                  titleWidget: Column(
                    children: [
                      CommonText(
                        text: "Simple Money Management",
                        Tstyle: GoogleFonts.inter(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  body:
                      "Get your notifications or alert when you do the over expenses",
                  image: LottieBuilder.asset(
                    "assets/onBoarding/onboarding2.json",
                    height: 250,
                  ),
                ),
                PageViewModel(
                  titleWidget: CommonText(
                    text: "Easy to Track and Analize",
                    Tstyle: GoogleFonts.inter(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  body:
                      "Tracking your expense help make sure you don’t overspend",
                  image: LottieBuilder.asset(
                    "assets/onBoarding/onboarding3.json",
                    height: 250,
                  ),
                ),
              ],

              showNextButton: false,
            ),
          ),
        ],
      ),
    );
  }
}
