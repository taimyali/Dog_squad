import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/models/new_walk_model.dart';
import 'package:dogsquad/view/screens/teacher%20flow/new_walk_form_screen.dart';
import 'package:dogsquad/view/screens/teacher%20flow/walking.dart';
import 'package:dogsquad/view/widgets/radial_guage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NewWalkScreen extends StatefulWidget {
  const NewWalkScreen({super.key});

  @override
  State<NewWalkScreen> createState() => _NewWalkScreenState();
}

class _NewWalkScreenState extends State<NewWalkScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        actions: [
          GestureDetector(
            onTap: () => Get.to(() => const NewWalkFormScreen()),
            child: SvgPicture.asset(AppAssets.Add_Circle),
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
          "New Walk",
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
        height: Get.height,
        width: Get.width,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(50.r),
            ),
            color: whiteColor),
        child: ListView.builder(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 0.032.sh),
          itemCount: trackLisk.length,
          itemBuilder: ((context, index) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: themeColor3,
                      borderRadius: BorderRadius.all(
                        Radius.circular(30.r),
                      ),
                      boxShadow: [
                        BoxShadow(
                            offset: Offset(4.r, 16.r),
                            blurRadius: 24.r,
                            color: grayColor.withOpacity(0.2.r)),
                      ],
                    ),
                    child: GestureDetector(
                      onTap: () => Get.to(() => const WalkingScreen()),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                                left: 24.w, top: 24.h, bottom: 24.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 98.h,
                                  width: 98.w,
                                  child: const RadialGuage(),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                                right: 24.w, top: 24.h, bottom: 24.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  trackLisk[index].walkTime,
                                  style: TextStyle(
                                    fontSize: 24.sp,
                                    fontWeight: bold,
                                    color: blackColor,
                                  ),
                                ),
                                8.h.verticalSpace,
                                Text(
                                  trackLisk[index].timing,
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    color: blackColor,
                                  ),
                                ),
                                8.h.verticalSpace,
                                Text(
                                  trackLisk[index].duration,
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    color: blackColor,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  24.h.verticalSpace,
                ],
              )),
        ),
      ),
    );
  }
}
