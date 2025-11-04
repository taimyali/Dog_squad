import 'package:dogsquad/view/auth/otp_screen.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/widgets/auth_textfield_widget.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../controller/forget_password_controller.dart';
import '../core/app_assets.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  FocusNode focusNode = FocusNode();

  bool isActive = false;

  final ForgetPasswordController _forgetPassController = Get.put(
    (ForgetPasswordController()),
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
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.w),
          child: GestureDetector(
            onTap: () {
              focusNode.unfocus();

              setState(() {});
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                0.21.sh.verticalSpace,
                Center(
                  child: Text(
                    "Forgot Password?",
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
                    "Enter your registered email.",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: grayColor.withOpacity(0.7.r),
                    ),
                  ),
                ),
                0.123.sh.verticalSpace,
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
                        isActive = value;
                      });
                    },
                    child: AuthTextField(
                      isEnabled: isActive,
                      controller: _forgetPassController.forgetPassword,
                      prefixIcon: SvgPicture.asset(
                        AppAssets.emailIcon,
                        fit: BoxFit.scaleDown,
                        colorFilter: isActive
                            ? const ColorFilter.mode(
                                themeColor2, BlendMode.srcIn)
                            : const ColorFilter.mode(
                                grayColor, BlendMode.srcIn),
                      ),
                      hint: "Enter email",
                      widthh: double.infinity,
                      isPassword: false,
                    ),
                  ),
                ),
                0.03.sh.verticalSpace,
                Center(
                  child: GestureDetector(
                    onTap: () => Get.to(() => const OtpScreen()),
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
    );
  }
}
