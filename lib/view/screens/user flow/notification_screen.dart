import 'package:badges/badges.dart' as badges;
import 'package:dogsquad/view/models/notification_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/app_assets.dart';
import '../../exports/exports_all.dart';

class NotificatonScreen extends StatefulWidget {
  const NotificatonScreen({super.key});

  @override
  State<NotificatonScreen> createState() => _NotificatonScreenState();
}

class _NotificatonScreenState extends State<NotificatonScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: backgroundColor,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: SvgPicture.asset(
            AppAssets.appBarIcon,
            fit: BoxFit.scaleDown,
          ),
        ),
        title: Text(
          "Notifications",
          style:
              TextStyle(fontWeight: bold, fontSize: 24.sp, color: blackColor),
        ),
        centerTitle: true,
      ),
      body: Container(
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
                          padding: EdgeInsets.all(3.r),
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
                            height: 44.h,
                          ),
                        ),
                        16.w.horizontalSpace,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notificationModel[index].personName,
                              style:
                                  TextStyle(fontSize: 16.sp, fontWeight: bold),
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
      ),
    );
  }
}

// badges.Badge(
//                                                 badgeStyle:
//                                                     const badges.BadgeStyle(
//                                                   badgeColor: orangeColor,
//                                                 ),
//                                                 badgeContent: Text(
//                                                   '2',
//                                                   style: TextStyle(
//                                                     fontSize: 12.sp,
//                                                     color: blackColor,
//                                                   ),
//                                                 ),
//                                               ),