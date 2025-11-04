// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/models/exercise_model.dart';
import 'package:dogsquad/view/screens/teacher%20flow/commands_screen.dart';
import 'package:dogsquad/view/screens/user%20flow/walk_history_screen.dart';
import 'package:dogsquad/view/widgets/walk_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/app_assets.dart';

class UserDogReport extends StatefulWidget {
  const UserDogReport({super.key});

  @override
  State<UserDogReport> createState() => _UserDogReportState();
}

class _UserDogReportState extends State<UserDogReport> {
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
                return CustomUserCheckBox(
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
                return CustomUserCheckBox(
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
                          isChecked = !isChecked;
                        });
                      },
                      child: Container(
                        height: 20.h,
                        width: 20.w,
                        decoration: BoxDecoration(
                          color: whiteColor,
                          border: Border.all(width: 1.5.w, color: greenColor),
                          borderRadius: BorderRadius.all(
                            Radius.circular(5.r),
                          ),
                        ),
                        child: isChecked
                            ? Icon(
                                Icons.check,
                                color: greenColor,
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
                          isChecked2 = !isChecked2;
                        });
                      },
                      child: Container(
                        height: 20.h,
                        width: 20.w,
                        decoration: BoxDecoration(
                          color: whiteColor,
                          border: Border.all(width: 1.5.w, color: greenColor),
                          borderRadius: BorderRadius.all(
                            Radius.circular(5.r),
                          ),
                        ),
                        child: isChecked2
                            ? Icon(
                                Icons.check,
                                color: greenColor,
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
            24.h.verticalSpace,
            Center(
              child: Text(
                "Walk",
                style: TextStyle(
                  fontSize: 24.sp,
                  color: blackColor,
                  fontWeight: bold,
                ),
              ),
            ),
            24.h.verticalSpace,
            GestureDetector(
              onTap: () => Get.to(() => const WalkHistoryScreen()),
              child: const WalkContainer(
                  when: "Morning Walk", time: "6:30pm", duration: "30Min"),
            ),
            24.h.verticalSpace,
            const WalkContainer(
                when: "Afternoon Walk", time: "6:30pm", duration: "30Min"),
            24.h.verticalSpace,
            const WalkContainer(
                when: "Evening Walk", time: "6:30pm", duration: "30Min"),
            30.h.verticalSpace,
          ],
        ),
      ),
    );
  }
}

class CustomUserCheckBox extends StatelessWidget {
  final CheckModel command;
  final int index;
  final bool showDivider;
  const CustomUserCheckBox(
      {super.key,
      required this.command,
      required this.index,
      this.showDivider = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: index.isOdd ? EdgeInsets.only(left: 95.w) : null,
      width: double.infinity,
      decoration: showDivider
          ? BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: grayColor.withOpacity(0.2.r))))
          : null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          StatefulBuilder(builder: (context, _setState) {
            return GestureDetector(
              onTap: () {
                command.isEnabled = !command.isEnabled;

                _setState(() {});
              },
              child: Container(
                  height: 20.h,
                  width: 20.w,
                  decoration: BoxDecoration(
                    color: whiteColor,
                    border: Border.all(width: 1.5.w, color: greenColor),
                    borderRadius: BorderRadius.all(
                      Radius.circular(5.r),
                    ),
                  ),
                  child: command.isEnabled
                      ? Icon(
                          Icons.check_sharp,
                          color: greenColor,
                          size: 15.r,
                        )
                      : const SizedBox()),
            );
          }),
          16.w.horizontalSpace,
          Text(
            command.title.toString(),
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: bold,
              color: blackColor,
            ),
          )
        ],
      ),
    );
  }
}
