import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/Bar_Chart/Bar_graph.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            TabBar(
                labelColor: const Color(0xffB71932),
                indicatorColor: const Color(0xffB71932),
                tabs: [
                  Tab(
                    child: Text('Week',
                        style: TextStyle(
                            fontSize: 18.sp, fontWeight: FontWeight.w500)),
                  ),
                  Tab(
                    child: Text('Month',
                        style: TextStyle(
                            fontSize: 18.sp, fontWeight: FontWeight.w500)),
                  ),
                  Tab(
                    child: Text('Year',
                        style: TextStyle(
                            fontSize: 18.sp, fontWeight: FontWeight.w500)),
                  )
                ]),
            Expanded(
                child: TabBarView(
              children: [
                Center(
                    child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          alignment: Alignment.center,
                          height: 60.h,
                          width: 412.w,
                          color: const Color(0xffFFF4F6),
                          child: const Text(
                            'Thur, Dec 1st - Fri, Dec 8th',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 50.h,
                    ),
                    SizedBox(width: 351.w, height: 215.h, child: BarGraph())
                  ],
                )),
                const Center(
                    child: Text(
                  'Month',
                  style: TextStyle(color: Color(0xffB71932)),
                )),
                const Center(
                  child: Text(
                    'Year',
                    style: TextStyle(color: Color(0xffB71932)),
                  ),
                )
              ],
            )),
          ],
        ),
      ),
    ));
  }
}
