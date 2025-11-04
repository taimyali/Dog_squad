import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/screens/user%20flow/performance_details.dart';
import 'package:dogsquad/view/widgets/performance_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PerformanceHistory extends StatelessWidget {
  const PerformanceHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          backgroundColor: backgroundColor,
          leading: GestureDetector(
            onTap: () => Get.back(),
            child: SvgPicture.asset(
              AppAssets.appBarIcon,
              fit: BoxFit.scaleDown,
            ),
          ),
          title: Text(
            "Performance History",
            style: TextStyle(
              fontSize: 24.sp,
              color: blackColor,
              fontWeight: bold,
            ),
          ),
          centerTitle: true,
        ),
        body: ListView(
          physics: const ClampingScrollPhysics(),
          children: [
            Container(
                padding: EdgeInsets.only(top: 32.h),
                height: Get.height,
                width: Get.width,
                margin: EdgeInsets.only(top: 0.030.sh),
                decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(50.r),
                  ),
                ),
                child:
                    ListView(physics: const ClampingScrollPhysics(), children: [
                  Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 0.076.sw,
                        vertical: 0.040.sh,
                      ),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "History",
                                  style: TextStyle(
                                    fontSize: 24.sp,
                                    fontWeight: bold,
                                    color: blackColor,
                                  ),
                                ),
                              ],
                            ),
                            16.h.verticalSpace,
                            GestureDetector(
                              onTap: () => Get.to(
                                  () => const PerformanceDetailsScreen()),
                              child: const PerformanceCard(
                                  title: "Performance",
                                  subtitle: "20 June, 10:20 AM"),
                            ),
                            16.h.verticalSpace,
                            const PerformanceCard(
                                title: "Performance",
                                subtitle: "20 June, 10:20 AM"),
                            16.h.verticalSpace,
                            const PerformanceCard(
                                title: "Performance",
                                subtitle: "20 June, 10:20 AM"),
                            16.h.verticalSpace,
                            const PerformanceCard(
                                title: "Performance",
                                subtitle: "20 June, 10:20 AM"),
                            16.h.verticalSpace,
                            const PerformanceCard(
                                title: "Performance",
                                subtitle: "20 June, 10:20 AM"),
                            16.h.verticalSpace,
                            const PerformanceCard(
                                title: "Performance",
                                subtitle: "20 June, 10:20 AM"),
                            16.h.verticalSpace,
                            const PerformanceCard(
                                title: "Performance",
                                subtitle: "20 June, 10:20 AM"),
                            16.h.verticalSpace,
                            const PerformanceCard(
                                title: "Performance",
                                subtitle: "20 June, 10:20 AM"),
                            16.h.verticalSpace,
                          ]))
                ])),
          ],
        ));
  }
}
