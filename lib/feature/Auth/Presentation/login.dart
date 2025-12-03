import 'dart:developer';

import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/core/Widgets/CommonButton.dart';
import 'package:monex/core/Widgets/LoginTextformfield.dart';
import 'package:monex/core/Widgets/SocialButtons.dart';
import 'package:monex/core/Widgets/common_text.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:monex/core/Widgets/extensions/extensions.dart';
import 'package:monex/core/constants/color_constants.dart';
import 'package:monex/core/utils/validators.dart';
import 'package:monex/feature/Auth/Domain/entity/login_entity.dart';
import 'package:monex/feature/Auth/Presentation/bloc/auth/auth_bloc.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController email = TextEditingController(
    text: "Sreeragsreedhar49@gmail.com",
  );
  TextEditingController password = TextEditingController(text: "Sreerag@1234");
  final _formkey = GlobalKey<FormState>();

  String? checkMail(String? mail) {
    if (mail!.isEmpty || mail == null) {
      return "Email is Required";
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(mail)) {
      return "Enter a valid email";
    }
    ;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        log("insdide teh loginpage${state.statustype}");
        log("insdide teh loginpage${state.wrktype}");
        if (state.statustype == Authtype.completed &&
            state.wrktype == AuthWorkType.login) {
          // CustomQuickAlert.success(
          //   lottieAsset: "assets/lottie/loading.json",
          //   titleColor: ColorConstants.PrimaryColor,
          //   confirmBtnColor: ColorConstants.PrimaryColor,
          //   title: 'Success',
          //   message: state.msg,
          //   onConfirm: () {
          //     // context.go("/login");
          //   },
          // );
          print("login success");
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.msg)));
        }
        if (state.statustype == Authtype.error &&
            state.wrktype == AuthWorkType.login) {
          CustomQuickAlert.success(
            lottieAsset: "assets/lottie/error.json",
            titleColor: ColorConstants.PrimaryColor,
            confirmBtnColor: ColorConstants.PrimaryColor,
            title: 'Error',
            message: state.msg,
          );
        } 
        
        /////google signin listener 

          if (state.statustype == Authtype.completed &&
            state.wrktype == AuthWorkType.googleSignin) {
          // CustomQuickAlert.success(
          //   lottieAsset: "assets/lottie/loading.json",
          //   titleColor: ColorConstants.PrimaryColor,
          //   confirmBtnColor: ColorConstants.PrimaryColor,
          //   title: 'Success',
          //   message: state.msg,
          //   onConfirm: () {
          //     // context.go("/login");
          //   },
          // );
          print("❌⭕ checking test sign In ⭕❌");
          log("google signin success");
          // ScaffoldMessenger.of(
          //   context,
          // ).showSnackBar(SnackBar(content: Text(state.msg)));
        }

         if (state.statustype == Authtype.error &&
            state.wrktype == AuthWorkType.googleSignin) {
          CustomQuickAlert.success(
            lottieAsset: "assets/lottie/error.json",
            titleColor: ColorConstants.PrimaryColor,
            confirmBtnColor: ColorConstants.PrimaryColor,
            title: 'Error',
            message: state.msg,
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: SingleChildScrollView(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Form(
                  key: _formkey,
                  child: Column(
                    children: [
                      SizedBox(height: 90),
                      Image.asset(
                        "assets/logo/logo.png",
                        fit: BoxFit.contain,
                        height: 95,
                        width: 95,
                      ),
                      CommonText(
                        text: "monex",
                        Tstyle: GoogleFonts.inter(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      90.0.h,

                      CommonTextformfield(
                        cntrlr: email,
                        label: "Email Address",
                        icn: Icons.person_outline,
                        validator: (val) => Textvalidator().checkMail(val),
                      ),
                      25.0.h,
                      CommonTextformfield(
                        cntrlr: password,
                        label: "Password",
                        icn: Icons.lock_outline_rounded,
                        suffixIcn: Icons.remove_red_eye,
                      ),
                      25.0.h,
                      (state.statustype == Authtype.loading &&
                              state.wrktype == AuthWorkType.login)
                          ? LoadingAnimationWidget.waveDots(
                              color: ColorConstants.PrimaryColor,
                              size: 40,
                            )
                          : Commonbutton(
                              buttontitle: "LOGIN",
                              onpressed: () {
                                print("prssed");
                                // final Logindetails = LoginEntity(
                                //   email: name.text,
                                //   password: password.text,
                                // );
                                print("after this ");
                                if (_formkey.currentState!.validate()) {
                                  print("inside formkey ");
                                  context.read<AuthBloc>().add(
                                    AuthEvent.loginEvent(
                                      LoginEntity(
                                        email: email.text,
                                        password: password.text,
                                      ),
                                    ),
                                  );
                                }
                                print("after formkey ");
                              },
                            ),
                      15.0.h,
                      TextButton(
                        onPressed: () {
                          context.push("/passwordreset");
                        },
                        child: Text(
                          "FORGOT PASSWORD",
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: const Color.fromARGB(255, 129, 127, 127),
                          ),
                        ),
                      ),

                      CommonText(
                        text: "Or",
                        Tstyle: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: const Color.fromARGB(255, 83, 81, 81),
                        ),
                      ),
                      15.0.h,
                      SocialButtons(
                        buttontitle: "CONTINUE WITH GOOGLE",
                        onpressed: () {
                          context.read<AuthBloc>().add(AuthEvent.googlesignin());
                        },
                        imagename: "assets/logo/google.png",
                      ),

                      20.0.h,
                      SocialButtons(
                        buttontitle: "CONTINUE WITH APPLE",
                        onpressed: () {},
                        imagename: "assets/logo/apple.png",
                      ),
                      20.0.h,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CommonText(
                            text: "Dont' have account",
                            Tstyle: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: const Color.fromARGB(255, 129, 127, 127),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              context.push('/Signup');
                            },
                            child: Text(
                              "Register Here",
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: const Color.fromARGB(255, 129, 127, 127),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
