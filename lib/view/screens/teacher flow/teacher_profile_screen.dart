import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/screens/teacher%20flow/edit_teacher_profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class TeacherProfileScreen extends StatefulWidget {
  const TeacherProfileScreen({super.key});

  @override
  State<TeacherProfileScreen> createState() => _TeacherProfileScreenState();
}

class _TeacherProfileScreenState extends State<TeacherProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        actions: [
          GestureDetector(
            onTap: () => Get.to(() => const EditTeacherProfile()),
            child: SvgPicture.asset(AppAssets.editProfile),
          ),
          16.w.horizontalSpace,
        ],
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: SvgPicture.asset(
            AppAssets.appBarIcon,
            fit: BoxFit.scaleDown,
          ),
        ),
        title: Text(
          AppStrings.profile,
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: bold,
            color: blackColor,
          ),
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
            horizontal: 24.w,
            vertical: 0.040.sh,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  padding: EdgeInsets.all(4.r),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 10.r),
                        color: grayColor.withOpacity(0.2.r),
                        blurRadius: 24.r,
                      ),
                    ],
                    shape: BoxShape.circle,
                    border: Border.all(
                      width: 1.w,
                      color: themeColor2,
                    ),
                  ),
                  child: Image.asset(
                    AppAssets.profileImg,
                    height: 144.h,
                    width: 144.w,
                  ),
                ),
              ),
              16.h.verticalSpace,
              Center(
                child: Text(
                  AppStrings.name,
                  style: TextStyle(
                      fontSize: 16.sp, color: themeColor, fontWeight: bold),
                ),
              ),
              8.h.verticalSpace,
              Center(
                child: Text(
                  AppStrings.email,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: grayColor.withOpacity(0.7.r),
                  ),
                ),
              ),
              14.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    AppAssets.locationIcon,
                    height: 20.h,
                  ),
                  9.w.horizontalSpace,
                  Text(
                    AppStrings.location,
                    style: TextStyle(fontSize: 12.sp, color: themeColor2),
                  ),
                ],
              ),
              25.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Name",
                    style: TextStyle(
                        fontSize: 16.sp, color: blackColor, fontWeight: bold),
                  ),
                  Text(
                    "Michael johnson",
                    style: TextStyle(
                        fontSize: 16.sp, color: themeColor2, fontWeight: bold),
                  ),
                ],
              ),
              15.h.verticalSpace,
              Divider(
                color: grayColor,
                height: 0.7.h,
                thickness: 0.3.h,
                indent: 15.w,
                endIndent: 15.w,
              ),
              25.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Email",
                    style: TextStyle(
                        fontSize: 16.sp, color: blackColor, fontWeight: bold),
                  ),
                  Text(
                    "jonasdavid@gmail.com",
                    style: TextStyle(
                        fontSize: 16.sp, color: themeColor2, fontWeight: bold),
                  ),
                ],
              ),
              15.h.verticalSpace,
              Divider(
                color: grayColor,
                height: 0.7.h,
                thickness: 0.3.h,
                indent: 15.w,
                endIndent: 15.w,
              ),
              25.h.verticalSpace,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "About",
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: bold,
                      color: blackColor,
                    ),
                  ),
                  Text(
                    AppStrings.dummyText3,
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: grayColor.withOpacity(0.7.r),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
