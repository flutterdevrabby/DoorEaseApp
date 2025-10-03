import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../gen/assets.gen.dart';
import '../gen/colors.gen.dart';


class CustomDropdown extends StatelessWidget {
  final String hintText;
  final List<String> items;
  final String? selectedValue;
  final Function(String?) onChanged;
  final Color backgroundColor;
  final bool isBorder;
  final Color? dropDownColor;

  const CustomDropdown({
    super.key,
    required this.hintText,
    required this.items,
    this.selectedValue,
    required this.onChanged,
    required this.backgroundColor,
    required this.isBorder,
    this.dropDownColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        border: isBorder ? Border.all(color: Colors.grey.shade400) : null,
        borderRadius: BorderRadius.circular(8.r),
        color: backgroundColor,
      ),
      child: DropdownButtonHideUnderline(
        
        child: DropdownButton<String>(
          
          dropdownColor: dropDownColor,
          isExpanded: true,
          hint: Text(
            hintText,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 14.sp,
            ),
          ),
          value: selectedValue,
          icon: SvgPicture.asset(
            Assets.icons.arrowDownIcon2,
            width: 18.w,
          ),
          onChanged: onChanged,
          items: items.map((String value) {
            return DropdownMenuItem<String>(
              
              value: value,
              child: Text(
                value,
                style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.c4B586B),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
