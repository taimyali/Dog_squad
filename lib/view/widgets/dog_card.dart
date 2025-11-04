import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class DogCard extends StatelessWidget {
  const DogCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        // height: 388.h,
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(20.r)),
          color: whiteColor,
          boxShadow: [
            BoxShadow(
                offset: Offset(4.r, 16.r),
                color: grayColor.withOpacity(0.2.r),
                blurRadius: 24.r)
          ],
        ),
        child: Column(
          children: [
            Image.asset(AppAssets.dog_Card),
            Padding(
              padding: EdgeInsets.all(6.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Sparky",
                        style: TextStyle(
                            fontSize: 18.sp,
                            color: blackColor,
                            fontWeight: bold),
                      ),
                      Text(
                        "1.5 Years old",
                        style: TextStyle(
                            fontSize: 12.sp,
                            color: grayColor,
                            fontWeight: bold),
                      ),
                    ],
                  ),
                  8.h.verticalSpace,
                  Text(
                    "Owner",
                    style: TextStyle(
                        fontSize: 12.sp, color: grayColor, fontWeight: bold),
                  ),
                  Text(
                    "Jenny Wilson",
                    style: TextStyle(
                        fontSize: 14.sp, color: themeColor2, fontWeight: bold),
                  ),
                  8.h.verticalSpace,
                  Text(
                    "Dog Progress",
                    style: TextStyle(
                        fontSize: 18.sp, color: blackColor, fontWeight: bold),
                  ),
                  Container(
                    height: 48.h,
                    width: Get.width,
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(20.r)),
                      color: whiteColor,
                      boxShadow: [
                        BoxShadow(
                            offset: Offset(4.r, 16.r),
                            color: grayColor.withOpacity(0.4.r),
                            blurRadius: 24.r)
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        8.h.verticalSpace,
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            "59% to complete",
                            style: TextStyle(
                                fontSize: 10.h,
                                color: themeColor2,
                                fontWeight: bold),
                          ),
                        ),
                        LinearPercentIndicator(
                          lineHeight: 10.h,
                          width: 157.w,
                          percent: 0.59,
                          progressColor: themeColor2,
                          barRadius: Radius.circular(10.r),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ));
  }
}
