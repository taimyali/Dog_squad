import 'package:dogsquad/controller/drawer_controller.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/screens/user%20flow/dog_details_screen.dart';
import 'package:dogsquad/view/screens/user%20flow/home_screen.dart';
import 'package:dogsquad/view/screens/user%20flow/notification_screen.dart';
import 'package:dogsquad/view/screens/user%20flow/setting_screen.dart';
import 'package:dogsquad/view/screens/user%20flow/side_menu_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/app_assets.dart';
import '../../core/app_strings.dart';

class UserNavBarScreen extends StatefulWidget {
  const UserNavBarScreen({super.key});

  @override
  State<UserNavBarScreen> createState() => _UserNavBarScreenState();
}

class _UserNavBarScreenState extends State<UserNavBarScreen> {
  NavigatorScreen controller = Get.put(NavigatorScreen());
  @override
  void initState() {
    controller.makeTrue();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: controller,
        builder: (context) {
          return Scaffold(
            extendBodyBehindAppBar: controller.isHome ? true : false,
            backgroundColor: backgroundColor,
            appBar: controller.isHome
                ? AppBar(
                    backgroundColor: Colors.transparent,
                    surfaceTintColor: Colors.transparent,
                    leading: GestureDetector(
                      onTap: () {
                        Get.to(() => const SideMenuScreen());
                      },
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 37.h),
                        child: SvgPicture.asset(
                          AppAssets.drawerIcon,
                          // height: 12.h,
                          // width: 26.w,
                          fit: BoxFit.scaleDown,
                          colorFilter: const ColorFilter.mode(
                              whiteColor, BlendMode.srcIn),
                        ),
                      ),
                    ),
                    actions: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isUser == true;
                            Get.to(() => const NotificatonScreen());
                          });
                        },
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 18.h),
                          child: SvgPicture.asset(
                            AppAssets.bellIcon,
                            height: 30.h,
                            width: 24.w,
                            fit: BoxFit.scaleDown,
                            colorFilter: const ColorFilter.mode(
                                whiteColor, BlendMode.srcIn),
                          ),
                        ),
                      ),
                      16.w.horizontalSpace,
                    ],
                  )
                : AppBar(
                    backgroundColor: backgroundColor,
                    leading: GestureDetector(
                      onTap: () {
                        Get.to(() => const SideMenuScreen());
                      },
                      child: SizedBox(
                        width: 12.5.w,
                        child: SvgPicture.asset(
                          AppAssets.drawerIcon,
                          height: 12.h,
                          fit: BoxFit.scaleDown,
                        ),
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
                        onTap: () => Get.to(() => const NotificatonScreen()),
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 20.5.h, top: 20.5.h),
                          child: SvgPicture.asset(AppAssets.bellIcon),
                        ),
                      ),
                      16.w.horizontalSpace,
                    ],
                  ),
            body: controller.isHome
                ? Container(
                    height: 2.sh,
                    color: backgroundColor,
                    child: const HomeScreen())
                : const SettingScreen(),
            bottomSheet: Container(
              height: 173.h,
              color: whiteColor,
              width: Get.width,
              child: Padding(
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
                            controller.makeTrue();
                          },
                          child: controller.isHome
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
                                    AppAssets.homeFilledIcon,
                                    height: 25.h,
                                  ),
                                )
                              : Container(
                                  padding: EdgeInsets.all(10.r),
                                  child: Image.asset(
                                    AppAssets.homeIcon,
                                    height: 25.h,
                                  ),
                                ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.to(() => const DogDetailsScreen());
                          },
                          child: Container(
                            height: 0.063.sh,
                            width: 63.w,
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
                              size: 40.r,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            controller.makeFalse();
                          },
                          child: controller.isHome == false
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
        });
  }
}
