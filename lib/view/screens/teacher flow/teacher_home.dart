import 'package:dogsquad/view/core/constant.dart';
import 'package:dogsquad/view/screens/teacher%20flow/assigned_dog_screen.dart';
import 'package:dogsquad/view/widgets/dog_card.dart';
import 'package:dogsquad/view/widgets/teacher_radial_guage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class TeacherHome extends StatelessWidget {
  const TeacherHome({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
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
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 0.020.sh),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total Trained Dogs",
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: bold,
                    color: blackColor,
                  ),
                ),
                10.h.verticalSpace,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 175.w,
                      padding: EdgeInsets.symmetric(
                          horizontal: 24.w, vertical: 24.h),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.r),
                        ),
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(4.r, 16.r),
                            color: grayColor.withOpacity(0.2.r),
                            blurRadius: 24.r,
                          ),
                        ],
                      ),
                      child: SizedBox(
                        height: 100.h,
                        width: 100.w,
                        child: const TeacherRadialGuage(),
                      ),
                    ),
                    10.h.horizontalSpace,
                    Container(
                      width: 175.w,
                      padding: EdgeInsets.symmetric(
                          horizontal: 24.w, vertical: 24.h),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.r),
                        ),
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(4.r, 16.r),
                            color: grayColor.withOpacity(0.2.r),
                            blurRadius: 24.r,
                          ),
                        ],
                      ),
                      child: SizedBox(
                        height: 100.h,
                        width: 100.w,
                        child: const TeacherRadialGuage2(),
                      ),
                    ),
                  ],
                ),
                20.h.verticalSpace,
                Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          "Total Assigned Dogs",
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: bold,
                            color: blackColor,
                          ),
                        ),
                        5.h.horizontalSpace,
                        Text(
                          "(56)",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: bold,
                            color: themeColor2,
                          ),
                        ),
                        40.w.horizontalSpace,
                        GestureDetector(
                          onTap: () => Get.to(() => const AssignedDogScreen()),
                          child: Text(
                            "View all",
                            style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: bold,
                                color: Colors.black,
                                decoration: TextDecoration.underline,
                                decorationColor: themeColor2),
                          ),
                        ),
                      ],
                    ),
                    10.h.verticalSpace,
                    GestureDetector(
                      onTap: () => Get.to(() => const AssignedDogScreen()),
                      child: GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: 4,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12.w,
                                  mainAxisSpacing: 12.w,
                                  mainAxisExtent: 304.h),
                          itemBuilder: (context, index) {
                            return const DogCard();
                          }),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        150.h.verticalSpace,
      ],
    );
  }
}
