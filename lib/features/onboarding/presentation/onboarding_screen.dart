import 'package:door_manage_app/helpers/di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/app_constants.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import '../model/contents_model.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentIndex = 0;
  late PageController _controller;
  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.h),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () {
                    appData.write(KKeyIsFirstTime, false);
                    NavigationService.navigateToReplacementUntil(
                        Routes.wellComeScreen);
                    // if (currentIndex == contents.length - 1) {}
                    // _controller.previousPage(
                    //     duration: Duration(microseconds: 100),
                    //     curve: Curves.bounceIn);
                  },
                  child: Text(
                    "skip",
                    style: TextFontStyle.headline14w500c61BBFFPoppins,
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  onPageChanged: (int index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemCount: contents.length,
                  itemBuilder: (context, index) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          contents[index].images,
                          height: 160.h,
                        ),
                        //UIHelper.verticalSpace(10.h),
                        Text(
                          contents[index].titile,
                          style: TextFontStyle.headline24w600c00121Aoppins,
                          textAlign: TextAlign.center,
                        ),
                        UIHelper.verticalSpace(12.h),
                        Text(
                          contents[index].discription,
                          style: TextFontStyle.headline14w400c414042Poppins
                              .copyWith(color: AppColors.c797878),
                          textAlign: TextAlign.center,
                        )
                      ],
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                    contents.length,
                    (index) => Container(
                          height: 10,
                          width: currentIndex == index ? 25 : 10,
                          margin: EdgeInsets.only(right: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: currentIndex == index
                                ? AppColors.c61BBFF
                                : AppColors.cAFDCFF,
                          ),
                        )),
              ),
              UIHelper.verticalSpace(22.h),
              GestureDetector(
                onTap: () {
                  if (currentIndex == contents.length - 1) {
                    appData.write(KKeyIsFirstTime, false);
                    NavigationService.navigateToReplacementUntil(
                        Routes.wellComeScreen);
                  }
                  _controller.nextPage(
                      duration: Duration(microseconds: 100),
                      curve: Curves.bounceIn);
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 19.h),
                  decoration: BoxDecoration(
                    color: AppColors.allPrimaryColor,
                    borderRadius: BorderRadius.circular(70.r),
                  ),
                  child: Center(
                    child: Text(
                      currentIndex == contents.length - 1 ? "Continue" : "Next",
                      style: TextFontStyle.headline16w500cFFFFFFPoppins,
                    ),
                  ),
                ),
              ),
              UIHelper.verticalSpace(10.h)
            ],
          ),
        ),
      ),
    );
  }
}
