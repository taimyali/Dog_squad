import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/screens/teacher%20flow/assessments_screen.dart';
import 'package:dogsquad/view/screens/teacher%20flow/commands_screen.dart';
import 'package:dogsquad/view/screens/teacher%20flow/custom_form_screen.dart';
import 'package:dogsquad/view/screens/teacher%20flow/habits_screen.dart';
import 'package:dogsquad/view/screens/teacher%20flow/new_walk_form_screen.dart';
import 'package:dogsquad/view/screens/teacher%20flow/new_walk_screen.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weekly_date_picker/weekly_date_picker.dart';

import '../../widgets/radial_guage.dart';

class TrainingTrackingScreen extends StatefulWidget {
  const TrainingTrackingScreen({super.key});

  @override
  State<TrainingTrackingScreen> createState() => _TrainingTrackingScreenState();
}

class _TrainingTrackingScreenState extends State<TrainingTrackingScreen> {
  DateTime _selectedDay = DateTime.now();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        surfaceTintColor: backgroundColor,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: SvgPicture.asset(
            AppAssets.appBarIcon,
            fit: BoxFit.scaleDown,
          ),
        ),
        title: Text(
          "Training Tracking",
          style: TextStyle(
            fontSize: 24.sp,
            color: blackColor,
            fontWeight: bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        height: Get.height,
        width: Get.width,
        margin: EdgeInsets.only(top: 0.032.sh),
        padding: EdgeInsets.only(top: 0.032.sh),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(50.r),
          ),
        ),
        child: ListView(
          padding: EdgeInsets.only(left: 24.w, right: 24.w, bottom: 0.032.sh),
          children: [
            Container(
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    offset: Offset(4.r, 16.r),
                    color: grayColor.withOpacity(0.2.r),
                    blurRadius: 24.r,
                  ),
                ],
                borderRadius: BorderRadius.all(
                  Radius.circular(30.r),
                ),
              ),
              child: WeeklyDatePicker(
                selectedDay: _selectedDay,
                changeDay: (value) => setState(() {
                  _selectedDay = value;
                }),
                enableWeeknumberText: false,
                weeknumberColor: themeColor2,
                weeknumberTextColor: Colors.white,
                backgroundColor: whiteColor,
                weekdayTextColor: blackColor,
                digitsColor: blackColor,
                selectedBackgroundColor: themeColor2,
                weekdays: const ["M", "T", "W", "Th", "F", "S", "S"],
                daysInWeek: 7,
              ),
            ),
            16.h.verticalSpace,
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
              decoration: BoxDecoration(
                color: themeColor3,
                borderRadius: BorderRadius.all(
                  Radius.circular(30.r),
                ),
                boxShadow: [
                  BoxShadow(
                    offset: Offset(4.r, 16.r),
                    color: grayColor.withOpacity(0.2.r),
                    blurRadius: 24.r,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 93.h,
                        width: 93.w,
                        child: const RadialGuage(),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "Today",
                        style: TextStyle(
                          fontSize: 24.sp,
                          color: blackColor,
                          fontWeight: bold,
                        ),
                      ),
                      8.h.verticalSpace,
                      Text(
                        "March 24, 2023",
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: blackColor,
                        ),
                      ),
                      10.h.verticalSpace,
                      Text(
                        "+Walking",
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: blackColor,
                          fontWeight: bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            0.023.sh.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 33.w, vertical: 20.h),
              child: GestureDetector(
                onTap: () => Get.to(const NewWalkFormScreen()),
                child: SizedBox(
                  height: 56.h,
                  child: const Button1(title: "+Add New Walk"),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 33.w, vertical: 0.h),
              child: GestureDetector(
                onTap: () => Get.to(const NewWalkScreen()),
                child: SizedBox(
                  height: 56.h,
                  child: const Button1(title: "View Created Walks"),
                ),
              ),
            ),
            0.023.sh.verticalSpace,
            Text(
              "Commands",
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: bold,
                color: blackColor,
              ),
            ),
            0.021.sh.verticalSpace,
            GestureDetector(
              onTap: () => Get.to(() => const DogCommandsScreen()),
              child: Container(
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(4.r, 16.r),
                      color: grayColor.withOpacity(0.2.r),
                      blurRadius: 24.r,
                    ),
                  ],
                  borderRadius: BorderRadius.all(
                    Radius.circular(30.r),
                  ),
                ),
                child: Image.asset(AppAssets.dogImage1),
              ),
            ),
            0.023.sh.verticalSpace,
            Text(
              AppStrings.assessments,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: bold,
                color: blackColor,
              ),
            ),
            0.021.sh.verticalSpace,
            GestureDetector(
              onTap: () => Get.to(() => const AssessmentScreen()),
              child: Container(
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(4.r, 16.r),
                      color: grayColor.withOpacity(0.2.r),
                      blurRadius: 24.r,
                    ),
                  ],
                  borderRadius: BorderRadius.all(
                    Radius.circular(30.r),
                  ),
                ),
                child: Image.asset(AppAssets.dogImage1),
              ),
            ),
            0.023.sh.verticalSpace,
            Text(
              AppStrings.habits,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: bold,
                color: blackColor,
              ),
            ),
            0.021.sh.verticalSpace,
            GestureDetector(
              onTap: () => Get.to(() => const HabitsScreen()),
              child: Container(
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(4.r, 16.r),
                      color: grayColor.withOpacity(0.2.r),
                      blurRadius: 24.r,
                    ),
                  ],
                  borderRadius: BorderRadius.all(
                    Radius.circular(30.r),
                  ),
                ),
                child: Image.asset(AppAssets.dogImage1),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: whiteColor,
        padding: EdgeInsets.symmetric(horizontal: 64.w, vertical: 0.040.sh),
        child: GestureDetector(
          onTap: () => Get.to(() => const CustomFormScreen()),
          child: SizedBox(
            height: 56.h,
            child: const Button1(title: "Custom Form"),
          ),
        ),
      ),
    );
  }
}
