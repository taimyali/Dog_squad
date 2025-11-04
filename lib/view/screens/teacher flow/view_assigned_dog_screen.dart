import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/screens/teacher%20flow/dog_report_screen.dart';
import 'package:dogsquad/view/screens/teacher%20flow/training_track_screen.dart';
import 'package:dogsquad/view/screens/user%20flow/enable_location_sceen.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../core/app_assets.dart';

class ViewAssignedDogScreen extends StatefulWidget {
  const ViewAssignedDogScreen({super.key});

  @override
  State<ViewAssignedDogScreen> createState() => _ViewAssignedDogScreenState();
}

class _ViewAssignedDogScreenState extends State<ViewAssignedDogScreen> {
  late GoogleMapController googleMapController;

  static const CameraPosition initialCameraPosition = CameraPosition(
      target: LatLng(37.42796133580664, -122.0857449655962), zoom: 14);

  Set<Marker> markers = {};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        surfaceTintColor: backgroundColor,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: SvgPicture.asset(
            AppAssets.appBarIcon,
            fit: BoxFit.scaleDown,
          ),
        ),
        title: Text(
          "Details",
          style: TextStyle(
            fontSize: 24.sp,
            color: blackColor,
            fontWeight: bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        height: Get.height,
        width: Get.width,
        margin: EdgeInsets.only(top: 0.032.sh),
        padding: EdgeInsets.only(top: 0.032.sh),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(50.r),
          ),
        ),
        child: ListView(
          physics: const ClampingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 0.032.sh),
          children: [
            Container(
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
              child: Padding(
                padding: EdgeInsets.only(left: 18.w, top: 24.h),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: 20.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.sparky,
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: bold,
                              color: blackColor,
                            ),
                          ),
                          8.h.verticalSpace,
                          Text(
                            "Korem ipsum dolor sit amet,\nconsectetur adipiscing.",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: regular,
                              color: grayColor.withOpacity(0.7.r),
                            ),
                          ),
                          8.h.verticalSpace,
                          Text(
                            "1.5 Years old",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: regular,
                              color: grayColor.withOpacity(0.7.r),
                            ),
                          ),
                          8.h.verticalSpace,
                          GestureDetector(
                            onTap: () => Get.to(const EnableLocationScreen()),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SvgPicture.asset(
                                  AppAssets.locationIcon,
                                  height: 20.h,
                                ),
                                10.w.horizontalSpace,
                                Text(
                                  "3.5 KM Edinburg,\nTexas",
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    color: themeColor2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 15,
                      right: -42.w,
                      bottom: 0,
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(20.r)),
                        child: Image.asset(
                          AppAssets.semiCircleDogImg,
                          fit: BoxFit.scaleDown,
                          width: 212.w,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            15.h.verticalSpace,
            Text(
              AppStrings.about,
              style: TextStyle(
                fontSize: 24.sp,
                color: blackColor,
                fontWeight: bold,
              ),
            ),
            16.h.verticalSpace,
            Text(
              AppStrings.dummyText3,
              style: TextStyle(
                fontSize: 16.sp,
                color: grayColor.withOpacity(0.7.r),
              ),
            ),
            16.h.verticalSpace,
            Container(
              height: 250.h,
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(4.r, 16.r),
                      color: grayColor.withOpacity(0.2.r),
                      blurRadius: 24.r,
                    )
                  ],
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30.r),
                    bottomRight: Radius.circular(30.r),
                  )),
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30.r),
                  bottomRight: Radius.circular(30.r),
                ),
                child: GoogleMap(
                  initialCameraPosition: initialCameraPosition,
                  markers: markers,
                  zoomControlsEnabled: false,
                  mapType: MapType.normal,
                  onMapCreated: (GoogleMapController controller) {
                    googleMapController = controller;
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 200.h,
        color: whiteColor,
        padding:
            EdgeInsets.only(left: 64.w, right: 64.w, top: 24.h, bottom: 40.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () => Get.to(() => const TrainingTrackingScreen()),
              child: SizedBox(
                height: 56.h,
                child: const Button1(title: "Track Training"),
              ),
            ),
            GestureDetector(
              onTap: () => Get.to(() => const DogReportScreen()),
              child: SizedBox(
                height: 56.h,
                child: const Button2(title: "Generate Report"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
