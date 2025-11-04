import 'package:dogsquad/view/auth/welcome_back_screen.dart';
import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SegregationScreen extends StatefulWidget {
  const SegregationScreen({super.key});

  @override
  State<SegregationScreen> createState() => _SegregationScreenState();
}

class _SegregationScreenState extends State<SegregationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      body: Container(
        width: Get.height,
        height: Get.height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppAssets.segeragationBgImg),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [
            0.32.sh.verticalSpace,
            Text(
              "Choose who you are",
              style: TextStyle(
                fontSize: 26.sp,
                fontWeight: bold,
                color: blackColor,
              ),
            ),
            0.115.sh.verticalSpace,
            Stack(
              clipBehavior: Clip.none,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.to(() => const WelcomeBackScreen());
                    setState(() {
                      isUser = true;
                    });
                  },
                  child: Container(
                    width: 338.w,
                    height: 83.h,
                    padding: EdgeInsets.only(left: 52.w),
                    decoration: BoxDecoration(
                      border: Border.all(width: 3.w, color: themeColor),
                      borderRadius: BorderRadius.all(Radius.circular(23.r)),
                    ),
                    child: Center(
                        child: Text(
                      "User",
                      style: TextStyle(
                        fontSize: 27.sp,
                        fontWeight: bold,
                        color: themeColor,
                      ),
                    )),
                  ),
                ),
                Positioned(
                  left: 48.w,
                  bottom: 2.h,
                  child: SvgPicture.asset(AppAssets.userIcon),
                ),
              ],
            ),
            0.08.sh.verticalSpace,
            Stack(
              clipBehavior: Clip.none,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.to(() => const WelcomeBackScreen());
                    setState(() {
                      isUser = false;
                    });
                  },
                  child: Container(
                    width: 338.w,
                    height: 83.h,
                    padding: EdgeInsets.only(left: 92.w),
                    decoration: BoxDecoration(
                      border: Border.all(width: 3.w, color: themeColor),
                      borderRadius: BorderRadius.all(Radius.circular(23.r)),
                    ),
                    child: Center(
                      child: Text(
                        "Teacher",
                        style: TextStyle(
                          fontSize: 27.sp,
                          fontWeight: bold,
                          color: themeColor,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 35.w,
                  bottom: 2.h,
                  child: SvgPicture.asset(AppAssets.teacherIcon),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
