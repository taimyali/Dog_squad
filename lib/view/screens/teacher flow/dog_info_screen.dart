import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/models/dog_info_reports.dart';
import 'package:dogsquad/view/screens/teacher%20flow/view_assigned_dog_screen.dart';
import 'package:dogsquad/view/widgets/common_methods.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DogInfoScreen extends StatefulWidget {
  const DogInfoScreen({super.key});

  @override
  State<DogInfoScreen> createState() => _DogInfoScreenState();
}

class _DogInfoScreenState extends State<DogInfoScreen> {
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
          "Requests",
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
        padding: EdgeInsets.only(top: 0.032.sh),
        height: Get.height,
        width: Get.width,
        child: ListView.builder(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          // itemCount: 1,
          itemCount: dogInfoRep.length,
          itemBuilder: (context, index) => Column(
            children: [
              Container(
                // width: 340.w,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(20.r)),
                  color: whiteColor,
                  boxShadow: [
                    BoxShadow(
                        offset: Offset(4.r, 16.r),
                        color: grayColor.withOpacity(0.2.r),
                        blurRadius: 24.r)
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.only(left: 18.w, top: 24.h),
                  child: Stack(
                    clipBehavior: Clip.none,
                    // crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(bottom: 20.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dogInfoRep[index].name,
                              style: TextStyle(
                                fontSize: 24.sp,
                                fontWeight: bold,
                                color: blackColor,
                              ),
                            ),
                            8.h.verticalSpace,
                            Text(
                              dogInfoRep[index].text,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: regular,
                                color: grayColor.withOpacity(0.7.r),
                              ),
                            ),
                            8.h.verticalSpace,
                            Text(
                              dogInfoRep[index].age,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: regular,
                                color: grayColor.withOpacity(0.7.r),
                              ),
                            ),
                            8.h.verticalSpace,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SvgPicture.asset(
                                  AppAssets.locationIcon,
                                  height: 20.h,
                                ),
                                10.w.horizontalSpace,
                                Text(
                                  dogInfoRep[index].distance,
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    color: themeColor2,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 15,
                        right: -42.w,
                        bottom: 0,
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(20.r)),
                          child: Image.asset(
                            dogInfoRep[index].image,
                            fit: BoxFit.scaleDown,
                            width: 212.w,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              0.036.sh.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      rejectDialogue(context);
                    },
                    child: SizedBox(
                      width: 182.w,
                      height: 48.h,
                      child: const Button2(title: "Reject"),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Get.to(() => const ViewAssignedDogScreen()),
                    child: SizedBox(
                      width: 182.w,
                      height: 48.h,
                      child: const Button1(title: "Accept"),
                    ),
                  ),
                ],
              ),
              24.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
