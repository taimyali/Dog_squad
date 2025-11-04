import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VaccinationHistoryCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const VaccinationHistoryCard(
      {super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 90.h,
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
        child: ListTile(
          leading: Image.asset(
            AppAssets.vaccination_history_icon,
            height: 50.h,
            // width: 40.w,
          ),
          title: Text(
            title,
            style:
                TextStyle(fontSize: 16.sp, color: blackColor, fontWeight: bold),
          ),
          subtitle: Text(subtitle),
        ));
  }
}
