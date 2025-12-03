import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/core/Widgets/CommonButton.dart';
import 'package:monex/core/Widgets/LoginTextformfield.dart';
import 'package:monex/core/Widgets/extensions/extensions.dart';
import 'package:monex/core/constants/color_constants.dart';
import 'package:monex/core/utils/validators.dart';
import 'package:monex/feature/Auth/Presentation/bloc/auth/auth_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class passWordReset extends StatefulWidget {
  const passWordReset({super.key});

  @override
  State<passWordReset> createState() => _passWordResetState();
}

class _passWordResetState extends State<passWordReset> {
  TextEditingController email = TextEditingController(
    text: "sreeragsreedhar49@gmail.com"
  );
  final _passwordResetkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.statustype == Authtype.error &&
            state.wrktype == AuthWorkType.passwordreset) {
          CustomQuickAlert.success(
            lottieAsset: "assets/lottie/error.json",
            titleColor: ColorConstants.PrimaryColor,
            confirmBtnColor: ColorConstants.PrimaryColor,
            title: 'Error',
            message: state.msg,
          );
        }
        if (state.statustype == Authtype.completed &&
            state.wrktype == AuthWorkType.passwordreset) {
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
        }
      },
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _passwordResetkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                90.0.h,
                CommonTextformfield(
                  cntrlr: email,
                  label: "Please enter your email",
                  validator: (val) => Textvalidator().checkMail(val),
                ),
                25.0.h,
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    return    (state.statustype == Authtype.loading &&
                              state.wrktype == AuthWorkType.passwordreset)
                          ? LoadingAnimationWidget.waveDots(
                              color: ColorConstants.PrimaryColor,
                              size: 40,
                            )
                          :Commonbutton(
                      buttontitle: "Send Reset Link",
                      onpressed: () {
                        if (_passwordResetkey.currentState!.validate()) {
                          print("validating");
                          context.read<AuthBloc>().add(
                            AuthEvent.passwordReset(email.text.trim()),
                          );
                        }
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
