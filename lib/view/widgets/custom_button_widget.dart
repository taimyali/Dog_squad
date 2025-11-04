import 'package:flutter/material.dart';

import '../exports/exports_all.dart';

class Button1 extends StatelessWidget {
  final String title;
  const Button1({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: themeColor,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            offset: Offset(8.r, 20.r),
            blurRadius: 40.r,
            color: themeColor.withOpacity(0.4.r),
          ),
        ],
      ),
      child: Center(
        child: Text(
          title,
          style:
              TextStyle(fontSize: 16.sp, color: whiteColor, fontWeight: bold),
        ),
      ),
    );
  }
}

class Button2 extends StatelessWidget {
  final String title;
  const Button2({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          width: 1.w,
          color: grayColor.withOpacity(0.4.r),
        ),
        color: whiteColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Center(
        child: Text(
          title,
          style:
              TextStyle(fontSize: 16.sp, color: themeColor, fontWeight: bold),
        ),
      ),
    );
  }
}

class Button3 extends StatelessWidget {
  final String title;
  const Button3({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: 100.w,
      decoration: BoxDecoration(
        border: Border.all(
          width: 2.w,
          color: Colors.black.withOpacity(0.2),
        ),
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
              fontSize: 18.sp, color: Colors.black, fontWeight: semiBold),
        ),
      ),
    );
  }
}

class MyCustomButton extends StatelessWidget {
  final String title;
  const MyCustomButton({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: themeColor.withOpacity(0.2),
              offset: const Offset(
                5.0,
                5.0,
              ),
              blurRadius: 15.0,
              spreadRadius: 1.0,
            ), //BoxShadow
            //BoxShadow
          ],
          color: const Color(0xff2197E2),
          borderRadius: BorderRadius.circular(100.r)),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
              fontSize: 12.sp, color: whiteColor, fontWeight: regular),
        ),
      ),
    );
  }
}
