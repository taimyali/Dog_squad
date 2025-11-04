import 'package:dogsquad/view/auth/change_password_screen.dart';
import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/screens/user%20flow/about_app_screen.dart';
import 'package:dogsquad/view/screens/user%20flow/enable_location_sceen.dart';
import 'package:dogsquad/view/screens/user%20flow/notification_screen.dart';
import 'package:dogsquad/view/screens/user%20flow/privacy_policy_screen.dart';
import 'package:dogsquad/view/screens/user%20flow/terms_and_condition_screen.dart';
import 'package:dogsquad/view/widgets/common_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class TeacherSettingScreen extends StatefulWidget {
  const TeacherSettingScreen({super.key});

  @override
  State<TeacherSettingScreen> createState() => _TeacherSettingScreenState();
}

class _TeacherSettingScreenState extends State<TeacherSettingScreen> {
  bool myBool = false;
  bool myBool2 = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: 0.030.sh,
      ),
      height: Get.height,
      width: Get.width,
      decoration: BoxDecoration(
        // boxShadow: [
        //   BoxShadow(
        //     offset: Offset(0, -2.r),
        //     color: grayColor.withOpacity(0.1.r),
        //     blurRadius: 32.r,
        //   )
        // ],
        color: whiteColor,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(50.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 34.w, vertical: 0.039.sh),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      AppAssets.bellIcon,
                      height: 20.h,
                      // ignore: deprecated_member_use
                      color: themeColor2,
                    ),
                    24.w.horizontalSpace,
                    GestureDetector(
                      onTap: () {
                        Get.to(() => const NotificatonScreen());
                      },
                      child: Text(
                        "Notifications",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: medium,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            spreadRadius: -2.r,
                            blurRadius: 25.r,
                            offset: Offset(4.r, 4.r),
                            color: grayColor.withOpacity(0.2.r),
                          )
                        ],
                      ),
                      child: Transform.scale(
                        scale: 0.8.r,
                        child: CupertinoSwitch(
                          thumbColor: myBool2 ? themeColor2 : grayColor,
                          trackColor: whiteColor,
                          activeColor: whiteColor,
                          value: myBool2,
                          onChanged: (value) {
                            setState(
                              () {
                                myBool2 = value;
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            0.010.sh.verticalSpace,
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
            0.010.sh.verticalSpace,
            GestureDetector(
              onTap: () => Get.to(() => const EnableLocationScreen()),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.locationIcon,
                        height: 20.h,
                      ),
                      24.w.horizontalSpace,
                      Text(
                        "Location",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: medium,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              spreadRadius: -2.r,
                              blurRadius: 25.r,
                              offset: Offset(4.r, 4.r),
                              color: grayColor.withOpacity(0.2.r),
                            )
                          ],
                        ),
                        child: Transform.scale(
                          scale: 0.8.r,
                          child: CupertinoSwitch(
                            thumbColor: myBool ? themeColor2 : grayColor,
                            trackColor: whiteColor,
                            activeColor: whiteColor,
                            value: myBool,
                            onChanged: (v) {
                              setState(
                                () {
                                  myBool = v;
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            0.010.sh.verticalSpace,
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
            0.024.sh.verticalSpace,
            GestureDetector(
              onTap: () => Get.to(() => const TermsAndConditionScreen()),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.listIcon,
                        height: 20.h,
                      ),
                      24.w.horizontalSpace,
                      Text(
                        "Terms & Conditions",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: medium,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [SvgPicture.asset(AppAssets.leftIcon)],
                  ),
                ],
              ),
            ),
            0.024.sh.verticalSpace,
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
            0.024.sh.verticalSpace,
            GestureDetector(
              onTap: () => Get.to(() => const PrivacyPolicyScreen()),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.privList,
                        height: 20.h,
                      ),
                      24.w.horizontalSpace,
                      Text(
                        AppStrings.privPol,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: medium,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [SvgPicture.asset(AppAssets.leftIcon)],
                  ),
                ],
              ),
            ),
            0.024.sh.verticalSpace,
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
            0.024.sh.verticalSpace,
            GestureDetector(
              onTap: () => Get.to(() => const ChangePasswordScreen()),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.lock,
                        height: 20.h,
                      ),
                      24.w.horizontalSpace,
                      Text(
                        AppStrings.changePass,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: medium,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [SvgPicture.asset(AppAssets.leftIcon)],
                  ),
                ],
              ),
            ),
            0.024.sh.verticalSpace,
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
            0.024.sh.verticalSpace,
            GestureDetector(
              onTap: () => Get.to(() => const AboutAppScreen()),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.profileIcon,
                        height: 20.h,
                      ),
                      24.w.horizontalSpace,
                      Text(
                        AppStrings.aboutApp,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: medium,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [SvgPicture.asset(AppAssets.leftIcon)],
                  ),
                ],
              ),
            ),
            0.024.sh.verticalSpace,
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
            0.024.sh.verticalSpace,
            GestureDetector(
              onTap: () => deleteDialogue(context),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.deleteIcon,
                        // ignore: deprecated_member_use
                        color: themeColor2,
                        height: 22.h,
                      ),
                      24.w.horizontalSpace,
                      Text(
                        "Delete Account",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: medium,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [SvgPicture.asset(AppAssets.leftIcon)],
                  ),
                ],
              ),
            ),
            0.024.sh.verticalSpace,
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
          ],
        ),
      ),
    );
  }
}
