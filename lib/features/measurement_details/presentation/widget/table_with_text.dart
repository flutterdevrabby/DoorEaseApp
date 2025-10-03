import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';


class TableWithText extends StatelessWidget {
  const TableWithText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Table(
          border: TableBorder.all(),
          columnWidths: <int, TableColumnWidth>{
            0: FlexColumnWidth(5),
            1: FlexColumnWidth(3),
          },
          children: <TableRow>[
            TableRow(
              children: <Widget>[
                Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 6.h, horizontal: 29.w),
                  child: Text(
                    'Name',
                    style: TextFontStyle.headline12w600cA5A5A5Poppins
                        .copyWith(color: AppColors.c353535),
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 6.h, horizontal: 29.w),
                  child: Text(
                    'Value',
                    style: TextFontStyle.headline12w600cA5A5A5Poppins
                        .copyWith(color: AppColors.c353535),
                  ),
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Swing (A)',
                ),
                TableRowWidget(
                  titile: 'RHR',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Opening Width(B)',
                ),
                TableRowWidget(
                  titile: '60.78 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Opening Height (C)',
                ),
                TableRowWidget(
                  titile: '120.08 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Hinge Size (D)',
                ),
                TableRowWidget(
                  titile: '20 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'First Hinge (E)',
                ),
                TableRowWidget(
                  titile: '40 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Second Hinge (F)',
                ),
                TableRowWidget(
                  titile: '10.34 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Third Hinge (if 4 hinges) (G)',
                ),
                TableRowWidget(
                  titile: '15 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Fourth Hinge (H)',
                ),
                TableRowWidget(
                  titile: '56 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Strike Size (I)',
                ),
                TableRowWidget(
                  titile: '38 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Top of Strike (J)',
                ),
                TableRowWidget(
                  titile: '143 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'C/L Stike Hole (K)',
                ),
                TableRowWidget(
                  titile: '87 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Threshold Height (L)',
                ),
                TableRowWidget(
                  titile: '62 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Door Thickness (O)',
                ),
                TableRowWidget(
                  titile: '90 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Hardware Rabbet (P)',
                ),
                TableRowWidget(
                  titile: '24 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Stop Height (Q)',
                ),
                TableRowWidget(
                  titile: '08 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Hinge Backset (R)',
                ),
                TableRowWidget(
                  titile: '100 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Jamb Depth (T)',
                ),
                TableRowWidget(
                  titile: '3.5 inches',
                ),
              ],
            ),
            TableRow(
              children: <Widget>[
                TableRowWidget(
                  titile: 'Jamb Thickness (U)',
                ),
                TableRowWidget(
                  titile: '1.5 inches',
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class TableRowWidget extends StatelessWidget {
  final String titile;
  const TableRowWidget({
    super.key,
    required this.titile,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 6.h, left: 29.w, bottom: 6.h),
      child: Text(
        titile,
        style: TextFontStyle.headline12w400cA5A5A5Poppins
            .copyWith(color: AppColors.c353535),
      ),
    );
  }
}
