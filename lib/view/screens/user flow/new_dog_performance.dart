import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/screens/user%20flow/dog_performance_screen.dart';
import 'package:dogsquad/view/screens/user%20flow/performance_details.dart';
import 'package:dogsquad/view/screens/user%20flow/performance_history.dart';
import 'package:dogsquad/view/widgets/Bar_Chart/Bar_graph.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:dogsquad/view/widgets/dog_performance_guage.dart';
import 'package:dogsquad/view/widgets/dropdown.dart';
import 'package:dogsquad/view/widgets/performance_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:readmore/readmore.dart';

class DogPerformance extends StatelessWidget {
  const DogPerformance({super.key});

  @override
  Widget build(BuildContext context) {
    bool activeCheck = false;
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
            AppStrings.dogPerformance,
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
              margin: EdgeInsets.only(top: 0.03.sh),
              decoration: BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(50.r),
                ),
              ),
              child: ListView(children: [
                Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 0.076.sw,
                      vertical: 0.040.sh,
                    ),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Performance",
                            style: TextStyle(
                                fontSize: 12.sp,
                                color: grayColor.withOpacity(0.7.r)),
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
                              child: const DropdownWidget(
                                  hint: "Obidience, Protection",
                                  items: [
                                    "Obidience, Protection 1",
                                    "Obidience, Protection 2",
                                    "Obidience, Protection 3",
                                  ])),
                          16.h.verticalSpace,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                              GestureDetector(
                                onTap: () =>
                                    Get.to(() => const PerformanceHistory()),
                                child: Text(
                                  "View All",
                                  style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: bold,
                                      color: grayColor,
                                      decoration: TextDecoration.underline),
                                ),
                              ),
                            ],
                          ),
                          16.h.verticalSpace,
                          GestureDetector(
                            onTap: () =>
                                Get.to(() => const PerformanceDetailsScreen()),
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
                          42.h.verticalSpace,
                          Divider(
                            color: grayColor.withOpacity(0.2.r),
                          ),
                          32.h.verticalSpace,
                          GestureDetector(
                            onTap: () =>
                                Get.to(() => const DogPerformanceScreen()),
                            child: Center(
                              child: SizedBox(
                                height: 0.056.sh,
                                width: 300.w,
                                child: const Button1(
                                    title: "Add New Performance +"),
                              ),
                            ),
                          ),
                          40.h.verticalSpace,
                          Container(
                              width: 380.w,
                              clipBehavior: Clip.hardEdge,
                              decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10.r)),
                                color: whiteColor,
                                boxShadow: [
                                  BoxShadow(
                                      offset: Offset(4.r, 16.r),
                                      color: grayColor.withOpacity(0.2.r),
                                      blurRadius: 24.r)
                                ],
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Column(
                                        children: [
                                          Padding(
                                            padding:
                                                const EdgeInsets.all(11.35),
                                            child: SizedBox(
                                                width: 66.47.w,
                                                height: 66.47.h,
                                                child:
                                                    const PerformanceGuage()),
                                          ),
                                        ],
                                      ),
                                      5.w.horizontalSpace,
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Overall",
                                            style: TextStyle(
                                              fontSize: 24.h,
                                              fontWeight: bold,
                                              color: blackColor,
                                            ),
                                          ),
                                          Text(
                                            "Performance",
                                            style: TextStyle(
                                              fontSize: 14.h,
                                              fontWeight: bold,
                                              color: grayColor,
                                            ),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                  Divider(
                                    indent: 20.w,
                                    endIndent: 20.w,
                                    color: grayColor.withOpacity(0.3.r),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                        17, 12, 12, 17),
                                    child: ReadMoreText(
                                      'Flutter is Google’s mobile UI open source framework to build high-quality native (super fast) interfaces for iOS and Android apps with the unified codebase.',
                                      trimLines: 2,
                                      colorClickableText: themeColor2,
                                      trimMode: TrimMode.Line,
                                      trimCollapsedText: 'read more',
                                      trimExpandedText: 'Show less',
                                      lessStyle: TextStyle(
                                          fontSize: 14.h,
                                          color: themeColor2,
                                          fontWeight: FontWeight.bold),
                                      moreStyle: TextStyle(
                                          fontSize: 14.h,
                                          color: themeColor2,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              )),
                          32.h.verticalSpace,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(
                                "Week",
                                style: TextStyle(
                                    fontSize: 18.sp,
                                    color:
                                        // ignore: dead_code
                                        activeCheck ? grayColor : themeColor2,
                                    fontWeight: FontWeight.w500),
                              ),
                              Text(
                                "Month",
                                style: TextStyle(
                                    fontSize: 18.sp,
                                    color:
                                        // ignore: dead_code
                                        activeCheck ? themeColor2 : grayColor,
                                    fontWeight: FontWeight.w500),
                              ),
                              Text(
                                "Year",
                                style: TextStyle(
                                    fontSize: 18.sp,
                                    color:
                                        // ignore: dead_code
                                        activeCheck ? themeColor2 : grayColor,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                          24.h.verticalSpace,
                          Row(
                            children: [
                              Container(
                                alignment: Alignment.center,
                                height: 76.h,
                                width: 362.w,
                                color: const Color(0xffFFF4F6),
                                child: const Text(
                                  'Thur, Dec 1st - Fri, Dec 8th',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              )
                            ],
                          ),
                          18.h.verticalSpace,
                          SizedBox(
                              width: 351.w, height: 215.h, child: BarGraph()),
                          32.h.verticalSpace
                        ])),
                150.h.verticalSpace
              ]),
            ),
          ],
        ));
  }
}
