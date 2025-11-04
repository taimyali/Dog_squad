import 'package:dogsquad/view/auth/welcome_back_screen.dart';
import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        height: Get.height,
        width: Get.width,
        padding: EdgeInsets.only(top: 0.60.sh),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppAssets.splashBgImg),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [
            AnimatedSmoothIndicator(
              // onDotClicked: ,
              activeIndex: activeIndex,
              count: 3,
              effect: WormEffect(
                activeDotColor: themeColor2,
                dotColor: Colors.grey.withOpacity(0.5),
                dotWidth: 10.w,
                dotHeight: 10.h,
              ),
            ),
            SizedBox(
              height: 0.3.sh,
              width: Get.width,
              child: PageView.builder(
                onPageChanged: (value) {
                  setState(() {
                    activeIndex = value;
                  });
                },
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Column(
                        children: [
                          0.044.sh.verticalSpace,
                          Text(
                            "Let’s Us Help You\nTrain Your Dog!",
                            style: TextStyle(
                              fontSize: 32.sp,
                              fontWeight: bold,
                              color: blackColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          0.016.sh.verticalSpace,
                          Text(
                            "We are here to train your dog\nto unlock their potential.",
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: grayColor.withOpacity(0.7.r),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 40.h),
        child: GestureDetector(
          onTap: () => Get.to(() => const WelcomeBackScreen()),
          child: SizedBox(
            height: 0.056.sh,
            width: 0.7.sw,
            child: const Button1(
              title: "Get Started",
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
