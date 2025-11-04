import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/widgets/Bar_Chart/Bar_graph.dart';
import 'package:dogsquad/view/widgets/common_methods.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WalkingScreen extends StatefulWidget {
  const WalkingScreen({super.key});

  @override
  State<WalkingScreen> createState() => _WalkingScreenState();
}

class _WalkingScreenState extends State<WalkingScreen> {
  bool activeCheck = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: backgroundColor,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: SvgPicture.asset(
            AppAssets.appBarIcon,
            fit: BoxFit.scaleDown,
          ),
        ),
        title: Text(
          "Walking",
          style:
              TextStyle(fontWeight: bold, fontSize: 24.sp, color: blackColor),
        ),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.only(
          top: 0.030.sh,
        ),
        height: Get.height,
        width: Get.width,
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(50.r),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 0.032.sh,
            vertical: 0.040.sh,
          ),
          child: ListView(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    "Week",
                    style: TextStyle(
                        fontSize: 18.sp,
                        color: activeCheck ? grayColor : themeColor2,
                        fontWeight: FontWeight.w500),
                  ),
                  Text(
                    "Month",
                    style: TextStyle(
                        fontSize: 18.sp,
                        color: activeCheck ? themeColor2 : grayColor,
                        fontWeight: FontWeight.w500),
                  ),
                  Text(
                    "Year",
                    style: TextStyle(
                        fontSize: 18.sp,
                        color: activeCheck ? themeColor2 : grayColor,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              24.h.verticalSpace,
              Row(
                children: [
                  Container(
                    alignment: Alignment.center,
                    height: 76.h,
                    width: 370.w,
                    color: const Color(0xffFFF4F6),
                    child: const Text(
                      'Thur, Dec 1st - Fri, Dec 8th',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  )
                ],
              ),
              18.h.verticalSpace,
              SizedBox(width: 351.w, height: 215.h, child: BarGraph()),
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
      ),
      bottomNavigationBar: Container(
        height: 136.h,
        width: Get.width,
        color: whiteColor,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 64.w, vertical: 40.h),
          child: GestureDetector(
            onTap: () {
              walkDialogue(context);
            },
            child: SizedBox(
              height: 58.h,
              width: 300.w,
              child: const Button1(title: "Enter Walking Distance"),
            ),
          ),
        ),
      ),
    );
  }
}
