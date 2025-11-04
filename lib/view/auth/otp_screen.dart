import 'package:dogsquad/view/auth/create_new_password_screen.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:flutter/material.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';
import 'package:circular_countdown_timer/circular_countdown_timer.dart';

import '../core/app_assets.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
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
        body: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            children: [
              0.21.sh.verticalSpace,
              Center(
                child: Text(
                  "One Time Password",
                  style: TextStyle(
                    fontSize: 24.sp,
                    color: blackColor,
                    fontWeight: bold,
                  ),
                ),
              ),
              8.h.verticalSpace,
              Text(
                "Enter the code to continue.",
                style: TextStyle(
                    fontSize: 16.sp, color: grayColor.withOpacity(0.7.r)),
              ),
              0.13.sh.verticalSpace,
              Container(
                width: 0.88.sw,
                height: 83.h,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 24.r,
                      color: grayColor.withOpacity(0.1.r),
                      offset: Offset(6.r, 10.r),
                    ),
                  ],
                ),
                child: OTPTextField(
                  onChanged: (value) {},
                  onCompleted: (value) {},
                  style: TextStyle(
                    color: themeColor,
                    fontSize: 32.sp,
                    fontWeight: semiBold,
                  ),
                  fieldWidth: 73.w,
                  length: 4,
                  outlineBorderRadius: 20.r,
                  fieldStyle: FieldStyle.box,
                  otpFieldStyle: OtpFieldStyle(
                    backgroundColor: whiteColor,
                    borderColor: whiteColor,
                    disabledBorderColor: whiteColor,
                    focusBorderColor: themeColor2,
                    enabledBorderColor: whiteColor,
                    errorBorderColor: redColor,
                  ),
                ),
              ),
              CircularCountDownTimer(
                duration: 8,
                initialDuration: 0,
                controller: CountDownController(),
                width: MediaQuery.of(context).size.width / 4.w,
                height: MediaQuery.of(context).size.height / 4.h,
                ringColor: grayColor.withOpacity(0.4.r),
                ringGradient: null,
                fillColor: themeColor2,
                fillGradient: null,
                backgroundColor: whiteColor,
                backgroundGradient: null,
                strokeWidth: 20.w,
                strokeCap: StrokeCap.round,
                textStyle: TextStyle(
                    fontSize: 18.sp,
                    color: blackColor,
                    fontWeight: FontWeight.bold),
                textFormat: CountdownTextFormat.MM_SS,
                isReverse: true,
                isReverseAnimation: false,
                isTimerTextShown: true,
                autoStart: true,
                onStart: () {
                  debugPrint('Countdown Started');
                },
                onComplete: () {
                  Get.to(() => const CreateNewPasswordScreen());
                },
                onChange: (String timeStamp) {
                  debugPrint('Countdown Changed $timeStamp');
                },
              ),
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(vertical: 0.04.sh, horizontal: 40.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Code Didn’t receive?",
                style: TextStyle(
                    fontSize: 16.sp, color: grayColor.withOpacity(0.7.r)),
              ),
              4.w.horizontalSpace,
              Text(
                "Resend",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: bold,
                  color: themeColor2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
