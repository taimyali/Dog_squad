import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/widgets/auth_textfield_widget.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/app_assets.dart';

class CustomFormScreen extends StatefulWidget {
  const CustomFormScreen({super.key});

  @override
  State<CustomFormScreen> createState() => _CustomFormScreenState();
}

class _CustomFormScreenState extends State<CustomFormScreen> {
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
          "Custom Form",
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
            Text(
              "Commands",
              style: TextStyle(
                fontSize: 24.sp,
                color: blackColor,
                fontWeight: bold,
              ),
            ),
            16.h.verticalSpace,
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
                hint: "Stay",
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
                widthh: double.infinity,
                isPassword: false,
                hint: "Quiet",
              ),
            ),
            24.h.verticalSpace,
            Text(
              AppStrings.assessments,
              style: TextStyle(
                fontSize: 24.sp,
                color: blackColor,
                fontWeight: bold,
              ),
            ),
            16.h.verticalSpace,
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
                hint: "Physical Health",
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
                widthh: double.infinity,
                isPassword: false,
                hint: "Behavioral",
              ),
            ),
            24.h.verticalSpace,
            Text(
              AppStrings.habits,
              style: TextStyle(
                fontSize: 24.sp,
                color: blackColor,
                fontWeight: bold,
              ),
            ),
            16.h.verticalSpace,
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
                hint: "Barking",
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
                widthh: double.infinity,
                isPassword: false,
                hint: "Licking",
              ),
            ),
            16.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  height: 24.h,
                  width: 24.w,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 10.r),
                        color: grayColor.withOpacity(0.7.r),
                        blurRadius: 24.r,
                      ),
                    ],
                    shape: BoxShape.circle,
                    color: themeColor,
                  ),
                  child: Icon(
                    Icons.add,
                    color: whiteColor,
                    size: 15.r,
                  ),
                ),
                8.w.horizontalSpace,
                Text(
                  "Add Field",
                  style: TextStyle(fontSize: 16.sp),
                )
              ],
            ),
            20.h.verticalSpace
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 136.h,
        width: Get.width,
        color: whiteColor,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 64.w, vertical: 40.h),
          child: GestureDetector(
            onTap: () => Get.back(),
            child: SizedBox(
              height: 56.h,
              width: 300.w,
              child: const Button1(title: "Save"),
            ),
          ),
        ),
      ),
    );
  }
}
