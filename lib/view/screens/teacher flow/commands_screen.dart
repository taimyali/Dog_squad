// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dogsquad/view/widgets/auth_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/app_assets.dart';
import '../../widgets/custom_button_widget.dart';

class DogCommandsScreen extends StatefulWidget {
  const DogCommandsScreen({super.key});

  @override
  State<DogCommandsScreen> createState() => _DogCommandsScreenState();
}

class _DogCommandsScreenState extends State<DogCommandsScreen> {
  List<CheckModel> commandList = [
    CheckModel(title: 'Sit'),
    CheckModel(title: 'Stay'),
    CheckModel(title: 'Down'),
    CheckModel(title: 'Come'),
    CheckModel(title: 'Heel'),
    CheckModel(title: 'Off'),
    CheckModel(title: 'Drop it'),
    CheckModel(title: 'Fetch'),
    CheckModel(title: 'Wait'),
    CheckModel(title: 'Quiet'),
    CheckModel(title: 'Place'),
    CheckModel(title: 'Stand'),
  ];

  final TextEditingController _commands = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        surfaceTintColor: backgroundColor,
        backgroundColor: backgroundColor,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: SvgPicture.asset(
            AppAssets.appBarIcon,
            fit: BoxFit.scaleDown,
          ),
        ),
        title: Text(
          "Command",
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: bold,
            color: blackColor,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.only(top: 0.030.sh),
        height: Get.height,
        width: Get.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(topRight: Radius.circular(50.r)),
          color: whiteColor,
        ),
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 0.032.sh),
          children: [
            Text(
              "Dog Command",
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
                controller: _commands,
                widthh: double.infinity,
                isPassword: false,
                hint: "Sit, Stay, Down, Come, Heel,...",
              ),
            ),
            0.024.sh.verticalSpace,
            GridView.builder(
              physics: const ClampingScrollPhysics(),
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                mainAxisExtent: 50.r,
                // crossAxisSpacing: 200.r,
                crossAxisCount: 2,
              ),
              itemCount: commandList.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return CustomCheckBox(
                  showDivider: index < commandList.length - 2,
                  index: index,
                  command: commandList[index],
                );
              },
            )
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 136.h,
        width: Get.width,
        color: whiteColor,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 64.w, vertical: 40.h),
          child: GestureDetector(
            onTap: () => Get.back(),
            child: SizedBox(
              height: 56.h,
              width: 300.w,
              child: const Button1(title: "Save"),
            ),
          ),
        ),
      ),
    );
  }
}

class CheckModel {
  String title;
  bool isEnabled;
  CheckModel({
    required this.title,
    this.isEnabled = false,
  });
}

class CustomCheckBox extends StatelessWidget {
  final CheckModel command;
  final int index;
  final bool showDivider;
  const CustomCheckBox(
      {super.key,
      required this.command,
      required this.index,
      this.showDivider = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: index.isOdd ? EdgeInsets.only(left: 95.w) : null,
      width: double.infinity,
      decoration: showDivider
          ? BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: grayColor.withOpacity(0.2.r))))
          : null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          StatefulBuilder(builder: (context, _setState) {
            return GestureDetector(
              onTap: () {
                command.isEnabled = !command.isEnabled;

                _setState(() {});
              },
              child: Container(
                  height: 20.h,
                  width: 20.w,
                  decoration: BoxDecoration(
                    color: whiteColor,
                    border: Border.all(width: 1.5.w, color: themeColor2),
                    borderRadius: BorderRadius.all(
                      Radius.circular(5.r),
                    ),
                  ),
                  child: command.isEnabled
                      ? Icon(
                          Icons.check_sharp,
                          color: themeColor2,
                          size: 15.r,
                        )
                      : const SizedBox()),
            );
          }),
          16.w.horizontalSpace,
          Text(
            command.title.toString(),
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: bold,
              color: blackColor,
            ),
          )
        ],
      ),
    );
  }
}
