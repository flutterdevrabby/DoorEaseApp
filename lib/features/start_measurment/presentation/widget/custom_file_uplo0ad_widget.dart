import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';


class CustomFileUploadWidget extends StatelessWidget {
  final String fileType;
  final VoidCallback onTap;
  const CustomFileUploadWidget({
    super.key,
    required this.fileType,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DottedBorder(
        // radius: Radius.circular(8.r),
        // borderType: BorderType.RRect,
        // // stackFit: StackFit.expand,
        // dashPattern: [8, 8, 8, 8],
        // color: AppColors.cE0E0E0,
        // strokeWidth: 2,
        child: Container(
          alignment: Alignment.center,
          width: double.infinity,
          height: 140.h,
          // padding: EdgeInsets.symmetric(vertical: 32.h),
          decoration: BoxDecoration(
            color: AppColors.cF8F8F8,
            //borderRadius: BorderRadius.circular(8.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(Assets.icons.uploadIcon),
              UIHelper.verticalSpace(12.h),
              Text(
                "Click to upload a door image",
                style: TextFontStyle.headline12w400cA5A5A5Poppins
                    .copyWith(color: AppColors.c1A1A1A),
              ),
              Text(fileType, style: TextFontStyle.headline10w400cFFFFFFPoppins)
            ],
          ),
        ),
      ),
    );
  }
}
