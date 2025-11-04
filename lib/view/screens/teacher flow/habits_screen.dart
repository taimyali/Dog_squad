import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/app_assets.dart';
import '../../widgets/auth_textfield_widget.dart';
import '../../widgets/custom_button_widget.dart';

class HabitsScreen extends StatefulWidget {
  const HabitsScreen({super.key});

  @override
  State<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends State<HabitsScreen> {
  final TextEditingController _barking = TextEditingController();
  final TextEditingController _chewing = TextEditingController();
  final TextEditingController _licking = TextEditingController();
  final TextEditingController _jumping = TextEditingController();
  final TextEditingController _begging = TextEditingController();
  final TextEditingController _marking = TextEditingController();
  final TextEditingController _chasing = TextEditingController();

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
          "Habits",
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
        padding: EdgeInsets.symmetric(vertical: 0.032.sh),
        height: Get.height,
        width: Get.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(topRight: Radius.circular(50.r)),
          color: whiteColor,
        ),
        child: ListView(
          physics: const ClampingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          children: [
            Text(
              "Barking",
              style: TextStyle(
                fontSize: 12.sp,
                color: grayColor.withOpacity(0.7.r),
              ),
            ),
            4.h.verticalSpace,
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      offset: Offset(4.r, 16.r),
                      color: grayColor.withOpacity(0.2.r),
                      blurRadius: 24.r),
                ],
              ),
              child: AuthTextField(
                controller: _barking,
                isPassword: false,
                widthh: double.infinity,
              ),
            ),
            16.h.verticalSpace,
            Text(
              "Chewing",
              style: TextStyle(
                fontSize: 12.sp,
                color: grayColor.withOpacity(0.7.r),
              ),
            ),
            4.h.verticalSpace,
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      offset: Offset(4.r, 16.r),
                      color: grayColor.withOpacity(0.2.r),
                      blurRadius: 24.r),
                ],
              ),
              child: AuthTextField(
                controller: _chewing,
                widthh: double.infinity,
                isPassword: false,
              ),
            ),
            16.h.verticalSpace,
            Text(
              "Licking",
              style: TextStyle(
                fontSize: 12.sp,
                color: grayColor.withOpacity(0.7.r),
              ),
            ),
            4.h.verticalSpace,
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      offset: Offset(4.r, 16.r),
                      color: grayColor.withOpacity(0.2.r),
                      blurRadius: 24.r),
                ],
              ),
              child: AuthTextField(
                controller: _licking,
                isPassword: false,
                widthh: double.infinity,
              ),
            ),
            16.h.verticalSpace,
            Text(
              "Jumping",
              style: TextStyle(
                fontSize: 12.sp,
                color: grayColor.withOpacity(0.7.r),
              ),
            ),
            4.h.verticalSpace,
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      offset: Offset(4.r, 16.r),
                      color: grayColor.withOpacity(0.2.r),
                      blurRadius: 24.r),
                ],
              ),
              child: AuthTextField(
                controller: _jumping,
                isPassword: false,
                widthh: double.infinity,
              ),
            ),
            16.h.verticalSpace,
            Text(
              "Begging",
              style: TextStyle(
                fontSize: 12.sp,
                color: grayColor.withOpacity(0.7.r),
              ),
            ),
            4.h.verticalSpace,
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      offset: Offset(4.r, 16.r),
                      color: grayColor.withOpacity(0.2.r),
                      blurRadius: 24.r),
                ],
              ),
              child: AuthTextField(
                controller: _begging,
                isPassword: false,
                widthh: double.infinity,
              ),
            ),
            16.h.verticalSpace,
            Text(
              "Marking",
              style: TextStyle(
                fontSize: 12.sp,
                color: grayColor.withOpacity(0.7.r),
              ),
            ),
            4.h.verticalSpace,
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      offset: Offset(4.r, 16.r),
                      color: grayColor.withOpacity(0.2.r),
                      blurRadius: 24.r),
                ],
              ),
              child: AuthTextField(
                controller: _marking,
                isPassword: false,
                widthh: double.infinity,
              ),
            ),
            16.h.verticalSpace,
            Text(
              "Chasing",
              style: TextStyle(
                fontSize: 12.sp,
                color: grayColor.withOpacity(0.7.r),
              ),
            ),
            4.h.verticalSpace,
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      offset: Offset(4.r, 16.r),
                      color: grayColor.withOpacity(0.2.r),
                      blurRadius: 24.r),
                ],
              ),
              child: AuthTextField(
                controller: _chasing,
                isPassword: false,
                widthh: double.infinity,
              ),
            ),
            20.h.verticalSpace,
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
