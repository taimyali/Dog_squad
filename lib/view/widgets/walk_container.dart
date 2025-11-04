import 'package:dogsquad/view/core/constant.dart';
import 'package:dogsquad/view/widgets/radial_guage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WalkContainer extends StatelessWidget {
  final String when;
  final String time;
  final String duration;
  const WalkContainer(
      {super.key,
      required this.when,
      required this.time,
      required this.duration});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      decoration: BoxDecoration(
        color: themeColor3,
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 93.h,
                width: 93.w,
                child: const RadialGuage(),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                when,
                style: TextStyle(
                  fontSize: 24.sp,
                  color: blackColor,
                  fontWeight: bold,
                ),
              ),
              8.h.verticalSpace,
              Text(
                time,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: blackColor,
                ),
              ),
              10.h.verticalSpace,
              Text(
                duration,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: blackColor,
                  fontWeight: bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
