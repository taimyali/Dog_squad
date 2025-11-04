import 'dart:async';

import 'package:dogsquad/view/core/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class PerformanceGuage extends StatefulWidget {
  const PerformanceGuage({super.key});

  @override
  State<PerformanceGuage> createState() => _PerformanceGuageState();
}

class _PerformanceGuageState extends State<PerformanceGuage> {
  int _random = 0;
  Timer? timer;
  double _pointerValue = 0;
  // String _annotationValue = "";

  @override
  void initState() {
    _random = 58;
    timer = Timer.periodic(const Duration(milliseconds: 1200), (timer) {
      setState(() {
        int value = _random;
        if (value > 4 && value < 100) {
          _pointerValue = value.toDouble();
          // _annotationValue = "$value";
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
                    // Text(
                    //   _annotationValue,
                    //   style: TextStyle(
                    //     fontSize: 12.sp,
                    //     fontWeight: bold,
                    //   ),
                    // ),
                    Text(
                      "78%",
                      style: TextStyle(
                          fontSize: 10.h,
                          fontWeight: FontWeight.w800,
                          color: blackColor),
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
