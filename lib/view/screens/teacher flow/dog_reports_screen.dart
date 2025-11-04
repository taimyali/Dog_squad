import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/models/reports_model.dart';
import 'package:dogsquad/view/screens/teacher%20flow/dog_report_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DogReportsScreen extends StatefulWidget {
  const DogReportsScreen({super.key});

  @override
  State<DogReportsScreen> createState() => _DogReportsScreenState();
}

class _DogReportsScreenState extends State<DogReportsScreen> {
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
          AppStrings.dogreports,
          style: TextStyle(
            fontSize: 24.sp,
            color: blackColor,
            fontWeight: bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.only(top: 0.030.sh),
        height: Get.height,
        width: Get.width,
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(50.r),
          ),
        ),
        child: ListView.builder(
          padding: EdgeInsets.symmetric(
            horizontal: 0.066.sw,
            vertical: 0.032.sh,
          ),
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: dogReports.length,
          itemBuilder: (context, index) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => Get.to(const DogReportScreen()),
                child: Container(
                  width: 380.w,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 24.r,
                        offset: Offset(4.r, 16.r),
                        color: grayColor.withOpacity(0.2.r),
                      )
                    ],
                    borderRadius: BorderRadius.all(Radius.circular(30.r)),
                    color: themeColor3,
                  ),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dogReports[index].title,
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: bold,
                            color: blackColor,
                          ),
                        ),
                        8.h.verticalSpace,
                        Text(
                          dogReports[index].name,
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: blackColor,
                          ),
                        ),
                        8.h.verticalSpace,
                        Text(
                          dogReports[index].date,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: bold,
                            color: blackColor,
                          ),
                        ),
                        8.h.verticalSpace,
                        Text(
                          dogReports[index].text,
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: blackColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              24.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
