
import 'package:flutter/material.dart';

import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';



class CustomDoorInformationWidget extends StatelessWidget {
  final String doorName;
  final String floorName;
  final String buildingName;
  final String buildingLocation;
  const CustomDoorInformationWidget({
    super.key,
    required this.doorName,
    required this.floorName,
    required this.buildingName,
    required this.buildingLocation,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.start,
      text: TextSpan(
        text: "Door Name: ",
        style: TextFontStyle.headline13w500c393939Poppins
            .copyWith(color: AppColors.c353535),
        children: [
          TextSpan(
            text: doorName,
            style: TextFontStyle.headline13w400c393939Poppins
                .copyWith(color: AppColors.c5F5F5F),
          ),
          TextSpan(
            text: " , ",
            style: TextFontStyle.headline13w500c393939Poppins
                .copyWith(color: AppColors.c353535),
          ),
          TextSpan(
            text: "Floor Number: ",
            style: TextFontStyle.headline13w500c393939Poppins
                .copyWith(color: AppColors.c353535),
          ),
          TextSpan(
            text: floorName,
            style: TextFontStyle.headline13w500c393939Poppins
                .copyWith(color: AppColors.c353535),
          ),
          TextSpan(
            text: " , ",
            style: TextFontStyle.headline13w500c393939Poppins
                .copyWith(color: AppColors.c353535),
          ),
          TextSpan(
            text: "Building Name: ",
            style: TextFontStyle.headline13w500c393939Poppins
                .copyWith(color: AppColors.c353535),
          ),
          TextSpan(
            text: buildingName,
            style: TextFontStyle.headline13w400c393939Poppins
                .copyWith(color: AppColors.c5F5F5F),
          ),
          TextSpan(
            text: " , ",
            style: TextFontStyle.headline13w500c393939Poppins
                .copyWith(color: AppColors.c353535),
          ),
          TextSpan(
            text: "Building Location: ",
            style: TextFontStyle.headline13w500c393939Poppins
                .copyWith(color: AppColors.c353535),
          ),
          TextSpan(
            text: buildingLocation,
            style: TextFontStyle.headline13w400c393939Poppins
                .copyWith(color: AppColors.c5F5F5F),
          ),
        ],
      ),
    );
  }
}
