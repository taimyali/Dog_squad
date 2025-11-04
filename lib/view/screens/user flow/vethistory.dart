import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/screens/user%20flow/vet_info_history.dart';
import 'package:dogsquad/view/widgets/history_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class VetHistory extends StatefulWidget {
  const VetHistory({super.key});

  @override
  State<VetHistory> createState() => _VetHistoryState();
}

class _VetHistoryState extends State<VetHistory> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: backgroundColor,
        title: Text(
          "Vet History",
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
                  Get.to(() => const VetinfoHistory());
                },
                child: const HistoryCard(
                    title: "Vet Information", subtitle: "20 June, 10:20 AM"),
              ),
              15.h.verticalSpace,
              const HistoryCard(
                  title: "Vet Information", subtitle: "20 June, 10:20 AM"),
              15.h.verticalSpace,
              const HistoryCard(
                  title: "Vet Information", subtitle: "20 June, 10:20 AM"),
              15.h.verticalSpace,
              const HistoryCard(
                  title: "Vet Information", subtitle: "20 June, 10:20 AM"),
            ],
          ),
        ),
      ),
    );
  }
}
