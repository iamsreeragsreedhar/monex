import 'dart:developer';

import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_simple_calculator/flutter_simple_calculator.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:monex/core/Widgets/AddaccountWidget.dart';
import 'package:monex/core/Widgets/CategoryTextfield.dart';
import 'package:monex/core/Widgets/CommonButton.dart';
import 'package:monex/core/Widgets/LoginTextformfield.dart';
import 'package:monex/core/Widgets/account_widget.dart';
import 'package:monex/core/Widgets/common_text.dart';
import 'package:monex/core/Widgets/expense_widget.dart';
import 'package:monex/core/Widgets/extensions/extensions.dart';
import 'package:monex/core/constants/color_constants.dart';
import 'package:monex/feature/Addacount/Presentation/bloc/addaccount/addaccount_bloc.dart';
import 'package:monex/feature/Homepage/Presentation/bloc/home_bloc.dart';
import 'package:stylish_bottom_bar/stylish_bottom_bar.dart';
import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:intl/intl.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  TextEditingController amount = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController note = TextEditingController();
  TextEditingController date = TextEditingController();
  TextEditingController category = TextEditingController();

  EntryType? selectedType = EntryType.income;
  DateTime selectedDate = DateTime.now();
  @override
  void initState() {
    context.read<HomeBloc>().add(HomeEvent.getAccountdetails());
    date.text = selectedDate.toString();
    super.initState();
  }

  // void _pickDate() async {
  //   final DateTime? picked = await showDatePicker(
  //     context: context,
  //     initialDate: selectedDate,
  //     firstDate: DateTime(2000),
  //     lastDate: DateTime(2100),
  //   );

  //   if (picked != null) {
  //     setState(() {
  //       selectedDate = picked;
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeBloc, HomeState>(
      listener: (context, state) {
        log("insdide teh homepage  🔴${state.worktype} 🔴");
        log("insdide the homepage ⭕${state.statetype} ⭕");
        print("insdide the homepage ✅${state.dataList}✅ ");
        if (state.worktype == Statetype.completed &&
            state.worktype == WorkType.accountdetailsget) {
          print("${state.dataList}");
          log("Data List properly listed.....");
        }
        if (state.worktype == Statetype.error &&
            state.worktype == WorkType.accountdetailsget) {
          CustomQuickAlert.error(
            lottieAsset: "assets/lottie/error.json",
            titleColor: ColorConstants.PrimaryColor,
            confirmBtnColor: ColorConstants.PrimaryColor,
            title: 'Error',
            message: state.msg,
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.grey[50],

        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.grey[50],
          centerTitle: false,
          title: CommonText(
            text: "Overview",
            Tstyle: GoogleFonts.inter(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
        ),

        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {
                  return SizedBox(
                    height: 130,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: state.dataList.length + 1,
                            itemBuilder: (context, index) {
                              if (index == state.dataList.length) {
                                return Padding(
                                  padding: const EdgeInsets.only(right: 12),
                                  child: addAccountWidget(
                                    onTapped: () => context.push('/addaccount'),
                                  ),
                                );
                              }
                              final account = state.dataList[index];
                              return Padding(
                                padding: const EdgeInsets.only(right: 12),
                                child: AccountWidget(
                                  title: account.name,
                                  rupesstitle: "₹ ${account.amount}",
                                ),
                              );
                            },
                          ),
                        ),
                        // addAccountWidget(
                        //   onTapped: () => context.push('/addaccount'),
                        // ),
                      ],
                    ),
                  );
                },
              ),
              25.0.h,

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: ExpenseWidget(
                      title: "Income",
                      rupesstitle: "₹ 12,340",
                    ),
                  ),
                  15.0.w,
                  Expanded(
                    child: ExpenseWidget(
                      title: "Expense",
                      rupesstitle: "₹ 5,670",
                    ),
                  ),
                ],
              ),
              30.0.h,
              CommonText(
                text: "Latest Entries",
                Tstyle: GoogleFonts.inter(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              10.0.h,
              // Empty placeholder (can be replaced with BLoC list)
              Center(
                child: CommonText(
                  text: "No recent entries",
                  Tstyle: GoogleFonts.inter(
                    fontSize: 15,
                    color: Colors.grey[600],
                  ),
                ),
              ),
            ],
          ),
        ),

        // Floating Add Button
        floatingActionButton: FloatingActionButton(
          backgroundColor: ColorConstants.PrimaryColor,
          elevation: 4,
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (context) {
                return Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: BlocBuilder<HomeBloc, HomeState>(
                    builder: (context, state) {
                      return Column(
                        children: [
                          RadioGroup<EntryType>(
                            onChanged: (value) {
                              context.read<HomeBloc>().add(
                                HomeEvent.checkBoxEntry(value!),
                              );
                            },
                            child: Row(
                              children: [
                                Expanded(
                                  child: RadioListTile<EntryType>(
                                    title: CommonText(
                                      text: "Income",
                                      Tstyle: GoogleFonts.inter(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w700,
                                        color: ColorConstants.PrimaryColor,
                                      ),
                                    ),
                                    value: EntryType.income,
                                    groupValue: state.checboxvalue,
                                  ),
                                ),

                                Expanded(
                                  child: RadioListTile<EntryType>(
                                    title: CommonText(
                                      text: "Expense",
                                      Tstyle: GoogleFonts.inter(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w700,
                                        color: ColorConstants.PrimaryColor,
                                      ),
                                    ),
                                    value: EntryType.expense,
                                    groupValue: state.checboxvalue,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          20.0.h,
                          CommonTextformfield(
                            keyboradtype: TextInputType.number,
                            cntrlr: amount,
                            label: "Amount",
                            icn: Icons.paid,
                            suffixIcn: Icons.calculate,
                            SuffixIcnTapped: () =>   SimpleCalculator(
                                value: 123.45,
                                hideExpression: true,
                                onChanged: (key, value, expression) {
                                 
                                },
                                theme: const CalculatorThemeData(
                                  displayColor: Colors.black,
                                  displayStyle: const TextStyle(
                                    fontSize: 80,
                                    color: Colors.yellow,
                                  ),
                                ),
                              )
                          ),
                          20.0.h,
                          CategoryTextformfield(
                            cntrlr: category,
                            label: "Choose a Category",
                            suffixIcn: Icons.arrow_forward_ios,
                            ontap: () {
                              context.push('/category');
                            },
                          ),
                          25.0.h,
                          CommonTextformfield(
                            cntrlr: note,
                            label: "Note(optional)",
                          ),
                          25.0.h,
                          CategoryTextformfield(
                            cntrlr: date,
                            label: "Choose a Date",
                            suffixIcn: Icons.calendar_month,
                            ontap: () {},
                          ),
                          25.0.h,
                          Commonbutton(buttontitle: "SAVE"),
                        ],
                      );
                    },
                  ),
                );
              },
            );
          },
          child: const Icon(Icons.add, size: 30, color: Colors.white),
        ),

        floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,

        bottomNavigationBar: Container(
          height: 85,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                blurRadius: 10,
                color: Colors.black12.withOpacity(0.08),
                offset: const Offset(0, -1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
