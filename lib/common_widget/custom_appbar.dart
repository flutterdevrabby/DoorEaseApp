import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/text_font_style.dart';
import '../gen/colors.gen.dart';
import '../helpers/navigation_service.dart';


class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({
    super.key,
    required this.apptitle,
    this.onBack,
    this.showTitle = true,
    this.showleading = true,
    this.showaction = false,
    this.pressActionIcon,
  });

  final String apptitle;
  final VoidCallback? onBack;
  final bool showTitle;
  final bool showleading;
  final bool? showaction;
  final VoidCallback? pressActionIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Color(0x33BEBEBE),
            blurRadius: 6,
            offset: Offset(0, 2),
            spreadRadius: 0,
          )
        ],
      ),
      child: AppBar(
        backgroundColor: AppColors.cFFFFFF,
        automaticallyImplyLeading: false,
        leading: GestureDetector(
          onTap: () {
            if (showleading) {
              NavigationService.goBack;
            }
          },
          child: showleading
              ? Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                  color: AppColors.c00121A,
                )
              : null,
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (showTitle)
              Text(
                apptitle,
                style: TextFontStyle.headline18w500c1B1F3BPoppins,
              ),
            if (showaction == false)
              Padding(
                padding: EdgeInsets.all(12.sp),
                child: GestureDetector(
                  onTap: pressActionIcon,
                  child: Icon(Icons.more_vert),
                ),
              ),
          ],
        ),
        centerTitle: true,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56.0);
}

//   @override
//   Size get preferredSize => const Size.fromHeight(56.0);
// }
// import 'package:flutter/material.dart';
// import 'package:nitrothecat_app/constants/text_font_style.dart';
// import 'package:nitrothecat_app/gen/colors.gen.dart';
// import 'package:nitrothecat_app/helpers/navigation_service.dart';

// class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
//   const CustomAppbar({
//     super.key,
//     required this.apptitle,
//     this.onBack,
//     this.showTitle = true,
//     this.showleading = true,
//     this.showaction = false,
//     this.pressActionIcon,
//     this.actionWidget,
//   });

//   final String apptitle;
//   final VoidCallback? onBack;
//   final bool showTitle;
//   final bool showleading;
//   final bool? showaction;
//   final VoidCallback? pressActionIcon;
//   final Widget? actionWidget;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         boxShadow: [
//           BoxShadow(
//             color: Color(0x33BEBEBE),
//             blurRadius: 6,
//             offset: Offset(0, 2),
//             spreadRadius: 0,
//           )
//         ],
//       ),
//       child: AppBar(
//         backgroundColor: AppColors.cFFFFFF,
//         automaticallyImplyLeading: false,
//         leading: showleading
//             ? GestureDetector(
//                 onTap: () {
//                   if (onBack != null) {
//                     onBack!();
//                   } else {
//                     NavigationService.goBack();
//                   }
//                 },
//                 child: Icon(
//                   Icons.arrow_back_ios,
//                   size: 18,
//                   color: AppColors.c00121A,
//                 ),
//               )
//             : null,
//         title: showTitle
//             ? Text(
//                 apptitle,
//                 style: TextFontStyle.headline18w500c1B1F3BPoppins,
//               )
//             : null,
//         centerTitle: true,
//         actions: (showaction == true && actionWidget != null)
//             ? [
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: actionWidget!,
//                 )
//               ]
//             : null,
//       ),
//     );
//   }

//   @override
//   Size get preferredSize => const Size.fromHeight(56.0);
// }
