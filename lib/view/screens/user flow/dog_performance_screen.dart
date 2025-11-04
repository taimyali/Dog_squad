// ignore_for_file: avoid_print

import 'dart:io';

import 'package:badges/badges.dart' as badges;
import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/widgets/auth_textfield_widget.dart';
import 'package:dogsquad/view/widgets/dropdown.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../widgets/custom_button_widget.dart';

class DogPerformanceScreen extends StatefulWidget {
  const DogPerformanceScreen({super.key});

  @override
  State<DogPerformanceScreen> createState() => _DogPerformanceScreenState();
}

class _DogPerformanceScreenState extends State<DogPerformanceScreen> {
  // List<File> imageList = [];

  List<PlatformFile> selectedFileList = [];

  Future<void> pickFile() async {
    try {
      FilePickerResult? result;

      if (Platform.isIOS) {
        result = await FilePicker.platform.pickFiles(
          allowCompression: true,
          type: FileType.custom,
          allowedExtensions: ['mp4', 'mov', 'png', 'jpeg', 'jpg'],
        );
      } else {
        result = await FilePicker.platform.pickFiles(
          allowCompression: true,
          type: FileType.custom,
          allowedExtensions: ['mp4', 'png', 'jpeg', 'jpg'],
        );
      }
      if (result != null) {
        for (var element in result.files) {
          int sizeInBytes = element.size;
          double sizeInMb = sizeInBytes / (1024 * 1024);
          if (sizeInMb < 100) {
            if (element.name.contains('.mp4') ||
                element.name.contains('.png') ||
                element.name.contains('.jpeg') ||
                element.name.contains('.jpg')) {
              selectedFileList.add(element);

              setState(() {});
            } else {
              Get.snackbar(
                "Error",
                'Only Audio or Video file can be selected.',
              );
            }
          } else {
            print(sizeInMb);
            Get.snackbar(
              "Error",
              'Selected file is too large',
            );
          }
        }
      }
    } catch (e) {
      print(e);
    }
  }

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
          "Add New Performance",
          style: TextStyle(
            fontSize: 24.sp,
            color: blackColor,
            fontWeight: bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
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
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Padding(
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
                      fontSize: 12.sp, color: grayColor.withOpacity(0.7.r)),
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
                Text(
                  "Description",
                  style: TextStyle(
                      fontSize: 12.sp, color: grayColor.withOpacity(0.7.r)),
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
                  child: AuthTextField(
                    widthh: double.infinity,
                    isPassword: false,
                    maxlines: 5,
                    hint: "Description",
                  ),
                ),
                16.h.verticalSpace,
                Text(
                  "Upload Images/Video",
                  style: TextStyle(
                      fontSize: 12.sp, color: grayColor.withOpacity(0.7.r)),
                ),
                GestureDetector(
                  onTap: () async {
                    await pickFile();
                  },
                  child: Container(
                    height: 82.h,
                    width: 380.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.r),
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(8.r, 8.r),
                          color: grayColor.withOpacity(0.3.r),
                          blurRadius: 24.r,
                        ),
                      ],
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        AppAssets.uploadIcon,
                        fit: BoxFit.scaleDown,
                        height: 40.h,
                        width: 40.w,
                      ),
                    ),
                  ),
                ),
                GridView.builder(
                  shrinkWrap: true,
                  itemCount: selectedFileList.length,
                  padding: EdgeInsets.symmetric(
                    vertical: 10.h,
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: 1,
                    crossAxisCount: 4,
                    crossAxisSpacing: 10.w,
                    // mainAxisSpacing: 5.h,
                  ),
                  itemBuilder: (context, index) {
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          height: 0.058.sh,
                          width: 83.w,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                image: selectedFileList[index]
                                        .path
                                        .toString()
                                        .contains('.mp4')
                                    ? AssetImage(AppAssets.videoThumbnail)
                                        as ImageProvider
                                    : FileImage(
                                        File(selectedFileList[index]
                                            .path
                                            .toString()),
                                      ),
                                fit: BoxFit.cover),
                            borderRadius: BorderRadius.circular(10.r),
                            color: blackColor.withOpacity(0.2),
                          ),
                        ),
                        Positioned(
                          left: 70.w,
                          bottom: 75.h,
                          child: GestureDetector(
                            onTap: () {
                              selectedFileList.removeAt(index);
                              setState(() {});
                            },
                            child: badges.Badge(
                              badgeStyle: const badges.BadgeStyle(
                                badgeColor: themeColor2,
                              ),
                              badgeContent:
                                  SvgPicture.asset(AppAssets.cancelIconXs),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        color: whiteColor,
        padding: EdgeInsets.only(bottom: 0.040.sh, left: 65.w, right: 65.w),
        child: GestureDetector(
          onTap: () => Get.back(),
          child: SizedBox(
            height: 0.056.sh,
            width: 300.w,
            child: const Button1(title: "Save"),
          ),
        ),
      ),
    );
  }
}
