import 'package:dogsquad/view/core/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TabBarScreen extends StatelessWidget {
  const TabBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TabBar(
        labelColor: themeColor2,
        indicatorColor: const Color(0xffB71932),
        tabs: [
          Tab(
            child: Text('Week',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w500)),
          ),
          Tab(
            child: Text('Month',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w500)),
          ),
          Tab(
            child: Text('Year',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w500)),
          )
        ]);
  }
}
