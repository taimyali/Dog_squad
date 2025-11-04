// ignore_for_file: file_names

import 'package:dogsquad/controller/graph_controller.dart';
import 'package:dogsquad/view/widgets/Bar_Chart/bar_data.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class BarGraph extends StatelessWidget {
  BarGraph({super.key});

  // ignore: non_constant_identifier_names
  final BarChartController bg_controller = Get.put(BarChartController());

  @override
  Widget build(BuildContext context) {
    BarData myBarData = BarData(
      friAmount: bg_controller.WeeklySummary[0],
      satAmount: bg_controller.WeeklySummary[1],
      sunAmount: bg_controller.WeeklySummary[2],
      monAmount: bg_controller.WeeklySummary[3],
      tuesAmount: bg_controller.WeeklySummary[4],
      wedAmount: bg_controller.WeeklySummary[5],
      thurAmount: bg_controller.WeeklySummary[6],
    );
    myBarData.InitializeBarData();
    return BarChart(
      BarChartData(
          maxY: 1,
          minY: 0,
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            show: true,
            topTitles: AxisTitles(
                sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: topTitles,
            )),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  getTitlesWidget: bottomTitles),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                  showTitles: true,
                  interval: 1,
                  reservedSize: 1,
                  getTitlesWidget: leftTitles),
            ),
          ),
          barGroups: myBarData.barData
              .map((data) => BarChartGroupData(x: data.x, barRods: [
                    BarChartRodData(
                      toY: data.y,
                      color: const Color(0xffB71932),
                      width: 12.w,
                      borderRadius: BorderRadius.circular(50.r),
                    )
                  ]))
              .toList()),
    );
  }

  Widget topTitles(double value, TitleMeta meta) {
    final titles = <String>['F', 'S', 'S', 'M', 'T', 'W', 'T'];

    final Widget text = Text(
      titles[value.toInt()],
      style: TextStyle(
        color: const Color(0xff000000),
        fontWeight: FontWeight.bold,
        fontSize: 14.sp,
        fontFamily: GoogleFonts.mPlusRounded1c().fontFamily,
      ),
    );

    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 4, //margin top
      child: text,
    );
  }

  Widget bottomTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Color(0xff8B8B8B),
      fontWeight: FontWeight.bold,
      fontSize: 12,
    );
    String text;
    if (value == 6) {
      text = 'Today';
    } else {
      return Container();
    }
    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 10.h,
      child: Text(text, style: style),
    );
  }

  Widget leftTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Color(0xff8B8B8B),
      fontWeight: FontWeight.bold,
      fontSize: 12,
    );
    String text;
    if (value == 0) {
      text = '0';
    } else if (value == 1) {
      text = '1';
    } else {
      return Container();
    }
    return SideTitleWidget(
      axisSide: meta.axisSide,
      child: Text(text, style: style),
    );
  }
}
