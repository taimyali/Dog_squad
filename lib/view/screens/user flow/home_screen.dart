import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/app_strings.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int activeIndex = 0;

  List<_SalesData> data = [
    _SalesData('Jan', 35),
    _SalesData('Feb', 28),
    _SalesData('Mar', 34),
    _SalesData('Apr', 32),
    _SalesData('May', 40)
  ];
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      padding: EdgeInsets.zero,
      physics: const ClampingScrollPhysics(),
      child: Column(
        children: [
          SizedBox(
            height: 1.75.sh,
            width: Get.width,
            child: Stack(
              children: [
                PageView.builder(
                  // scrollDirection: Axis.vertical,
                  physics: const ClampingScrollPhysics(),
                  onPageChanged: (value) {
                    setState(() {
                      activeIndex = value;
                    });
                  },
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Column(
                          children: [
                            Image.asset(
                              AppAssets.dogImage,
                              fit: BoxFit.cover,
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
                Positioned(
                  left: 0.45.sw,
                  top: 0.47.sh,
                  child: Row(
                    children: [
                      AnimatedSmoothIndicator(
                        // onDotClicked: ,
                        activeIndex: activeIndex,
                        count: 3,
                        effect: WormEffect(
                          activeDotColor: themeColor2,
                          dotColor: whiteColor,
                          dotWidth: 10.w,
                          dotHeight: 10.h,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 0.50.sh,
                  child: Container(
                    height: 2.sh,
                    width: Get.width,
                    decoration: BoxDecoration(
                      color: whiteColor,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(50.r),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 24.w,
                        right: 24.w,
                        top: 0.032.sh,
                        bottom: 0.040.sh,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // padding: EdgeInsets.zero,
                        // crossAxisAlignment: CrossAxisAlignment.start,
                        // physics: const ClampingScrollPhysics(),
                        // padding: EdgeInsets.zero,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Sparky",
                                style: TextStyle(
                                  fontSize: 24.sp,
                                  fontWeight: bold,
                                  color: blackColor,
                                ),
                              ),
                              Text(
                                "1.5 Years old",
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  color: grayColor.withOpacity(0.7.r),
                                ),
                              )
                            ],
                          ),
                          8.h.verticalSpace,
                          Row(
                            children: [
                              SvgPicture.asset(
                                AppAssets.locationIcon,
                                height: 20.h,
                              ),
                              16.w.horizontalSpace,
                              Text(
                                AppStrings.location,
                                style: TextStyle(
                                  color: themeColor2,
                                  fontSize: 16.sp,
                                ),
                              )
                            ],
                          ),
                          0.016.sh.verticalSpace,
                          Row(
                            children: [
                              Text(
                                "Assigned To",
                                style: TextStyle(
                                    fontSize: 12.sp, color: blackColor),
                              ),
                              16.w.horizontalSpace,
                              Text(
                                "David John",
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: medium,
                                ),
                              )
                            ],
                          ),
                          0.024.sh.verticalSpace,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                height: 0.072.sh,
                                width: 100.w,
                                decoration: BoxDecoration(
                                  color: whiteColor,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20.r),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      offset: Offset(4.r, 16.r),
                                      color: grayColor.withOpacity(0.2.r),
                                      blurRadius: 24.r,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    "Male",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: bold,
                                      color: themeColor,
                                    ),
                                  ),
                                ),
                              ),
                              24.w.horizontalSpace,
                              Container(
                                height: 0.072.sh,
                                width: 100.w,
                                decoration: BoxDecoration(
                                  color: whiteColor,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20.r),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      offset: Offset(4.r, 16.r),
                                      color: grayColor.withOpacity(0.2.r),
                                      blurRadius: 24.r,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    "Friendly",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: bold,
                                      color: themeColor,
                                    ),
                                  ),
                                ),
                              ),
                              24.w.horizontalSpace,
                              Container(
                                height: 0.072.sh,
                                width: 100.w,
                                decoration: BoxDecoration(
                                  color: whiteColor,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20.r),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      offset: Offset(4.r, 16.r),
                                      color: grayColor.withOpacity(0.2.r),
                                      blurRadius: 24.r,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    "Intelligent",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: bold,
                                      color: themeColor,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          0.024.sh.verticalSpace,
                          Text(
                            "About",
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: bold,
                              color: blackColor,
                            ),
                          ),
                          0.016.sh.verticalSpace,
                          Text(
                            AppStrings.dummyText3,
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: grayColor.withOpacity(0.7.r),
                            ),
                          ),
                          0.024.sh.verticalSpace,
                          Text(
                            "Stats",
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: bold,
                              color: blackColor,
                            ),
                          ),
                          0.016.sh.verticalSpace,
                          Column(
                            children: [
                              const Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  YearRow(),
                                  DayDropdown(),
                                ],
                              ),
                              SfCartesianChart(
                                primaryXAxis: CategoryAxis(),
                                // Chart title
                                // title: ChartTitle(text: 'Half yearly sales analysis'),
                                // Enable legend
                                legend: const Legend(isVisible: false),
                                // Enable tooltip
                                tooltipBehavior: TooltipBehavior(enable: true),
                                series: <ChartSeries<_SalesData, String>>[
                                  LineSeries<_SalesData, String>(
                                    dataSource: data,
                                    xValueMapper: (_SalesData sales, _) =>
                                        sales.year,
                                    yValueMapper: (_SalesData sales, _) =>
                                        sales.sales,
                                    name: 'Sales',
                                    // Enable data label
                                    dataLabelSettings: const DataLabelSettings(
                                        isVisible: true),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          // Padding(
                          //   padding: const EdgeInsets.all(8.0),
                          //   //Initialize the spark charts widget
                          //   child: SfSparkLineChart.custom(
                          //     //Enable the trackball
                          //     trackball: SparkChartTrackball(
                          //         activationMode: SparkChartActivationMode.tap),
                          //     //Enable marker
                          //     marker: SparkChartMarker(
                          //         displayMode: SparkChartMarkerDisplayMode.all),
                          //     //Enable data label
                          //     labelDisplayMode: SparkChartLabelDisplayMode.all,
                          //     xValueMapper: (int index) => data[index].year,
                          //     yValueMapper: (int index) => data[index].sales,
                          //     dataCount: 5,
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // .85.sh.verticalSpace,
        ],
      ),
    );
  }
}

class _SalesData {
  _SalesData(this.year, this.sales);

  final String year;
  final double sales;
}

class YearRow extends StatefulWidget {
  const YearRow({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _YearRowState createState() => _YearRowState();
}

class _YearRowState extends State<YearRow> {
  List<int> years = [2002, 2003, 2004, 2005]; // Example list of years
  int selectedYear = 2002; // Initial selected year

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: Image.asset(
            AppAssets.arrow_left,
            fit: BoxFit.scaleDown,
          ),
          onPressed: () {
            setState(() {
              int currentIndex = years.indexOf(selectedYear);
              if (currentIndex > 0) {
                selectedYear = years[currentIndex - 1];
              }
            });
          },
        ),
        Text(
          '$selectedYear',
          style: TextStyle(fontSize: 11.h, fontWeight: FontWeight.w400),
        ),
        IconButton(
          icon: Image.asset(
            AppAssets.arrow_right,
            fit: BoxFit.scaleDown,
          ),
          onPressed: () {
            setState(() {
              int currentIndex = years.indexOf(selectedYear);
              if (currentIndex < years.length - 1) {
                selectedYear = years[currentIndex + 1];
              }
            });
          },
        ),
      ],
    );
  }
}

class DayDropdown extends StatefulWidget {
  const DayDropdown({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _DayDropdownState createState() => _DayDropdownState();
}

class _DayDropdownState extends State<DayDropdown> {
  List<String> days = ['7 days', '30 days', '365 days']; // Example list of days
  String selectedDay = '7 days'; // Initial selected day

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      value: selectedDay,
      items: days.map((String day) {
        return DropdownMenuItem<String>(
          value: day,
          child: Row(
            children: <Widget>[
              Text(
                day,
                style: TextStyle(
                    fontSize: 9.h,
                    fontWeight: FontWeight.w400,
                    color: grayColor),
              ),
            ],
          ),
        );
      }).toList(),
      onChanged: (newValue) {
        setState(() {
          selectedDay = newValue!;
        });
      },
    );
  }
}
