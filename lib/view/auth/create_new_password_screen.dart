import 'package:dogsquad/view/auth/welcome_back_screen.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/widgets/auth_textfield_widget.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../controller/create_new_password_controller.dart';
import '../core/app_assets.dart';

class CreateNewPasswordScreen extends StatefulWidget {
  const CreateNewPasswordScreen({super.key});

  @override
  State<CreateNewPasswordScreen> createState() =>
      _CreateNewPasswordScreenState();
}

class _CreateNewPasswordScreenState extends State<CreateNewPasswordScreen> {
  FocusNode focusNode = FocusNode();

  int isActive = 0;

  final CreateNewPasswordController _createNewPassController = Get.put(
    (CreateNewPasswordController()),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.authBgImage),
          fit: BoxFit.fill,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: GestureDetector(
          onTap: () {
            focusNode.unfocus();
            isActive = 0;
            setState(() {});
          },
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  0.21.sh.verticalSpace,
                  Center(
                    child: Text(
                      "Create New Password",
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: bold,
                        color: blackColor,
                      ),
                    ),
                  ),
                  8.h.verticalSpace,
                  Center(
                    child: Text(
                      "Enter your new password.",
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: grayColor.withOpacity(0.7.r),
                      ),
                    ),
                  ),
                  0.123.sh.verticalSpace,
                  Text(
                    "New Password",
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
                          isActive = value ? 1 : isActive;
                        });
                      },
                      child: AuthTextField(
                        isEnabled: isActive == 1,
                        controller: _createNewPassController.setNewPassword,
                        prefixIcon: SvgPicture.asset(
                          AppAssets.emailIcon,
                          fit: BoxFit.scaleDown,
                          colorFilter: isActive == 1
                              ? const ColorFilter.mode(
                                  themeColor2, BlendMode.srcIn)
                              : const ColorFilter.mode(
                                  grayColor, BlendMode.srcIn),
                        ),
                        hint: "Password",
                        widthh: double.infinity,
                        isPassword: true,
                      ),
                    ),
                  ),
                  0.016.sh.verticalSpace,
                  Text(
                    "Re-enter Password",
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
                          isActive = value ? 2 : isActive;
                        });
                      },
                      child: AuthTextField(
                        isEnabled: isActive == 2,
                        controller: _createNewPassController.reEnterPassowrd,
                        prefixIcon: SvgPicture.asset(
                          AppAssets.prefixIcon,
                          fit: BoxFit.scaleDown,
                          colorFilter: isActive == 2
                              ? const ColorFilter.mode(
                                  themeColor2, BlendMode.srcIn)
                              : const ColorFilter.mode(
                                  grayColor, BlendMode.srcIn),
                        ),
                        hint: "Re-enter Password",
                        widthh: double.infinity,
                        isPassword: true,
                      ),
                    ),
                  ),
                  0.03.sh.verticalSpace,
                  Center(
                    child: GestureDetector(
                      onTap: () => Get.to(() => const WelcomeBackScreen()),
                      child: SizedBox(
                        height: 0.056.sh,
                        width: 300.w,
                        child: const Button1(title: "Continue"),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}



  // final CreateNewPassword _createNewPasswordController = Get.put(
  //   (CreateNewPassword()),
  // );