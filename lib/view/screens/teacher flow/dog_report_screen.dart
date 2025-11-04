import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/models/exercise_model.dart';
import 'package:dogsquad/view/widgets/common_methods.dart';
import 'package:dogsquad/view/widgets/walk_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/app_assets.dart';
import '../../widgets/custom_button_widget.dart';
import 'commands_screen.dart';

class DogReportScreen extends StatefulWidget {
  const DogReportScreen({super.key});

  @override
  State<DogReportScreen> createState() => _DogReportScreenState();
}

class _DogReportScreenState extends State<DogReportScreen> {
  List<CheckModel> commandList = [
    CheckModel(title: 'Sit'),
    CheckModel(title: 'Stay'),
    CheckModel(title: 'Down'),
    CheckModel(title: 'Come'),
    CheckModel(title: 'Heel'),
    CheckModel(title: 'Off'),
    CheckModel(title: 'Drop it'),
    CheckModel(title: 'Fetch'),
    CheckModel(title: 'Wait'),
    CheckModel(title: 'Quiet'),
    CheckModel(title: 'Place'),
    CheckModel(title: 'Stand'),
  ];
  bool isChecked = true;
  bool isChecked2 = true;

  @override
  Widget build(BuildContext context) {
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
          "Dog Report",
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: bold,
            color: blackColor,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.only(top: 0.030.sh),
        padding: EdgeInsets.only(top: 32.h),
        height: Get.height,
        width: Get.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(topRight: Radius.circular(50.r)),
          color: whiteColor,
        ),
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          children: [
            ListView.builder(
              physics: const ClampingScrollPhysics(),
              itemCount: exRoutineList.length,
              shrinkWrap: true,
              itemBuilder: (context, index) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 380.w,
                    padding: EdgeInsets.symmetric(
                        horizontal: 24.w, vertical: 0.024.sh),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(4.r, 16.r),
                          color: grayColor.withOpacity(0.2.r),
                          blurRadius: 24.r,
                        )
                      ],
                      color: themeColor3,
                      borderRadius: BorderRadius.all(
                        Radius.circular(30.r),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          exRoutineList[index].exercise,
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: bold,
                          ),
                        ),
                        8.h.verticalSpace,
                        Text(
                          exRoutineList[index].week,
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: blackColor,
                          ),
                        ),
                        8.h.verticalSpace,
                        Text(
                          exRoutineList[index].date,
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: blackColor,
                            fontWeight: bold,
                          ),
                        ),
                        8.h.verticalSpace,
                        Text(
                          exRoutineList[index].text,
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: blackColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  24.h.verticalSpace,
                ],
              ),
            ),
            Center(
              child: Text(
                "Commands",
                style: TextStyle(
                  fontSize: 24.sp,
                  color: blackColor,
                  fontWeight: bold,
                ),
              ),
            ),
            24.h.verticalSpace,
            GridView.builder(
              physics: const ClampingScrollPhysics(),
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                mainAxisExtent: 40.r,
                // crossAxisSpacing: 200.r,
                crossAxisCount: 2,
              ),
              itemCount: commandList.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return CustomCheckBox(
                  showDivider: index < commandList.length - 2,
                  index: index,
                  command: commandList[index],
                );
              },
            ),
            24.h.verticalSpace,
            Center(
              child: Text(
                AppStrings.assessments,
                style: TextStyle(
                  fontSize: 24.sp,
                  color: blackColor,
                  fontWeight: bold,
                ),
              ),
            ),
            24.h.verticalSpace,
            GridView.builder(
              physics: const ClampingScrollPhysics(),
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                mainAxisExtent: 40.r,
                // crossAxisSpacing: 200.r,
                crossAxisCount: 2,
              ),
              itemCount: commandList.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return CustomCheckBox(
                  showDivider: index < commandList.length - 2,
                  index: index,
                  command: commandList[index],
                );
              },
            ),
            24.h.verticalSpace,
            Center(
              child: Text(
                AppStrings.habits,
                style: TextStyle(
                  fontSize: 24.sp,
                  color: blackColor,
                  fontWeight: bold,
                ),
              ),
            ),
            24.h.verticalSpace,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isChecked2 = !isChecked2;
                        });
                      },
                      child: Container(
                        height: 20.h,
                        width: 20.w,
                        decoration: BoxDecoration(
                          color: whiteColor,
                          border: Border.all(width: 1.5.w, color: themeColor2),
                          borderRadius: BorderRadius.all(
                            Radius.circular(5.r),
                          ),
                        ),
                        child: isChecked2
                            ? Icon(
                                Icons.check,
                                color: themeColor2,
                                size: 15.r,
                              )
                            : null,
                      ),
                    ),
                  ],
                ),
                16.w.horizontalSpace,
                Column(
                  children: [Text(AppStrings.dummyText4)],
                ),
              ],
            ),
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isChecked = !isChecked;
                        });
                      },
                      child: Container(
                        height: 20.h,
                        width: 20.w,
                        decoration: BoxDecoration(
                          color: whiteColor,
                          border: Border.all(width: 1.5.w, color: themeColor2),
                          borderRadius: BorderRadius.all(
                            Radius.circular(5.r),
                          ),
                        ),
                        child: isChecked
                            ? Icon(
                                Icons.check,
                                color: themeColor2,
                                size: 15.r,
                              )
                            : null,
                      ),
                    ),
                  ],
                ),
                16.w.horizontalSpace,
                Column(
                  children: [Text(AppStrings.dummyText4)],
                ),
              ],
            ),
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
            10.h.verticalSpace,
            Center(
              child: Text(
                "Walks",
                style: TextStyle(
                  fontSize: 24.sp,
                  color: blackColor,
                  fontWeight: bold,
                ),
              ),
            ),
            24.h.verticalSpace,
            const WalkContainer(
                when: "Today", time: "March 24,2023", duration: "+Walking"),
            24.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "This week:",
                  style: TextStyle(
                      fontSize: 16.sp, color: grayColor, fontWeight: bold),
                ),
                Text(
                  "  5,6 Km",
                  style: TextStyle(
                      fontSize: 16.sp, color: themeColor2, fontWeight: bold),
                ),
              ],
            ),
            24.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Today",
                  style: TextStyle(
                      fontSize: 16.sp, color: grayColor, fontWeight: bold),
                ),
                Text(
                  "5,6 Km >",
                  style: TextStyle(
                      fontSize: 16.sp, color: themeColor2, fontWeight: bold),
                ),
              ],
            ),
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
            24.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Wednesday",
                  style: TextStyle(
                      fontSize: 16.sp, color: grayColor, fontWeight: bold),
                ),
                Text(
                  "1,2 Km >",
                  style: TextStyle(
                      fontSize: 16.sp, color: themeColor2, fontWeight: bold),
                ),
              ],
            ),
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
            24.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Thursday",
                  style: TextStyle(
                      fontSize: 16.sp, color: grayColor, fontWeight: bold),
                ),
                Text(
                  "2,6 Km >",
                  style: TextStyle(
                      fontSize: 16.sp, color: themeColor2, fontWeight: bold),
                ),
              ],
            ),
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
            24.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Friday",
                  style: TextStyle(
                      fontSize: 16.sp, color: grayColor, fontWeight: bold),
                ),
                Text(
                  "4,5 Km >",
                  style: TextStyle(
                      fontSize: 16.sp, color: themeColor2, fontWeight: bold),
                ),
              ],
            ),
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
            24.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Saturday",
                  style: TextStyle(
                      fontSize: 16.sp, color: grayColor, fontWeight: bold),
                ),
                Text(
                  "1,9 Km >",
                  style: TextStyle(
                      fontSize: 16.sp, color: themeColor2, fontWeight: bold),
                ),
              ],
            ),
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
            24.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Sunday",
                  style: TextStyle(
                      fontSize: 16.sp, color: grayColor, fontWeight: bold),
                ),
                Text(
                  "0.6 Km >",
                  style: TextStyle(
                      fontSize: 16.sp, color: themeColor2, fontWeight: bold),
                ),
              ],
            ),
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 0.232.sh,
        width: Get.width,
        color: whiteColor,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: 56.h,
                    width: 182.w,
                    child: const Button2(title: "Download PDF"),
                  ),
                  SizedBox(
                    height: 56.h,
                    width: 182.w,
                    child: const Button1(title: "Print"),
                  ),
                ],
              ),
              24.h.verticalSpace,
              GestureDetector(
                onTap: () {
                  reportDialogue(context);
                },
                child: SizedBox(
                  height: 56.h,
                  width: 300.w,
                  child: const Button1(title: "Send report to NPO"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
