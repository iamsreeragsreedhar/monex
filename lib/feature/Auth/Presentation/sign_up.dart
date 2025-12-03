import 'dart:developer';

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
import 'package:monex/feature/Auth/Domain/entity/signup_entity.dart';
import 'package:monex/feature/Auth/Presentation/bloc/auth/auth_bloc.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<SignupScreen> {
  TextEditingController name = TextEditingController(text: "Sreerag sreedhar");
  TextEditingController mail = TextEditingController(
    text: "sreeragsreedhar@gmail.com",
  );
  TextEditingController password = TextEditingController(text: "Sreerag@1234");
  TextEditingController phone = TextEditingController(text: "9074876825");
  TextEditingController confirmpassword = TextEditingController(
    text: "Sreerag@1234",
  );
  final _signupformkey = GlobalKey<FormState>();

  // @override
  // void dispose() {
  //   name.dispose();
  //   mail.dispose();
  //   password.dispose();
  //   phone.dispose();
  //   confirmpassword.dispose();
  //   super.dispose();
  // }

  clearTextfield() {
    name.clear();
    mail.clear();
    password.clear();
    phone.clear();
    confirmpassword.clear();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        log("${state.statustype}");
        log("${state.wrktype}");
        if (state.statustype == Authtype.completed &&
            state.wrktype == AuthWorkType.signup) {
          CustomQuickAlert.success(
            lottieAsset: "assets/lottie/loading.json",
            titleColor: ColorConstants.PrimaryColor,
            confirmBtnColor: ColorConstants.PrimaryColor,
            title: 'Success',
            message: state.msg,
            onConfirm: () {
              context.go("/login");
            },
          );
          clearTextfield();
        }
        if (state.statustype == Authtype.error &&
            state.wrktype == AuthWorkType.signup) {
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
                  key: _signupformkey,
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
                        cntrlr: name,
                        label: "User name",
                        icn: Icons.person_outline,
                        validator: (val) => Textvalidator().checkuser(val),
                      ),
                      25.0.h,
                      CommonTextformfield(
                        cntrlr: mail,
                        label: "Email Address",
                        icn: Icons.email_outlined,
                        validator: (val) => Textvalidator().checkMail(val),
                      ),
                      25.0.h,
                      CommonTextformfield(
                        keyboradtype: TextInputType.number,
                        cntrlr: phone,
                        label: "Phone",
                        icn: Icons.phone_outlined,
                        validator: (ph) => Textvalidator().checkphone(ph),
                      ),
                      25.0.h,
                      CommonTextformfield(
                        cntrlr: password,
                        label: "Password",
                        icn: Icons.lock_outline_rounded,
                        validator: (pass) => Textvalidator().chekPassword(pass),
                      ),
                      SizedBox(height: 25),
                      CommonTextformfield(
                        cntrlr: confirmpassword,
                        label: "Confirm Password",
                        icn: Icons.lock_outline_rounded,
                        validator: (pass) => Textvalidator().chekPassword(pass),
                      ),
                      45.0.h,
                      (state.statustype == Authtype.loading &&
                              state.wrktype == AuthWorkType.signup)
                          ? LoadingAnimationWidget.waveDots(
                              color: ColorConstants.PrimaryColor,
                              size: 40,
                            )
                          : Commonbutton(
                              buttontitle: "SIGN UP",
                              onpressed: () {
                                final user = SignupEntity(
                                  username: name.text,
                                  email: mail.text,
                                  password: password.text,
                                  confirmpass: confirmpassword.text,
                                  phone: phone.text,
                                );
                                if (_signupformkey.currentState!.validate()) {
                                  context.read<AuthBloc>().add(
                                    AuthEvent.signupEvent(user),
                                  );
                                }
                              },
                            ),
                      15.0.h,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CommonText(
                            text: "Already have account",
                            Tstyle: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: const Color.fromARGB(255, 129, 127, 127),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              context.push('/login');
                            },
                            child: Text(
                              "Login Here",
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: const Color.fromARGB(255, 20, 20, 20),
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
