import 'package:dogsquad/view/exports/exports_all.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class DropdownWidget extends StatefulWidget {
  final double? heightt;
  final double? widthh;
  final String hint;
  final List<String> items;

  const DropdownWidget(
      {super.key,
      this.heightt,
      this.widthh,
      required this.hint,
      required this.items});

  @override
  State<DropdownWidget> createState() => _DropdownWidgetState();
}

class _DropdownWidgetState extends State<DropdownWidget> {
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField2<String>(
      isExpanded: true,
      decoration: InputDecoration(
        // prefixIcon: Icon(Icons.email),
        filled: true,
        fillColor: whiteColor,

        hintStyle: TextStyle(color: themeColor2, fontSize: 16.h),
        contentPadding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 24.h),
        border: OutlineInputBorder(
          borderSide: const BorderSide(
            color: whiteColor,
          ),
          borderRadius: BorderRadius.all(Radius.circular(20.r)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: whiteColor,
          ),
          borderRadius: BorderRadius.all(Radius.circular(20.r)),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: whiteColor,
          ),
          borderRadius: BorderRadius.all(Radius.circular(20.r)),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: whiteColor,
          ),
          borderRadius: BorderRadius.all(Radius.circular(20.r)),
        ),
      ),
      hint: Text(
        widget.hint,
        style: TextStyle(fontSize: 16.h, color: themeColor2),
      ),
      items: widget.items
          .map((item) => DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: TextStyle(fontSize: 16.h, color: themeColor2),
                ),
              ))
          .toList(),
      validator: (value) {
        return null;
      },
      onChanged: (value) {
        value = widget.items.toString();
      },
      onSaved: (items) {
        items = widget.items.toString();
      },
      buttonStyleData: ButtonStyleData(
        height: widget.heightt,
        width: widget.widthh,
        padding: const EdgeInsets.only(right: 0),
      ),
      iconStyleData: const IconStyleData(
        icon: Icon(
          Icons.keyboard_arrow_down_rounded,
          color: grayColor,
        ),
        iconSize: 24,
      ),
      dropdownStyleData: DropdownStyleData(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
        ),
      ),
      menuItemStyleData: MenuItemStyleData(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
      ),
    );
  }
}
