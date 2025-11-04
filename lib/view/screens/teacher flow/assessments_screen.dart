import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/widgets/auth_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/app_assets.dart';
import '../../widgets/custom_button_widget.dart';

class AssessmentScreen extends StatefulWidget {
  const AssessmentScreen({super.key});

  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen> {
  final TextEditingController _physicalHealth = TextEditingController();
  final TextEditingController _behavioral = TextEditingController();
  final TextEditingController _training = TextEditingController();
  final TextEditingController _enviromental = TextEditingController();
  final TextEditingController _emotional = TextEditingController();
  final TextEditingController _socialization = TextEditingController();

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
          "Assessments",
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
              "Physical Health",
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
                controller: _physicalHealth,
                isPassword: false,
                widthh: double.infinity,
              ),
            ),
            16.h.verticalSpace,
            Text(
              "Behavioral",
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
                controller: _behavioral,
                isPassword: false,
                widthh: double.infinity,
              ),
            ),
            16.h.verticalSpace,
            Text(
              "Training",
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
                controller: _training,
                isPassword: false,
                widthh: double.infinity,
              ),
            ),
            16.h.verticalSpace,
            Text(
              "Environmental",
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
                controller: _enviromental,
                isPassword: false,
                widthh: double.infinity,
              ),
            ),
            16.h.verticalSpace,
            Text(
              "Emotional",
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
                controller: _emotional,
                isPassword: false,
                widthh: double.infinity,
              ),
            ),
            16.h.verticalSpace,
            Text(
              "Socialization",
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
                controller: _socialization,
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
