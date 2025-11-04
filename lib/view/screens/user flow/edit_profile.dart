// ignore_for_file: deprecated_member_use, avoid_print

import 'dart:io';

import 'package:dogsquad/controller/login_controller.dart';
import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/core/constant.dart';
import 'package:dogsquad/view/widgets/auth_textfield_widget.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final LoginController _loginController = Get.put((LoginController()));
  FocusNode focusNode = FocusNode();
  int tap = 0;
  bool activeCheck = false;
  File? _image;

  final ImagePicker _picker = ImagePicker();

  Future getImage() async {
    final pickedFile = await _picker.getImage(source: ImageSource.gallery);

    setState(() {
      if (pickedFile != null) {
        _image = File(pickedFile.path);
      } else {
        print('No image selected.');
      }
    });
  }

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
          AppStrings.profile,
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: bold,
            color: blackColor,
          ),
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
          padding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 0.040.sh,
          ),
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: GestureDetector(
                    onTap: getImage,
                    child: Container(
                      padding: EdgeInsets.all(2.r),
                      decoration: BoxDecoration(
                        color: themeColor2.withOpacity(0.06),
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(0, 10.r),
                            color: grayColor.withOpacity(0.2.r),
                            blurRadius: 24.r,
                          ),
                        ],
                        shape: BoxShape.circle,
                        border: Border.all(
                          width: 1.w,
                          color: themeColor2,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: _image != null
                            ? ClipOval(
                                child: Image.file(
                                  _image!,
                                  width: 150,
                                  height: 150,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Container(
                                decoration: BoxDecoration(
                                  color: whiteColor,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      offset: Offset(0, 10.r),
                                      color: grayColor.withOpacity(0.2.r),
                                      blurRadius: 24.r,
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(40.0),
                                  child: SvgPicture.asset(
                                    AppAssets.uploadProfile,
                                    // height: 144.h,
                                    // width: 144.w,
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
                30.h.verticalSpace,
                Text(
                  "Full Name",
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
                  child: FocusScope(
                    onFocusChange: (value) {
                      setState(() {
                        tap = value ? 2 : tap;
                      });
                    },
                    child: AuthTextField(
                      hint: "Enter Name",
                      prefixIcon: SvgPicture.asset(
                        AppAssets.person_icon,
                        colorFilter: tap == 2
                            ? const ColorFilter.mode(
                                themeColor2, BlendMode.srcIn)
                            : const ColorFilter.mode(
                                grayColor, BlendMode.srcIn),
                        fit: BoxFit.scaleDown,
                      ),
                      widthh: double.infinity,
                      isPassword: false,
                      isEnabled: tap == 2,
                    ),
                  ),
                ),
                16.h.verticalSpace,
                Text(
                  "Email",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: grayColor.withOpacity(0.7.r),
                  ),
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
                  child: FocusScope(
                    onFocusChange: (value) {
                      setState(() {
                        tap = value ? 1 : tap;
                      });
                    },
                    child: AuthTextField(
                      controller: _loginController.emailController,
                      hint: "Enter email",
                      prefixIcon: SvgPicture.asset(
                        AppAssets.emailIcon,
                        colorFilter: tap == 1
                            ? const ColorFilter.mode(
                                themeColor2, BlendMode.srcIn)
                            : const ColorFilter.mode(
                                grayColor, BlendMode.srcIn),
                        fit: BoxFit.scaleDown,
                      ),
                      widthh: double.infinity,
                      isPassword: false,
                      isEnabled: tap == 1,
                    ),
                  ),
                ),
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
                    maxlines: 6,
                  ),
                ),
                16.h.verticalSpace,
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
