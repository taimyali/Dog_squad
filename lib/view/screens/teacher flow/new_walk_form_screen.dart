import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/widgets/auth_textfield_widget.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

import '../../core/app_assets.dart';

class NewWalkFormScreen extends StatefulWidget {
  const NewWalkFormScreen({super.key});

  @override
  State<NewWalkFormScreen> createState() => _NewWalkFormScreenState();
}

class _NewWalkFormScreenState extends State<NewWalkFormScreen> {
  final TextEditingController _date = TextEditingController();
  final TextEditingController _duration = TextEditingController();
  TextEditingController timeinput = TextEditingController();

  @override
  void initState() {
    timeinput.text = ""; //set the initial value of text field
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //text editing controller for text field

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        surfaceTintColor: backgroundColor,
        backgroundColor: backgroundColor,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: SvgPicture.asset(
            AppAssets.appBarIcon,
            fit: BoxFit.scaleDown,
          ),
        ),
        title: Text(
          "New Walk",
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: bold,
            color: blackColor,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
          height: Get.height,
          width: Get.width,
          margin: EdgeInsets.only(top: 0.030.sh),
          padding: EdgeInsets.only(top: 0.032.sh),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.only(topRight: Radius.circular(50.r)),
          ),
          child: ListView(
              physics: const ClampingScrollPhysics(),
              padding: EdgeInsets.symmetric(
                horizontal: 24.w,
              ),
              children: [
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(4.r, 16.r),
                        color: grayColor.withOpacity(0.2.r),
                        blurRadius: 24.r,
                      ),
                    ],
                  ),
                  child: AuthTextField(
                    widthh: double.infinity,
                    isPassword: false,
                    hint: "Evening Walk",
                  ),
                ),
                24.h.verticalSpace,
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(4.r, 16.r),
                        color: grayColor.withOpacity(0.2.r),
                        blurRadius: 24.r,
                      ),
                    ],
                  ),
                  child: AuthTextField(
                    controller: _date,
                    onTap: () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2101),
                      );
                      if (pickedDate != null) {
                        setState(() {
                          _date.text =
                              DateFormat('dd-MM-yyyy').format(pickedDate);
                          // ignore: avoid_print
                          print(_date.text);
                        });
                      }
                    },
                    widthh: double.infinity,
                    isPassword: false,
                    hint: "Date",
                    suffixIcon: SvgPicture.asset(
                      AppAssets.calenderIcon,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                ),
                24.h.verticalSpace,
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(4.r, 16.r),
                        color: grayColor.withOpacity(0.2.r),
                        blurRadius: 24.r,
                      ),
                    ],
                  ),
                  child: AuthTextField(
                    readOnly: true,
                    controller: timeinput,
                    keyboard: TextInputType.number,
                    widthh: double.infinity,
                    isPassword: false,
                    //set it true, so that user will not able to edit text
                    onTap: () async {
                      TimeOfDay? pickedTime = await showTimePicker(
                        initialTime: TimeOfDay.now(),
                        context: context,
                      );

                      if (pickedTime != null) {
                        //output 10:51 PM
                        DateTime parsedTime = DateFormat('HH:mm a')
                            // ignore: use_build_context_synchronously
                            .parse(pickedTime.format(context).toString());
                        //converting to DateTime so that we can further format on different pattern.
                        //output 1970-01-01 22:53:00.000
                        String formattedTime =
                            DateFormat('HH:mm a').format(parsedTime);
                        //output 14:59:00
                        //DateFormat() is from intl package, you can format the time on any pattern you need.

                        setState(() {
                          timeinput.text =
                              formattedTime; //set the value of text field.
                        });
                      } else {}
                    },

                    hint: "Start Time",
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(top: 20.h, right: 28.w),
                      child: Text(
                        "5:30 pm",
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: grayColor.withOpacity(0.7.r),
                        ),
                      ),
                    ),
                  ),
                ),
                19.h.verticalSpace,
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(4.r, 16.r),
                        color: grayColor.withOpacity(0.2.r),
                        blurRadius: 24.r,
                      ),
                    ],
                  ),
                  child: AuthTextField(
                    controller: _duration,
                    keyboard: TextInputType.number,
                    widthh: double.infinity,
                    isPassword: false,
                    hint: "Duration",
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(top: 20.h, right: 28.w),
                      child: Text(
                        "30 min",
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: grayColor.withOpacity(0.7.r),
                        ),
                      ),
                    ),
                  ),
                ),
              ])),
      bottomNavigationBar: Container(
        height: 0.233.sh,
        width: Get.width,
        color: whiteColor,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 64.w, vertical: 40.h),
          child: Column(
            children: [
              GestureDetector(
                onTap: () => Get.back(),
                child: SizedBox(
                  height: 56.h,
                  width: 300.w,
                  child: const Button1(title: "Save"),
                ),
              ),
              23.h.verticalSpace,
              GestureDetector(
                onTap: () => Get.back(),
                child: SizedBox(
                  height: 56.h,
                  width: 300.w,
                  child: const Button2(title: "Cancel"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
