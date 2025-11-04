import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/screens/user%20flow/new_dog_performance.dart';
import 'package:dogsquad/view/screens/user%20flow/vaccine_information_screen.dart';
import 'package:dogsquad/view/screens/user%20flow/vet_information_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DogDetailsScreen extends StatefulWidget {
  const DogDetailsScreen({super.key});

  @override
  State<DogDetailsScreen> createState() => _DogDetailsScreenState();
}

class _DogDetailsScreenState extends State<DogDetailsScreen> {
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
        title: Image.asset(
          AppAssets.logo,
          height: 65.h,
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
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 0.020.sh),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.dogPerformance,
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: bold,
                  color: blackColor,
                ),
              ),
              10.h.verticalSpace,
              GestureDetector(
                onTap: () {
                  Get.to(() => const DogPerformance());
                },
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(8.r, 8.r),
                        color: grayColor.withOpacity(0.3.r),
                        blurRadius: 24.r,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(30.r)),
                    child: Image.asset(AppAssets.dogImage1),
                  ),
                ),
              ),
              10.h.verticalSpace,
              Text(
                AppStrings.vaccInfo,
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: bold,
                  color: blackColor,
                ),
              ),
              10.h.verticalSpace,
              GestureDetector(
                onTap: () => Get.to(() => const VaccineInfoScreen()),
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(8.r, 8.r),
                        color: grayColor.withOpacity(0.3.r),
                        blurRadius: 24.r,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(30.r)),
                    child: Image.asset(AppAssets.dogImage2),
                  ),
                ),
              ),
              10.h.verticalSpace,
              Text(
                AppStrings.vetInfo,
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: bold,
                  color: blackColor,
                ),
              ),
              10.h.verticalSpace,
              GestureDetector(
                onTap: () => Get.to(() => const VetInformationScreen()),
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(8.r, 8.r),
                        color: grayColor.withOpacity(0.3.r),
                        blurRadius: 24.r,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(30.r)),
                    child: Image.asset(AppAssets.dogImage3),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
