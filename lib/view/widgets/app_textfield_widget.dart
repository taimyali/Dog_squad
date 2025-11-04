// ignore_for_file: camel_case_extensions, must_be_immutable, prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';

import '../exports/exports_all.dart';

extension extString on String {
  bool get isValidEmail {
    final emailRegExp = RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    return emailRegExp.hasMatch(this);
  }

  bool get isValidName {
    final nameRegExp =
        RegExp(r"^\s*([A-Za-z]{1,}([\.,] |[-']| ))+[A-Za-z]+\.?\s*$");
    return nameRegExp.hasMatch(this);
  }

  bool get isValidPassword {
    final passwordRegExp = RegExp(
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\><*~]).{8,}/pre>');
    return passwordRegExp.hasMatch(this);
  }

  bool get isNotNull {
    // ignore: unrelated_type_equality_checks
    return this != 0;
  }

  bool get isValidPhone {
    final phoneRegExp = RegExp(r"^\+?0[0-9]{10}$");
    return phoneRegExp.hasMatch(this);
  }
}

class AppTextField extends StatefulWidget {
  // final FocusNode focus;
  final submit;
  final widthh;
  double? labelfont;
  void Function(String)? onChanged;
  void Function(String)? onFieldSubmitted;
  String? text;
  final controller;
  final suffixIcon;
  int? maxLen;
  final validator;
  final isPassword;
  // final labelText;
  final prefixIcon;
  final hint;
  double? fontsize;
  final colors;
  var icon;
  final heightt;
  final maxlines;
  final fborder;
  final eborder;
  final keyboard;
  bool? isEnabled;
  FocusNode? focus;
  AppTextField(
      {Key? key,
      // this.focus
      this.labelfont,
      this.onFieldSubmitted,
      this.submit,
      this.colors,
      this.fontsize,
      this.maxLen,
      this.text,
      this.controller,
      this.hint,
      this.validator,
      this.icon,
      this.suffixIcon,
      required this.widthh,
      required this.isPassword,
      this.prefixIcon,
      this.heightt,
      this.maxlines,
      this.fborder,
      this.eborder,
      this.keyboard,
      this.focus,
      this.isEnabled,
      this.onChanged
      // required this.labelText,
      })
      : super(key: key);

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool isObes = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.widthh,
      height: widget.heightt,
      child: TextFormField(
        // textInputAction: TextInputAction.next,
        onFieldSubmitted: widget.onFieldSubmitted,
        maxLength: widget.maxLen,
        onChanged: widget.onChanged,
        textAlign: TextAlign.center,
        onTapOutside: (_) => widget.focus?.unfocus(),
        focusNode: widget.focus,
        maxLines: widget.maxlines ?? 1,
        obscureText: widget.isPassword == true ? isObes : false,
        cursorColor: Colors.transparent,
        keyboardType: widget.keyboard,
        style: TextStyle(
          fontSize: 16.sp,
          color: themeColor2,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          counterText: "",
          // contentPadding: EdgeInsets.symmetric(vertical: 20.h),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          // prefixIcon: Icon(Icons.email),
          filled: true,
          fillColor: whiteColor,
          prefixIcon: widget.prefixIcon,
          labelText: widget.text,
          hintText: widget.hint,
          labelStyle: TextStyle(
            fontSize: 12.sp,
          ),

          suffixIcon: widget.isPassword == true
              ? GestureDetector(
                  onTap: () {
                    setState(() {
                      isObes = !isObes;
                    });
                  },
                  child: Icon(
                    isObes == false
                        ? Icons.visibility_rounded
                        : Icons.visibility_off_rounded,
                    color:
                        (widget.isEnabled ?? false) ? themeColor2 : grayColor,
                    size: 22.r,
                  ),
                )
              : widget.suffixIcon,
          hintStyle:
              TextStyle(color: grayColor.withOpacity(0.7.r), fontSize: 16.sp),

          contentPadding: EdgeInsets.symmetric(vertical: 20.h),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: whiteColor, width: 1.w),
            borderRadius: BorderRadius.all(Radius.circular(20.0.r)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: themeColor2, width: 1.w),
            borderRadius: BorderRadius.all(Radius.circular(20.0.r)),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: whiteColor, width: 1.w),
            borderRadius: BorderRadius.all(Radius.circular(20.0.r)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: whiteColor, width: 1.w),
            borderRadius: BorderRadius.all(Radius.circular(20.0.r)),
          ),
        ),
      ),
    );
  }
}
