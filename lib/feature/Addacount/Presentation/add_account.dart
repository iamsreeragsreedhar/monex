import 'dart:developer';

import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/core/Widgets/CommonButton.dart';
import 'package:monex/core/Widgets/LoginTextformfield.dart';
import 'package:monex/core/Widgets/extensions/extensions.dart';
import 'package:monex/core/constants/color_constants.dart';
import 'package:monex/feature/Addacount/Domain/entity/account_entity.dart';
import 'package:monex/feature/Addacount/Presentation/bloc/addaccount/addaccount_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:monex/feature/Homepage/Presentation/bloc/home_bloc.dart';

class addAccount extends StatefulWidget {
  const addAccount({super.key});

  @override
  State<addAccount> createState() => _addAccountState();
}

class _addAccountState extends State<addAccount> {
  TextEditingController account_name = TextEditingController(text: "Salary");
  TextEditingController amount = TextEditingController(text: "2500");
  TextEditingController desc = TextEditingController(text: "description test");
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AddaccountBloc, AddaccountState>(
        listener: (context, state) {
          log("insdide teh loginpage  🔄🔄${state.loadingtype} 🔄🔄");
          log("insdide teh loginpage ⭕⭕${state.wrktype} ⭕⭕");
          if (state.loadingtype == LoadingTypes.completed &&
              state.wrktype == Wrktype.insert) {
                    
            CustomQuickAlert.success(
              lottieAsset: "assets/lottie/loading.json",
              titleColor: ColorConstants.PrimaryColor,
              confirmBtnColor: ColorConstants.PrimaryColor,
              title: 'Success',
              message: state.message,
              onConfirm: () {
                context.go("/home");
                context.read<HomeBloc>().add(HomeEvent.getAccountdetails());
              },
            );
          }
          if (state.loadingtype == LoadingTypes.error &&
              state.wrktype == Wrktype.insert) {
            CustomQuickAlert.error(
              lottieAsset: "assets/lottie/error.json",
              titleColor: ColorConstants.PrimaryColor,
              confirmBtnColor: ColorConstants.PrimaryColor,
              title: 'Error',
              message: state.message,
            );
          }
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CommonTextformfield(
                  cntrlr: account_name,
                  label: "Account Name",
                ),
                20.0.h,
                CommonTextformfield(
                  cntrlr: amount,
                  label: "Opening Amount (₹)",
                  keyboradtype: TextInputType.number,
                ),
                20.0.h,
                CommonTextformfield(
                  cntrlr: desc,
                  label: "Description (Optional)",
                  line: 3,
                ),
                20.0.h,
                BlocBuilder<AddaccountBloc, AddaccountState>(
                  builder: (context, state) {
                    return (state.loadingtype == LoadingTypes.loading &&
                            state.wrktype == Wrktype.insert)
                        ? LoadingAnimationWidget.waveDots(
                            color: ColorConstants.PrimaryColor,
                            size: 40,
                          )
                        : Commonbutton(
                            buttontitle: "Add new account",
                            onpressed: () {
                              final accountdetails = AccountEntity(
                                name: account_name.text,
                                amount: amount.text,
                                description: desc.text,
                              );
                              context.read<AddaccountBloc>().add(
                                AddaccountEvent.insertaacountdetail(
                                  accountdetails,
                                ),
                              );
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
