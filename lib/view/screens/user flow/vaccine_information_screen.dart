// ignore_for_file: avoid_print

import 'dart:io';

import 'package:badges/badges.dart' as badges;
import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/widgets/app_textfield_widget.dart';
import 'package:dogsquad/view/widgets/auth_textfield_widget.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../widgets/custom_button_widget.dart';

class VaccineInfoScreen extends StatefulWidget {
  const VaccineInfoScreen({super.key});

  @override
  State<VaccineInfoScreen> createState() => _VaccineInfoScreenState();
}

class _VaccineInfoScreenState extends State<VaccineInfoScreen> {
  final FocusNode focusNode1 = FocusNode();
  final FocusNode focusNode2 = FocusNode();
  final FocusNode focusNode3 = FocusNode();

  String dropdownvalue = "Vaccine 1";
  List<String> items = ["Vaccine 1", "Vaccine 2", "Vaccine 3"];

  List<File> imageList = [];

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

  // final focus = FocusNode();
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
          AppStrings.vaccInfo,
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
        margin: EdgeInsets.only(top: 0.03.sh),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(50.r),
          ),
        ),
        child: ListView(
          physics: const ClampingScrollPhysics(),
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: 0.066.sw, vertical: 0.040.sh),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Vaccine Name",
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
                      isPassword: false,
                      widthh: double.infinity,
                    ),
                  ),
                  16.h.verticalSpace,
                  Text(
                    "Date",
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
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppTextField(
                          keyboard: TextInputType.number,
                          maxLen: 2,
                          focus: focusNode1,
                          onChanged: (p0) {},
                          onFieldSubmitted: (p0) {
                            FocusScope.of(context).requestFocus(focusNode2);
                          },
                          isPassword: false,
                          widthh: 117.w,
                          hint: "MM",
                        ),
                        AppTextField(
                          keyboard: TextInputType.number,
                          focus: focusNode2,
                          onFieldSubmitted: (p0) {
                            FocusScope.of(context).requestFocus(focusNode3);
                          },
                          maxLen: 2,
                          isPassword: false,
                          widthh: 117.w,
                          hint: "DD",
                        ),
                        AppTextField(
                          keyboard: TextInputType.number,
                          focus: focusNode3,
                          onFieldSubmitted: (p0) {
                            FocusScope.of(context).unfocus();
                          },
                          maxLen: 4,
                          isPassword: false,
                          widthh: 117.w,
                          hint: "YYYY",
                        ),
                      ],
                    ),
                  ),
                  16.h.verticalSpace,
                  Text(
                    "Vaccine",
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
                    child: DropdownButtonFormField2<String>(
                      isExpanded: true,
                      decoration: InputDecoration(
                        // prefixIcon: Icon(Icons.email),
                        filled: true,
                        fillColor: whiteColor,

                        hintStyle: TextStyle(
                            color: grayColor.withOpacity(0.7.r),
                            fontSize: 16.sp),
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 15.h),
                        border: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: whiteColor,
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(20.r)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: whiteColor,
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(20.r)),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: whiteColor,
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(20.r)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: whiteColor,
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(20.r)),
                        ),
                      ),
                      hint: Text(
                        'Vaccine 1',
                        style: TextStyle(
                            color: Colors.grey.withOpacity(.75),
                            fontFamily: 'Poppins',
                            fontSize: 14.sp),
                      ),
                      items: items
                          .map((item) => DropdownMenuItem<String>(
                                value: item,
                                child: Text(
                                  item,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ))
                          .toList(),
                      validator: (value) {
                        if (value == null) {
                          return 'Please select gender.';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        //Do something when selected item is changed.
                      },
                      onSaved: (value) {
                        dropdownvalue = value.toString();
                      },
                      buttonStyleData: const ButtonStyleData(
                        padding: EdgeInsets.only(right: 8),
                      ),
                      iconStyleData: const IconStyleData(
                        icon: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: mgrey,
                        ),
                        iconSize: 24,
                      ),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                      ),
                      menuItemStyleData: MenuItemStyleData(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                      ),
                    ),
                  ),
                  16.h.verticalSpace,
                  Text(
                    "Upload Images/Video",
                    style: TextStyle(
                        fontSize: 12.sp, color: grayColor.withOpacity(0.7.r)),
                  ),
                  4.h.verticalSpace,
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
          ],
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
