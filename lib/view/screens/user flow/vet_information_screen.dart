import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/widgets/auth_textfield_widget.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/app_assets.dart';

class VetInformationScreen extends StatefulWidget {
  const VetInformationScreen({super.key});

  @override
  State<VetInformationScreen> createState() => _VetInformationScreenState();
}

class _VetInformationScreenState extends State<VetInformationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        surfaceTintColor: backgroundColor,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: SvgPicture.asset(
            AppAssets.appBarIcon,
            fit: BoxFit.scaleDown,
          ),
        ),
        title: Text(
          AppStrings.vetInfo,
          style: TextStyle(
            fontSize: 24.h,
            fontWeight: bold,
            color: blackColor,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.only(top: 39.h),
        constraints: BoxConstraints(minHeight: 0.85.sh),
        width: Get.width,
        margin: EdgeInsets.only(top: 0.030.sh),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(50.r),
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          physics: const ClampingScrollPhysics(),
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 0.025.sh,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 0.039.sh.verticalSpace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Name",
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
                              offset: Offset(4.r, 12.r),
                              color: grayColor.withOpacity(0.2.r),
                              blurRadius: 24.r,
                            ),
                          ],
                        ),
                        child: AuthTextField(
                          widthh: double.infinity,
                          isPassword: false,
                          hint: "Name",
                        ),
                      ),
                      0.016.sh.verticalSpace,
                      Text(
                        "Phone Number",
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
                              offset: Offset(4.r, 12.r),
                              color: grayColor.withOpacity(0.2.r),
                              blurRadius: 24.r,
                            ),
                          ],
                        ),
                        child: AuthTextField(
                          widthh: double.infinity,
                          isPassword: false,
                          hint: "Phone number",
                        ),
                      ),
                      0.016.sh.verticalSpace,
                      Text(
                        "Email",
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
                              offset: Offset(4.r, 12.r),
                              color: grayColor.withOpacity(0.2.r),
                              blurRadius: 24.r,
                            ),
                          ],
                        ),
                        child: AuthTextField(
                          widthh: double.infinity,
                          isPassword: false,
                          hint: "Email address",
                        ),
                      ),
                      0.016.sh.verticalSpace,
                      Text(
                        "Location",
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
                              offset: Offset(4.r, 12.r),
                              color: grayColor.withOpacity(0.2.r),
                              blurRadius: 24.r,
                            ),
                          ],
                        ),
                        child: AuthTextField(
                          widthh: double.infinity,
                          isPassword: false,
                          hint: "Location",
                          suffixIcon: Icon(
                            Icons.gps_fixed_sharp,
                            color: grayColor.withOpacity(0.7.r),
                            size: 20.r,
                          ),
                        ),
                      ),
                      0.016.sh.verticalSpace,
                      Text(
                        "Vet Information",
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
                              offset: Offset(4.r, 12.r),
                              color: grayColor.withOpacity(0.2.r),
                              blurRadius: 24.r,
                            ),
                          ],
                        ),
                        child: AuthTextField(
                          widthh: double.infinity,
                          isPassword: false,
                          hint: AppStrings.vetInfo,
                        ),
                      ),
                      0.016.sh.verticalSpace,
                      Row(
                        children: [
                          Text(
                            "Description",
                            style: TextStyle(
                                fontSize: 12.sp,
                                color: grayColor.withOpacity(0.7.r)),
                          ),
                          10.w.horizontalSpace,
                          Text(
                            "(Optional)",
                            style: TextStyle(
                                fontSize: 12.sp,
                                color: grayColor.withOpacity(0.7.r)),
                          ),
                        ],
                      ),
                      4.h.verticalSpace,
                      Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(4.r, 12.r),
                              color: grayColor.withOpacity(0.2.r),
                              blurRadius: 24.r,
                            ),
                          ],
                        ),
                        child: AuthTextField(
                          widthh: double.infinity,
                          isPassword: false,
                          maxlines: 5,
                          hint: "Description",
                        ),
                      ),
                      16.h.verticalSpace,
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: whiteColor,
        padding: EdgeInsets.only(bottom: 0.040.sh, left: 65.w, right: 65.w),
        child: GestureDetector(
          onTap: () => Get.back(),
          child: SizedBox(
            height: 0.056.sh,
            width: 300.w,
            child: const Button1(title: "Save"),
          ),
        ),
      ),
    );
  }
}
