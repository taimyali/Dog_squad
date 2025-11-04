import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EnableLocationScreen extends StatefulWidget {
  const EnableLocationScreen({super.key});

  @override
  State<EnableLocationScreen> createState() => _EnableLocationScreenState();
}

class _EnableLocationScreenState extends State<EnableLocationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: SvgPicture.asset(
            AppAssets.appBarIcon,
            fit: BoxFit.scaleDown,
          ),
        ),
        title: Text(
          "Location",
          style:
              TextStyle(fontSize: 24.sp, color: blackColor, fontWeight: bold),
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
          padding: EdgeInsets.symmetric(horizontal: 42.w),
          child: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // 0.035.sh.verticalSpace,
                0.024.sh.verticalSpace,
                Text(
                  "Access Your Location",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: themeColor2,
                  ),
                ),
                // 0.030.sh.verticalSpace,
                SvgPicture.asset(
                  AppAssets.locationImage,
                ),
                Text(
                  "Please allow us to access your\nlocation services.",
                  style: TextStyle(fontSize: 16.sp),
                  textAlign: TextAlign.center,
                ),
                0.010.sh.verticalSpace,
                SizedBox(
                  height: 56.h,
                  width: 226.w,
                  child: const Button2(title: "Only While Using"),
                ),
                // 0.024.sh.verticalSpace,
                SizedBox(
                  height: 56.h,
                  width: 300.h,
                  child: const Button1(title: "Enable Location Service"),
                ),
                // 0.024.sh.verticalSpace,
                SizedBox(
                  height: 56.h,
                  width: 140.w,
                  child: const Button2(title: "Deny"),
                ),
                0.024.sh.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
