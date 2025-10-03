import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import '../../../common_widget/custom_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../networks/api_access.dart';
import '../model/term_response.dart';


class TermsAndCodition extends StatefulWidget {
  const TermsAndCodition({super.key});

  @override
  State<TermsAndCodition> createState() => _TermsAndCoditionState();
}

class _TermsAndCoditionState extends State<TermsAndCodition> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 55.h),
        child: const CustomAppbar(
          apptitle: 'Terms of Service',
          showaction: true,
        ),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: StreamBuilder(
          stream: getTermRx.getTermStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasData) {
              TermResponse response = snapshot.data;
              // final data = response.data
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                child: HtmlWidget(
                  response.data?.pageContent ?? 'No description',
                  textStyle: TextFontStyle.headline14w400c414042Poppins
                      .copyWith(
                          fontSize: 12.sp,
                          color: AppColors.c141414,
                          fontWeight: FontWeight.w300),
                  customStylesBuilder: (element) {
                    if (element.classes.contains('highlight')) {
                      return {'color': 'blue'};
                    }
                    return null;
                  },
                  customWidgetBuilder: (element) {
                    if (element.attributes['foo'] == 'bar') {
                      // Render a custom widget if needed
                    }
                    return null;
                  },
                  renderMode: RenderMode.column,
                ),
              );
            } else {
              return SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
