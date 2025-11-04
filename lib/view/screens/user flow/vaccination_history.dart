import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/screens/user%20flow/details.dart';
import 'package:dogsquad/view/widgets/vaccination_history_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class VaccinationHistory extends StatefulWidget {
  const VaccinationHistory({super.key});

  @override
  State<VaccinationHistory> createState() => _VaccinationHistoryState();
}

class _VaccinationHistoryState extends State<VaccinationHistory> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: backgroundColor,
        title: Text(
          "Vaccination History",
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: bold,
            color: blackColor,
          ),
        ),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: SvgPicture.asset(
            AppAssets.appBarIcon,
            fit: BoxFit.scaleDown,
          ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.only(top: 32.h),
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
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "History",
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: bold,
                  color: blackColor,
                ),
              ),
              10.h.verticalSpace,
              GestureDetector(
                onTap: () {
                  Get.to(() => const DetailsScreen());
                },
                child: const VaccinationHistoryCard(
                    title: "Adenovirus-2", subtitle: "20 June, 10:20 AM"),
              ),
              15.h.verticalSpace,
              const VaccinationHistoryCard(
                  title: "Adenovirus-2", subtitle: "20 June, 10:20 AM"),
              15.h.verticalSpace,
              const VaccinationHistoryCard(
                  title: "Adenovirus-2", subtitle: "20 June, 10:20 AM"),
              15.h.verticalSpace,
              const VaccinationHistoryCard(
                  title: "Adenovirus-2", subtitle: "20 June, 10:20 AM"),
            ],
          ),
        ),
      ),
    );
  }
}
