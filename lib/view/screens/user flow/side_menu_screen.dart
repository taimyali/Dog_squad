import 'package:dogsquad/controller/drawer_controller.dart';
import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/screens/user%20flow/dog_report.dart';
import 'package:dogsquad/view/screens/user%20flow/profile_screen.dart';
import 'package:dogsquad/view/screens/user%20flow/user_navbar_screen.dart';
import 'package:dogsquad/view/screens/user%20flow/vaccination_history.dart';
import 'package:dogsquad/view/screens/user%20flow/vethistory.dart';
import 'package:dogsquad/view/widgets/common_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SideMenuScreen extends StatefulWidget {
  const SideMenuScreen({super.key});

  @override
  State<SideMenuScreen> createState() => _SideMenuScreenState();
}

class _SideMenuScreenState extends State<SideMenuScreen> {
  NavigatorScreen controller = Get.put(NavigatorScreen());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        height: Get.height,
        width: Get.width,
        decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppAssets.sideMenuImage), fit: BoxFit.fill),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                0.090.sh.verticalSpace,
                Padding(
                  padding: EdgeInsets.only(left: 60.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.all(4.r),
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(0, 10.r),
                              color: grayColor.withOpacity(0.3.r),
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
                      79.w.horizontalSpace,
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: Container(
                          padding: EdgeInsets.all(10.r),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: themeColor,
                          ),
                          child: SvgPicture.asset(
                            AppAssets.cancelIcon,
                            fit: BoxFit.scaleDown,
                            height: 15.h,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(right: 50.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      0.016.sh.verticalSpace,
                      Text(
                        AppStrings.name,
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: themeColor,
                          fontWeight: bold,
                        ),
                      ),
                      0.008.sh.verticalSpace,
                      Text(
                        AppStrings.email,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: grayColor.withOpacity(0.7.r),
                        ),
                      ),
                      0.014.sh.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            AppAssets.locationIcon,
                            height: 20.h,
                          ),
                          8.w.horizontalSpace,
                          Text(
                            AppStrings.location,
                            style:
                                TextStyle(color: themeColor2, fontSize: 12.sp),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: 32.w,
                    top: 0.044.sh,
                  ),
                  child: Column(
                    children: [
                      GetBuilder(
                          init: controller,
                          builder: (context) {
                            return GestureDetector(
                              onTap: () {
                                Get.close(1);
                                controller.makeTrue();
                                Get.to(() => const UserNavBarScreen());
                              },
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    AppAssets.homeIcon2,
                                    height: 20.h,
                                  ),
                                  24.w.horizontalSpace,
                                  Text(
                                    "Home",
                                    style: TextStyle(
                                      color: blackColor,
                                      fontSize: 16.sp,
                                      fontWeight: medium,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                      0.024.sh.verticalSpace,
                      GestureDetector(
                        onTap: () {
                          Get.to(() => const ProfileScreen());
                        },
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              AppAssets.personIcon,
                              height: 20.h,
                            ),
                            24.w.horizontalSpace,
                            Text(
                              "Profile",
                              style: TextStyle(
                                color: blackColor,
                                fontSize: 16.sp,
                                fontWeight: medium,
                              ),
                            ),
                          ],
                        ),
                      ),
                      0.024.sh.verticalSpace,
                      GestureDetector(
                        onTap: () {
                          Get.to(() => const VetHistory());
                        },
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              AppAssets.vetinfoIcon,
                              height: 20.h,
                            ),
                            24.w.horizontalSpace,
                            Text(
                              "Vet Information History",
                              style: TextStyle(
                                color: blackColor,
                                fontSize: 16.sp,
                                fontWeight: medium,
                              ),
                            ),
                          ],
                        ),
                      ),
                      0.024.sh.verticalSpace,
                      GestureDetector(
                        onTap: () {
                          Get.to(() => const VaccinationHistory());
                        },
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              AppAssets.historyIcon,
                              height: 20.h,
                            ),
                            24.w.horizontalSpace,
                            Text(
                              "Vaccination History",
                              style: TextStyle(
                                color: blackColor,
                                fontSize: 16.sp,
                                fontWeight: medium,
                              ),
                            ),
                          ],
                        ),
                      ),
                      0.024.sh.verticalSpace,
                      GestureDetector(
                        onTap: () {
                          Get.to(() => const UserDogReport());
                        },
                        child: Row(
                          children: [
                            Image.asset(
                              AppAssets.dogIcon,
                              height: 24.h,
                            ),
                            24.w.horizontalSpace,
                            Text(
                              "Dog Reports",
                              style: TextStyle(
                                color: blackColor,
                                fontSize: 16.sp,
                                fontWeight: medium,
                              ),
                            ),
                          ],
                        ),
                      ),
                      0.024.sh.verticalSpace,
                      GetBuilder(
                          init: controller,
                          builder: (context) {
                            return GestureDetector(
                              onTap: () {
                                Get.close(1);
                                controller.makeFalse();
                                Get.to(() => const UserNavBarScreen());
                              },
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    AppAssets.settingIcon2,
                                    height: 20.h,
                                  ),
                                  24.w.horizontalSpace,
                                  Text(
                                    "Settings",
                                    style: TextStyle(
                                      color: blackColor,
                                      fontSize: 16.sp,
                                      fontWeight: medium,
                                    ),
                                  )
                                ],
                              ),
                            );
                          }),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(
                bottom: 0.040.sh,
              ),
              child: GestureDetector(
                onTap: () => signOutDialogue(context),
                child: Container(
                  margin: EdgeInsets.only(left: 50.w),
                  height: 0.056.sh,
                  width: 0.72.sw,
                  decoration: BoxDecoration(
                    color: themeColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.r),
                      bottomLeft: Radius.circular(20.r),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        AppAssets.logoutIcon,
                        height: 20.h,
                      ),
                      24.w.horizontalSpace,
                      Text(
                        "Logout",
                        style: TextStyle(
                          color: whiteColor,
                          fontSize: 18.sp,
                          fontWeight: bold,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
