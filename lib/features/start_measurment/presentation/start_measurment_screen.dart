import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common_widget/custom_appbar.dart';


class StartMeasurmentScreen extends StatefulWidget {
  const StartMeasurmentScreen({super.key});

  @override
  State<StartMeasurmentScreen> createState() => _StartMeasurmentScreenState();
}

class _StartMeasurmentScreenState extends State<StartMeasurmentScreen> {
  int currentIndex = 0;
  final int totalPages = 7;
  final PageController pageCnt = PageController();
  // void _nextPage() {
  //   if (currentIndex < totalPages) {
  //     setState(() {
  //       currentIndex++;
  //     });
  //     pageCnt.nextPage(
  //       duration: const Duration(milliseconds: 300),
  //       curve: Curves.easeInOut,
  //     );
  //   } else {
  //     // Submit logic here
  //     log("navigate to next page");
  //     NavigationService.navigateTo(Routes.measurmentDetailsScreen);
  //   }
  // }

  // void _previousPage() {
  //   if (currentIndex > 0) {
  //     setState(() {
  //       currentIndex--;
  //     });
  //     pageCnt.previousPage(
  //       duration: const Duration(milliseconds: 300),
  //       curve: Curves.easeInOut,
  //     );
  //   }
  // }

  // final List<Widget> steps = [
  //   Step1(),
  //   Step2(),
  //   Step3(),
  //   Step4(),
  //   Step5(),
  //   Step6(),
  //   Step7(),
  //   Step8(),
  // ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 55.h),
        child: const CustomAppbar(
          apptitle: 'New Measurement',
          showaction: true,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
        // child: Column(
        //   children: [
        //     Expanded(
        //       child: PageView(
        //         controller: pageCnt,
        //         onPageChanged: (index) {
        //           setState(() {
        //             currentIndex = index;
        //           });
        //         },
        //         children: steps,
        //       ),
        //     ),
        //     Row(
        //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //       children: [
        //         if (currentIndex > 0)
        //           GestureDetector(
        //             onTap: () {
        //               _previousPage();
        //             },
        //             child: Container(
        //               padding:
        //                   EdgeInsets.symmetric(vertical: 8.h, horizontal: 30.w),
        //               decoration: BoxDecoration(
        //                   border: Border.all(color: AppColors.allPrimaryColor),
        //                   borderRadius: BorderRadius.circular(6.r)),
        //               child: Text(
        //                 "Back",
        //                 style: TextFontStyle.headline14w400c414042Poppins
        //                     .copyWith(color: AppColors.allPrimaryColor),
        //               ),
        //             ),
        //           )
        //         else
        //           Expanded(child: SizedBox()),
        //         GestureDetector(
        //           onTap: () {
        //             _nextPage();
        //           },
        //           child: Container(
        //             padding:
        //                 EdgeInsets.symmetric(vertical: 8.h, horizontal: 30.w),
        //             decoration: BoxDecoration(
        //                 color: AppColors.allPrimaryColor,
        //                 borderRadius: BorderRadius.circular(6.r)),
        //             child: Text(
        //               currentIndex == totalPages ? "Save" : "Next",
        //               style: TextFontStyle.headline14w400c414042Poppins
        //                   .copyWith(color: AppColors.cFFFFFF),
        //             ),
        //           ),
        //         ),
        //       ],
        //     )
        //   ],
        // ),
      ),
    );
  }
}
