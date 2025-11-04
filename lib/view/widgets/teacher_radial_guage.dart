// ignore_for_file: non_constant_identifier_names

import 'dart:async';

import 'package:dogsquad/view/core/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class TeacherRadialGuage extends StatefulWidget {
  const TeacherRadialGuage({super.key});

  @override
  State<TeacherRadialGuage> createState() => _TeacherRadialGuageState();
}

class _TeacherRadialGuageState extends State<TeacherRadialGuage> {
  int _random = 0;
  String centre_text = "Trained";
  Timer? timer;
  double _pointerValue = 0;
  String _annotationValue = "";

  @override
  void initState() {
    _random = 58;
    timer = Timer.periodic(const Duration(milliseconds: 1200), (timer) {
      setState(() {
        int value = _random;
        if (value > 4 && value < 100) {
          _pointerValue = value.toDouble();
          _annotationValue = "$value";
        }
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SfRadialGauge(
      axes: <RadialAxis>[
        RadialAxis(
          annotations: <GaugeAnnotation>[
            GaugeAnnotation(
                angle: 0,
                positionFactor: 0.15,
                widget: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _annotationValue,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: bold,
                      ),
                    ),
                    Text(
                      "Trained",
                      style: TextStyle(
                          fontSize: 10.h,
                          fontWeight: FontWeight.w400,
                          color: themeColor2),
                    )
                  ],
                )),
          ],
          pointers: <GaugePointer>[
            RangePointer(
                gradient: SweepGradient(
                  colors: [
                    const Color(0xffB71932).withOpacity(0.1.r),
                    const Color(0xffB71932),
                  ],
                ),
                value: _pointerValue,
                cornerStyle: CornerStyle.bothCurve,
                enableAnimation: true,
                animationDuration: 1200,
                animationType: AnimationType.ease,
                sizeUnit: GaugeSizeUnit.factor,
                width: 0.25.w),
          ],
          showLabels: false,
          showTicks: false,
          startAngle: 270,
          endAngle: 270,
          minimum: 0,
          maximum: 90,
          // radiusFactor: 0.85,
          axisLineStyle: AxisLineStyle(
              color: whiteColor.withOpacity(0.2.r),
              thicknessUnit: GaugeSizeUnit.factor,
              thickness: 0.25.w),
        ),
      ],
    );
  }
}

class TeacherRadialGuage2 extends StatefulWidget {
  const TeacherRadialGuage2({super.key});

  @override
  State<TeacherRadialGuage2> createState() => _TeacherRadialGuage2State();
}

class _TeacherRadialGuage2State extends State<TeacherRadialGuage2> {
  int _random = 0;
  Timer? timer;
  double _pointerValue = 0;
  String _annotationValue = "";

  @override
  void initState() {
    _random = 58;
    timer = Timer.periodic(const Duration(milliseconds: 1200), (timer) {
      setState(() {
        int value = _random;
        if (value > 4 && value < 100) {
          _pointerValue = value.toDouble();
          _annotationValue = "$value";
        }
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SfRadialGauge(
      axes: <RadialAxis>[
        RadialAxis(
          annotations: <GaugeAnnotation>[
            GaugeAnnotation(
                angle: 0,
                positionFactor: 0.15,
                widget: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _annotationValue,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: bold,
                      ),
                    ),
                    Text(
                      "  Under\nTraining",
                      style: TextStyle(
                          fontSize: 10.h,
                          fontWeight: FontWeight.w400,
                          color: themeColor2),
                    )
                  ],
                )),
          ],
          pointers: <GaugePointer>[
            RangePointer(
                gradient: SweepGradient(
                  colors: [
                    const Color(0xffB71932).withOpacity(0.1.r),
                    const Color(0xffB71932),
                  ],
                ),
                value: _pointerValue,
                cornerStyle: CornerStyle.bothCurve,
                enableAnimation: true,
                animationDuration: 1200,
                animationType: AnimationType.ease,
                sizeUnit: GaugeSizeUnit.factor,
                width: 0.25.w),
          ],
          showLabels: false,
          showTicks: false,
          startAngle: 270,
          endAngle: 270,
          minimum: 0,
          maximum: 90,
          // radiusFactor: 0.85,
          axisLineStyle: AxisLineStyle(
              color: whiteColor.withOpacity(0.2.r),
              thicknessUnit: GaugeSizeUnit.factor,
              thickness: 0.25.w),
        ),
      ],
    );
  }
}
