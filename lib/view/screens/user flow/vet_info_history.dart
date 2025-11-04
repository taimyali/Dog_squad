import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class VetinfoHistory extends StatefulWidget {
  const VetinfoHistory({super.key});

  @override
  State<VetinfoHistory> createState() => _VetinfoHistoryState();
}

class _VetinfoHistoryState extends State<VetinfoHistory> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: backgroundColor,
        title: Text(
          "Vet Information History",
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
      body: Container(
        padding: EdgeInsets.only(top: 32.h),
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
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 0.040.sh),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "History",
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: bold,
                  color: blackColor,
                ),
              ),
              20.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Name",
                    style: TextStyle(
                        fontSize: 16.sp, color: blackColor, fontWeight: bold),
                  ),
                  Text(
                    "Michael Johnson",
                    style: TextStyle(
                        fontSize: 16.sp, color: themeColor2, fontWeight: bold),
                  ),
                ],
              ),
              15.h.verticalSpace,
              Divider(
                color: grayColor,
                height: 0.5,
                thickness: 0.3.h,
                indent: 10.w,
                endIndent: 10.w,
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
                    "jonasdavid@gmail",
                    style: TextStyle(
                        fontSize: 16.sp, color: themeColor2, fontWeight: bold),
                  ),
                ],
              ),
              15.h.verticalSpace,
              Divider(
                color: grayColor,
                height: 0.5,
                thickness: 0.3.h,
                indent: 10.w,
                endIndent: 10.w,
              ),
              25.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Phone Number",
                    style: TextStyle(
                        fontSize: 16.sp, color: blackColor, fontWeight: bold),
                  ),
                  Text(
                    "123 123456",
                    style: TextStyle(
                        fontSize: 16.sp, color: themeColor2, fontWeight: bold),
                  ),
                ],
              ),
              15.h.verticalSpace,
              Divider(
                color: grayColor,
                height: 0.5,
                thickness: 0.3.h,
                indent: 10.w,
                endIndent: 10.w,
              ),
              25.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Location",
                    style: TextStyle(
                        fontSize: 16.sp, color: blackColor, fontWeight: bold),
                  ),
                  Text(
                    "London,UK",
                    style: TextStyle(
                        fontSize: 16.sp, color: themeColor2, fontWeight: bold),
                  ),
                ],
              ),
              15.h.verticalSpace,
              Divider(
                color: grayColor,
                height: 0.5,
                thickness: 0.3.h,
                indent: 10.w,
                endIndent: 10.w,
              ),
              25.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Vet Information",
                    style: TextStyle(
                        fontSize: 16.sp, color: blackColor, fontWeight: bold),
                  ),
                  Text(
                    "Abcd",
                    style: TextStyle(
                        fontSize: 16.sp, color: themeColor2, fontWeight: bold),
                  ),
                ],
              ),
              15.h.verticalSpace,
              Divider(
                color: grayColor,
                height: 0.5,
                thickness: 0.3.h,
                indent: 10.w,
                endIndent: 10.w,
              ),
              25.h.verticalSpace,
              Text(
                "Description",
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: bold,
                  color: blackColor,
                ),
              ),
              15.h.verticalSpace,
              Text(
                AppStrings.dummyText3,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: grayColor.withOpacity(0.7.r),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
