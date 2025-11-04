import 'package:dogsquad/view/auth/forget_password_screen.dart';
import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/screens/teacher%20flow/teacher_navbar_screen.dart';
import 'package:dogsquad/view/screens/user%20flow/user_navbar_screen.dart';
import 'package:dogsquad/view/widgets/auth_textfield_widget.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../controller/login_controller.dart';

class WelcomeBackScreen extends StatefulWidget {
  const WelcomeBackScreen({super.key});

  @override
  State<WelcomeBackScreen> createState() => WwelcomeBackScreenState();
}

class WwelcomeBackScreenState extends State<WelcomeBackScreen> {
  final LoginController _loginController = Get.put((LoginController()));
  FocusNode focusNode = FocusNode();
  int tap = 0;
  bool activeCheck = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: Get.height,
      // width: Get.width,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.welcomebackBgImg),
          fit: BoxFit.fill,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          // leading: GestureDetector(
          //   onTap: () => Get.to(() => const SegregationScreen()),
          //   child: const Icon(
          //     Icons.keyboard_backspace_rounded,
          //     color: blackColor,
          //   ),
          // ),
        ),
        body: GestureDetector(
          onTap: () {
            focusNode.unfocus();
            tap = 0;
            setState(() {});
          },
          child: Focus(
            focusNode: focusNode,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                child: Column(children: [
                  0.28.sh.verticalSpace,
                  Text(
                    "Welcome Back!",
                    style: TextStyle(
                      fontSize: 24.sp,
                      color: blackColor,
                      fontWeight: bold,
                    ),
                  ),
                  0.008.sh.verticalSpace,
                  Text(
                    "Write your credentials to log into your\naccount.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: grayColor.withOpacity(0.7.r),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                        "Password",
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
                              tap = value ? 2 : tap;
                            });
                          },
                          child: AuthTextField(
                            controller: _loginController.passwordController,
                            hint: "Password",
                            prefixIcon: SvgPicture.asset(
                              AppAssets.prefixIcon,
                              fit: BoxFit.scaleDown,
                              colorFilter: tap == 2
                                  ? const ColorFilter.mode(
                                      themeColor2, BlendMode.srcIn)
                                  : const ColorFilter.mode(
                                      grayColor, BlendMode.srcIn),
                            ),
                            widthh: double.infinity,
                            isPassword: true,
                            isEnabled: tap == 2 ? true : false,
                          ),
                        ),
                      ),
                    ],
                  ),
                  20.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            activeCheck = !activeCheck;
                          });
                        },
                        child: Row(
                          children: [
                            Container(
                              height: 18.h,
                              width: 18.h,
                              // padding: EdgeInsets.all(8.r),
                              decoration: BoxDecoration(
                                color: whiteColor,
                                border: Border.all(
                                  width: 1.w,
                                  color: themeColor2,
                                ),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5.r)),
                              ),
                              child: activeCheck
                                  ? Icon(
                                      Icons.check,
                                      size: 15.r,
                                      color: themeColor2,
                                    )
                                  : const SizedBox(),
                            ),
                            8.w.horizontalSpace,
                            Text(
                              "Remember Me",
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: grayColor.withOpacity(0.7.r),
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.to(() => const ForgetPasswordScreen());
                        },
                        child: Text(
                          "Forgot Password?",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: grayColor.withOpacity(0.7.r),
                          ),
                        ),
                      )
                    ],
                  ),
                  0.048.sh.verticalSpace,
                  GestureDetector(
                    onTap: () {
                      String text = _loginController.emailController.text
                          .trim()
                          .toLowerCase();
                      if (text == 'user') {
                        Get.to(() => const UserNavBarScreen());
                      } else if (text == 'teacher') {
                        Get.to(() => const TeacherNavBarScreen());
                      } else {
                        Get.snackbar("Invalid input", "Enter User/Teacher");
                      }
                    },
                    child: SizedBox(
                      width: 300.w,
                      height: 0.056.sh,
                      child: const Button1(title: "Log In"),
                    ),
                  ),
                  0.048.sh.verticalSpace,
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
