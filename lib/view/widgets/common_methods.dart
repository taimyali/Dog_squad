import 'package:dogsquad/view/auth/welcome_back_screen.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/screens/teacher%20flow/view_assigned_dog_screen.dart';
import 'package:dogsquad/view/widgets/auth_textfield_widget.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';

Future<dynamic> signOutDialogue(BuildContext context) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(30.r),
          ),
        ),
        // contentPadding: const EdgeInsets.all(15),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        // shadowColor: Colors.white,
        actions: [
          Container(
            // padding: const EdgeInsets.all(15),
            // height: 255.h,
            width: 365.w,
            decoration: BoxDecoration(
              color: Colors.white,
              backgroundBlendMode: BlendMode.darken,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                30.h.verticalSpace,
                Text(
                  'Logout',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: bold,
                    color: blackColor,
                  ),
                ),
                16.h.verticalSpace,
                Text(
                  'Are you sure you want\nto logout?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 16.sp,
                      color: blackColor,
                      fontWeight: FontWeight.w400),
                ),
                0.024.sh.verticalSpace,
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: SizedBox(
                          height: 48.h,
                          child: const Button1(title: "Cancel"),
                        ),
                      ),
                    ),
                    16.w.horizontalSpace,
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Get.offAll(() => const WelcomeBackScreen());
                        },
                        child: SizedBox(
                          height: 48.h,
                          child: const Button2(title: "Logout"),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    },
  );
}

Future<dynamic> rejectDialogue(BuildContext context) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(30.r),
          ),
        ),
        // contentPadding: const EdgeInsets.all(15),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        // shadowColor: Colors.white,
        actions: [
          Container(
            // padding: const EdgeInsets.all(15),
            // height: 255.h,
            width: 365.w,
            decoration: BoxDecoration(
              color: Colors.white,
              backgroundBlendMode: BlendMode.darken,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                30.h.verticalSpace,
                Text(
                  'Reject',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: bold,
                    color: blackColor,
                  ),
                ),
                16.h.verticalSpace,
                Text(
                  'Are you sure you wish\nto dismiss this request?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 16.sp,
                      color: blackColor,
                      fontWeight: FontWeight.w400),
                ),
                0.024.sh.verticalSpace,
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: SizedBox(
                            height: 48.h,
                            child: const Button1(title: "No"),
                          )),
                    ),
                    16.w.horizontalSpace,
                    Expanded(
                      child: GestureDetector(
                          onTap: () {
                            Get.close(1);
                            Get.to(() => const ViewAssignedDogScreen());
                          },
                          child: SizedBox(
                            height: 48.h,
                            child: const Button2(title: "Yes"),
                          )),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    },
  );
}

Future<dynamic> reportDialogue(BuildContext context) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(30.r),
          ),
        ),
        // contentPadding: const EdgeInsets.all(15),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        // shadowColor: Colors.white,
        actions: [
          Container(
            // padding: const EdgeInsets.all(15),
            // height: 255.h,
            width: 365.w,
            decoration: BoxDecoration(
              color: Colors.white,
              backgroundBlendMode: BlendMode.darken,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                30.h.verticalSpace,
                Text(
                  'Report Send',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: bold,
                    color: blackColor,
                  ),
                ),
                16.h.verticalSpace,
                Text(
                  'Report has been sent to\nthe NPO',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 16.sp,
                      color: blackColor,
                      fontWeight: FontWeight.w400),
                ),
                0.024.sh.verticalSpace,
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: SizedBox(
                            height: 56.h,
                            width: 300.h,
                            child:
                                const Center(child: Button1(title: "Go Back")),
                          )),
                    ),
                    16.w.horizontalSpace,
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    },
  );
}

Future<dynamic> walkDialogue(BuildContext context) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(30.r),
          ),
        ),
        // contentPadding: const EdgeInsets.all(15),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        // shadowColor: Colors.white,
        actions: [
          Container(
            // padding: const EdgeInsets.all(15),
            // height: 255.h,
            width: 365.w,
            decoration: BoxDecoration(
              color: Colors.white,
              backgroundBlendMode: BlendMode.darken,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                30.h.verticalSpace,
                Text(
                  "Walk Distance",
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
                    keyboard: TextInputType.number,
                    isPassword: false,
                    hint:
                        "                                                  KM",
                  ),
                ),
                0.024.sh.verticalSpace,
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: SizedBox(
                            height: 56.h,
                            child: const Button1(title: "Save"),
                          )),
                    ),
                    16.w.horizontalSpace,
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    },
  );
}

Future<dynamic> deleteDialogue(BuildContext context) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(30.r),
          ),
        ),
        // contentPadding: const EdgeInsets.all(15),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        // shadowColor: Colors.white,
        actions: [
          Container(
            // padding: const EdgeInsets.all(15),
            // height: 255.h,
            width: 365.w,
            decoration: BoxDecoration(
              color: Colors.white,
              backgroundBlendMode: BlendMode.darken,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                30.h.verticalSpace,
                Text(
                  'Delete',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: bold,
                    color: blackColor,
                  ),
                ),
                16.h.verticalSpace,
                Text(
                  'Are you sure you want\nto delete your account?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 16.sp,
                      color: blackColor,
                      fontWeight: FontWeight.w400),
                ),
                0.024.sh.verticalSpace,
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: SizedBox(
                          height: 48.h,
                          child: const Button1(title: "Cancel"),
                        ),
                      ),
                    ),
                    16.w.horizontalSpace,
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Get.offAll(() => const WelcomeBackScreen());
                        },
                        child: SizedBox(
                          height: 48.h,
                          child: const Button2(title: "Delete"),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    },
  );
}
