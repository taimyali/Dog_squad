// ignore_for_file: unused_element

import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PerformanceDetailsScreen extends StatefulWidget {
  const PerformanceDetailsScreen({super.key});

  @override
  State<PerformanceDetailsScreen> createState() =>
      _PerformanceDetailsScreenState();
}

class _PerformanceDetailsScreenState extends State<PerformanceDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: backgroundColor,
        title: Text(
          "Details",
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: bold,
            color: blackColor,
          ),
        ),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: SvgPicture.asset(
            AppAssets.appBarIcon,
            fit: BoxFit.scaleDown,
          ),
        ),
      ),
      body: ListView(
        physics: const ClampingScrollPhysics(),
        children: [
          Container(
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
              padding:
                  EdgeInsets.symmetric(horizontal: 24.w, vertical: 0.040.sh),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "History",
                    style: TextStyle(
                      fontSize: 24.h.sp,
                      fontWeight: bold,
                      color: blackColor,
                    ),
                  ),
                  24.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Performance",
                        style: TextStyle(
                            fontSize: 16.sp,
                            color: blackColor,
                            fontWeight: bold),
                      ),
                      Text(
                        "Obedience,Protection",
                        style: TextStyle(
                            fontSize: 16.sp,
                            color: themeColor2,
                            fontWeight: bold),
                      ),
                    ],
                  ),
                  15.h.verticalSpace,
                  Divider(
                    color: grayColor,
                    height: 0.5,
                    thickness: 0.3.h,
                    indent: 15.w,
                    endIndent: 15.w,
                  ),
                  25.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Date",
                        style: TextStyle(
                            fontSize: 16.sp,
                            color: blackColor,
                            fontWeight: bold),
                      ),
                      Text(
                        "23-September 2022",
                        style: TextStyle(
                            fontSize: 16.sp,
                            color: themeColor2,
                            fontWeight: bold),
                      ),
                    ],
                  ),
                  15.h.verticalSpace,
                  Divider(
                    color: grayColor,
                    height: 0.5,
                    thickness: 0.3.h,
                    indent: 15.w,
                    endIndent: 15.w,
                  ),
                  25.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Time",
                        style: TextStyle(
                            fontSize: 16.sp,
                            color: blackColor,
                            fontWeight: bold),
                      ),
                      Text(
                        "10:20 AM",
                        style: TextStyle(
                            fontSize: 16.sp,
                            color: themeColor2,
                            fontWeight: bold),
                      ),
                    ],
                  ),
                  15.h.verticalSpace,
                  Divider(
                    color: grayColor,
                    height: 0.5,
                    thickness: 0.3.h,
                    indent: 15.w,
                    endIndent: 15.w,
                  ),
                  25.h.verticalSpace,
                  Text(
                    "Description",
                    style: TextStyle(
                      fontSize: 24.h,
                      fontWeight: bold,
                      color: blackColor,
                    ),
                  ),
                  16.h.verticalSpace,
                  Text(
                    AppStrings.dummyText3,
                    style: TextStyle(
                        fontSize: 16.h,
                        color: grayColor,
                        fontWeight: FontWeight.w400),
                  ),
                  24.h.verticalSpace,
                  Container(
                    height: 247.h,
                    width: 380.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40.r),
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(8.r, 8.r),
                          color: grayColor.withOpacity(0.3.r),
                          blurRadius: 24.r,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Image.asset(
                        AppAssets.detail_dog_image,
                        height: 247.h,
                        width: 380.w,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  27.h.verticalSpace,
                  Row(
                    children: [
                      Container(
                        color: whiteColor,
                        height: 83.h,
                        width: 95.w,
                        child: Image.asset(
                          AppAssets.doggy4,
                          fit: BoxFit.fill,
                        ),
                      ),
                      Container(
                        color: whiteColor,
                        height: 83.h,
                        width: 95.w,
                        child: Image.asset(
                          AppAssets.doggy5,
                          fit: BoxFit.fill,
                        ),
                      ),
                      Stack(
                        children: [
                          Container(
                            color: whiteColor,
                            height: 83.h,
                            width: 95.w,
                            child: Image.asset(
                              AppAssets.doggy1,
                              fit: BoxFit.fill,
                            ),
                          ),
                          Positioned(
                              left: 30.w,
                              top: 15,
                              child: Image.asset(
                                AppAssets.playBtn,
                                height: 30.h,
                              ))
                        ],
                      ),
                      Stack(
                        children: [
                          Container(
                              color: whiteColor,
                              height: 83.h,
                              width: 95.w,
                              child: Image.asset(
                                AppAssets.doggy1,
                                fit: BoxFit.fill,
                              )),
                          Positioned(
                              left: 30.w,
                              top: 15,
                              child: Image.asset(
                                AppAssets.playBtn,
                                height: 30.h,
                              ))
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
