import 'package:badges/badges.dart' as badges;
import 'package:dogsquad/view/models/notification_model.dart';
import 'package:flutter/material.dart';

import '../../exports/exports_all.dart';

class TeacherNotificatonScreen extends StatefulWidget {
  const TeacherNotificatonScreen({super.key});

  @override
  State<TeacherNotificatonScreen> createState() =>
      _TeacherNotificatonScreenState();
}

class _TeacherNotificatonScreenState extends State<TeacherNotificatonScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
        shrinkWrap: true,
        itemCount: notificationModel.length,
        itemBuilder: (context, index) => Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 64.h,
                        width: 64.h,
                        padding: EdgeInsets.all(5.r),
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                                offset: Offset(0, 10.r),
                                color: grayColor.withOpacity(0.2.r),
                                blurRadius: 24.r),
                          ],
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 1.w,
                            color: themeColor2,
                          ),
                        ),
                        child: Image.asset(
                          notificationModel[index].img,
                          height: 54.h,
                        ),
                      ),
                      16.w.horizontalSpace,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            notificationModel[index].personName,
                            style: TextStyle(fontSize: 16.sp, fontWeight: bold),
                          ),
                          Text(
                            notificationModel[index].pm,
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: grayColor.withOpacity(0.8.r),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      badges.Badge(
                        badgeStyle: const badges.BadgeStyle(
                          badgeColor: themeColor2,
                        ),
                        badgeContent: Text(
                          '2',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: whiteColor,
                          ),
                        ),
                      ),
                      Text(
                        "Just now",
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: grayColor.withOpacity(0.8.r),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            Divider(
              color: grayColor.withOpacity(0.2.r),
            ),
          ],
        ),
      ),
    );
  }
}
