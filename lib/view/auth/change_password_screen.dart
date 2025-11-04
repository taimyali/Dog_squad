import 'package:dogsquad/view/widgets/auth_textfield_widget.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../controller/change_password_controller.dart';
import '../core/app_assets.dart';
import '../core/app_strings.dart';
import '../exports/exports_all.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final ChangePasswordController _controller =
      Get.put((ChangePasswordController()));
  bool ontap = false;
  bool ontap2 = false;
  bool ontap3 = false;

  FocusNode focusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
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
          AppStrings.changePass,
          style: TextStyle(fontWeight: bold, fontSize: 24.sp),
        ),
        centerTitle: true,
      ),
      body: GestureDetector(
        onTap: () => focusNode.unfocus(),
        child: Container(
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
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Focus(
              focusNode: focusNode,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  0.040.sh.verticalSpace,
                  Text(
                    "Existing Password",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: grayColor,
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
                        setState(
                          () {
                            ontap = value;
                          },
                        );
                      },
                      child: AuthTextField(
                        controller: _controller.existingPassword,
                        prefixIcon: SvgPicture.asset(
                          AppAssets.prefixIcon,
                          fit: BoxFit.scaleDown,
                          colorFilter: ontap
                              ? const ColorFilter.mode(
                                  themeColor2, BlendMode.srcIn)
                              : const ColorFilter.mode(
                                  grayColor, BlendMode.srcIn),
                        ),
                        isEnabled: ontap,
                        hint: "Enter existing password",
                        widthh: 0.88.sw,
                        isPassword: true,
                        maxlines: 1,
                      ),
                    ),
                  ),
                  0.016.sh.verticalSpace,
                  Text(
                    "New Password",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: grayColor,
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
                        setState(
                          () {
                            ontap2 = value;
                          },
                        );
                      },
                      child: AuthTextField(
                        controller: _controller.newPassword,
                        prefixIcon: SvgPicture.asset(
                          AppAssets.prefixIcon,
                          fit: BoxFit.scaleDown,
                          colorFilter: ontap2
                              ? const ColorFilter.mode(
                                  themeColor2, BlendMode.srcIn)
                              : const ColorFilter.mode(
                                  grayColor, BlendMode.srcIn),
                        ),
                        isEnabled: ontap2,
                        hint: "Password",
                        widthh: 0.88.sw,
                        isPassword: true,
                        maxlines: 1,
                      ),
                    ),
                  ),
                  0.016.sh.verticalSpace,
                  Text(
                    "Re-enter Password",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: grayColor,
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
                      onFocusChange: (v) {
                        setState(
                          () {
                            ontap3 = v;
                          },
                        );
                      },
                      child: AuthTextField(
                        controller: _controller.reEnterPassword,
                        prefixIcon: SvgPicture.asset(
                          AppAssets.prefixIcon,
                          fit: BoxFit.scaleDown,
                          colorFilter: ontap3
                              ? const ColorFilter.mode(
                                  themeColor2, BlendMode.srcIn)
                              : const ColorFilter.mode(
                                  grayColor, BlendMode.srcIn),
                        ),
                        isEnabled: ontap3,
                        hint: "Re-enter password",
                        widthh: 0.88.sw,
                        isPassword: true,
                        maxlines: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 40.h),
        child: GestureDetector(
          onTap: () => Get.back(),
          child: SizedBox(
            height: 56.h,
            width: 300.w,
            child: const Button1(title: "Change Password"),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
