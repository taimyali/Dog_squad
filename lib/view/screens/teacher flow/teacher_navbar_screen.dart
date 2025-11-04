import 'dart:developer';

import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/screens/teacher%20flow/teacher_home.dart';
import 'package:dogsquad/view/screens/teacher%20flow/teacher_notification_screen.dart';
import 'package:dogsquad/view/screens/teacher%20flow/teacher_setting_screen.dart';
import 'package:dogsquad/view/screens/teacher%20flow/teacher_sidebar_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/app_assets.dart';
import '../../core/app_strings.dart';

class TeacherNavBarScreen extends StatefulWidget {
  final int initalPage;
  const TeacherNavBarScreen({super.key, this.initalPage = 0});

  @override
  State<TeacherNavBarScreen> createState() => _TeacherNavBarScreenState();
}

class _TeacherNavBarScreenState extends State<TeacherNavBarScreen> {
  int isHome = 0;
  @override
  void initState() {
    isHome = widget.initalPage;
    log(isHome.toString());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // extendBodyBehindAppBar: isHome == 0 ? true : false,
      backgroundColor: backgroundColor,
      appBar: isHome == 0
          ? AppBar(
              toolbarHeight: 72.h,
              surfaceTintColor: backgroundColor,
              backgroundColor: backgroundColor,
              leading: GestureDetector(
                onTap: () => Get.to(const TeacherSideBarScreen()),
                child: SvgPicture.asset(
                  AppAssets.drawerIcon,
                  fit: BoxFit.scaleDown,
                ),
              ),
              title: Padding(
                padding: EdgeInsets.only(top: 9.h),
                child: Image.asset(
                  AppAssets.logo,
                  width: 94.w,
                  height: 65.h,
                ),
              ),
              centerTitle: true,
            )
          : isHome == 1
              ? AppBar(
                  backgroundColor: backgroundColor,
                  leading: GestureDetector(
                    onTap: () {
                      Get.to(const TeacherSideBarScreen());
                    },
                    child: SvgPicture.asset(
                      AppAssets.drawerIcon,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                  title: Text(
                    "Notifications",
                    style: TextStyle(
                        fontSize: 24.sp, color: blackColor, fontWeight: bold),
                  ),
                  centerTitle: true,
                )
              : AppBar(
                  backgroundColor: backgroundColor,
                  leading: GestureDetector(
                    onTap: () => Get.to(const TeacherSideBarScreen()),
                    child: SvgPicture.asset(
                      AppAssets.drawerIcon,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                  title: Text(
                    AppStrings.settings,
                    style: TextStyle(
                        fontSize: 24.sp, color: blackColor, fontWeight: bold),
                  ),
                  centerTitle: true,
                  actions: [
                    GestureDetector(
                      onTap: () {
                        Get.offAll(() => const TeacherNavBarScreen(
                              initalPage: 1,
                            ));
                      },
                      child: SvgPicture.asset(AppAssets.bellIcon),
                    ),
                    16.w.horizontalSpace,
                  ],
                ),
      body: isHome == 0
          ? const TeacherHome()
          : isHome == 1
              ? const TeacherNotificatonScreen()
              : const TeacherSettingScreen(),
      bottomSheet: Container(
        height: 173.h,
        color: isHome == 0
            ? whiteColor
            : isHome == 1
                ? whiteColor.withOpacity(0.7.r)
                : whiteColor,
        width: Get.width,
        child: Container(
          padding: EdgeInsets.only(
              bottom: 0.032.sh, left: 40.w, right: 40.w, top: 40.h),
          child: Container(
            height: 95.h,
            width: 348.w,
            decoration: BoxDecoration(
              color: whiteColor,
              boxShadow: [
                BoxShadow(
                  offset: Offset(4.r, 8.r),
                  color: grayColor.withOpacity(0.3.r),
                  blurRadius: 24.r,
                ),
              ],
              borderRadius: BorderRadius.all(
                Radius.circular(20.r),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isHome = 1;
                      });
                    },
                    child: isHome == 1
                        ? Container(
                            padding: EdgeInsets.all(10.r),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  offset: Offset(0.r, 2.r),
                                  color: themeColor2.withOpacity(0.25.r),
                                  blurRadius: 10.r,
                                )
                              ],
                            ),
                            child: SvgPicture.asset(
                              AppAssets.bellIconFilled,
                              height: 25.h,
                            ),
                          )
                        : Container(
                            padding: EdgeInsets.all(10.r),
                            child: SvgPicture.asset(
                              AppAssets.bellIcon,
                              colorFilter: const ColorFilter.mode(
                                  grayColor, BlendMode.srcIn),
                              height: 25.h,
                            ),
                          ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isHome = 0;
                      });
                    },
                    child: Container(
                      height: 0.063.sh,
                      width: 63.w,
                      padding: EdgeInsets.all(16.r),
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
                      child: SvgPicture.asset(
                        AppAssets.homeFilledIcon,
                        colorFilter:
                            const ColorFilter.mode(whiteColor, BlendMode.srcIn),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(
                        () {
                          isHome = 2;
                        },
                      );
                    },
                    child: isHome == 2
                        ? Container(
                            padding: EdgeInsets.all(10.r),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  offset: Offset(0.r, 2.r),
                                  color: themeColor2.withOpacity(0.25.r),
                                  blurRadius: 10.r,
                                )
                              ],
                            ),
                            child: SvgPicture.asset(
                              AppAssets.settingFilledIcon,
                              height: 25.h,
                            ),
                          )
                        : Container(
                            padding: EdgeInsets.all(10.r),
                            child: SvgPicture.asset(
                              AppAssets.settingIcon,
                              height: 25.h,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
