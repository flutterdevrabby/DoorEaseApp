import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../measurement_details/model/measurement_details_response.dart' show Data;

class PdfScreen extends StatefulWidget {
  final Data data;
  const PdfScreen({super.key, required this.data});

  @override
  State<PdfScreen> createState() => _PdfScreenState();
}

class _PdfScreenState extends State<PdfScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Preview Document",
          style: TextFontStyle.headline18w500c1B1F3BPoppins,
        ),
      ),
      body: PdfPreview(
        build: (context) => makePdf(widget.data),
      ),
    );
  }
}

Future<Uint8List> makePdf(Data data) async {
  final pdf = pw.Document();

  // Load the logo from assets
  final ByteData logoData =
      await rootBundle.load(Assets.images.doorCasing.path);
  final Uint8List logoBytes = logoData.buffer.asUint8List();

  // Load Google Fonts
  final fontRegular = await PdfGoogleFonts.soraRegular();
  final fontBold = await PdfGoogleFonts.soraBold();

  // Reusable TableRow for content
  pw.TableRow createTableRow(String label, String value) {
    return pw.TableRow(
      children: [
        pw.Padding(
          padding: pw.EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          child: pw.Text(
            label,
            style: pw.TextStyle(
              fontSize: 14.sp,
              fontWeight: pw.FontWeight.bold,
              font: fontBold,
            ),
          ),
        ),
        pw.Padding(
          padding: pw.EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 8.h,
          ),
          child: pw.Text(
            value, // Display 'N/A' if the value is null
            style: pw.TextStyle(
              fontSize: 14.sp,
              font: fontRegular,
            ),
          ),
        ),
      ],
    );
  }

  // First page with title and content
  pdf.addPage(
    pw.Page(
      margin: pw.EdgeInsets.all(40.sp),
      pageFormat: PdfPageFormat.a4,
      build: (context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  "Door Information",
                  style: pw.TextStyle(
                    fontSize: 30.sp,
                    fontWeight: pw.FontWeight.bold,
                    font: fontBold,
                  ),
                ),
                pw.Image(
                  pw.MemoryImage(logoBytes),
                  height: 100.h,
                  width: 100.w,
                ),
              ],
            ),
            pw.SizedBox(height: 20),
            pw.Align(
              alignment: pw.Alignment.center,
              child: pw.Text(
                "About this Door",
                style: pw.TextStyle(
                  fontSize: 24.sp,
                  fontWeight: pw.FontWeight.bold,
                  font: fontBold,
                ),
              ),
            ),
            pw.SizedBox(height: 30.h),
            // Display main data here in rows
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  "Door Name",
                  style: pw.TextStyle(
                    fontSize: 16.sp,
                    fontWeight: pw.FontWeight.bold,
                    font: fontBold,
                  ),
                ),
                pw.Text(
                  data.doorName ?? 'N/A',
                  style: pw.TextStyle(
                    fontSize: 18.sp,
                    font: fontRegular,
                  ),
                ),
              ],
            ),
            pw.SizedBox(height: 6.h),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  "Floor Number",
                  style: pw.TextStyle(
                    fontSize: 16.sp,
                    fontWeight: pw.FontWeight.bold,
                    font: fontBold,
                  ),
                ),
                pw.Text(
                  data.floorNumber ?? 'N/A',
                  style: pw.TextStyle(
                    fontSize: 18.sp,
                    font: fontRegular,
                  ),
                ),
              ],
            ),
            pw.SizedBox(height: 6.h),

            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  "Building Name",
                  style: pw.TextStyle(
                    fontSize: 16.sp,
                    fontWeight: pw.FontWeight.bold,
                    font: fontBold,
                  ),
                ),
                pw.Text(
                  data.buildingName ?? 'N/A',
                  style: pw.TextStyle(
                    fontSize: 18.sp,
                    font: fontRegular,
                  ),
                ),
              ],
            ),
            pw.SizedBox(height: 6.h),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  "Building Location",
                  style: pw.TextStyle(
                    fontSize: 16.sp,
                    fontWeight: pw.FontWeight.bold,
                    font: fontBold,
                  ),
                ),
                pw.Text(
                  data.buildingLocation ?? 'N/A',
                  style: pw.TextStyle(
                    fontSize: 18.sp,
                    font: fontRegular,
                  ),
                ),
              ],
            ),

            // Add other rows similarly (Floor Number, Building Name, etc.)

            // pw.SizedBox(height: 30.h),
            // pw.Align(
            //   alignment: pw.Alignment.center,
            //   child: pw.Text(
            //     "Additional Information",
            //     style: pw.TextStyle(
            //       fontSize: 24.sp,
            //       fontWeight: pw.FontWeight.bold,
            //       font: fontBold,
            //     ),
            //   ),
            // ),
            pw.SizedBox(height: 20.h),
            // Add table of data fields here
            pw.Table(
              border: pw.TableBorder.all(width: 1, color: PdfColors.black),
              columnWidths: {
                0: pw.FixedColumnWidth(200.w),
                1: pw.FixedColumnWidth(300.w),
              },
              children: [
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 10.h,
                      ),
                      child: pw.Text(
                        "Name",
                        style: pw.TextStyle(
                          fontSize: 16.sp,
                          fontWeight: pw.FontWeight.bold,
                          font: fontBold,
                        ),
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 10.h,
                      ),
                      child: pw.Text(
                        "Value",
                        style: pw.TextStyle(
                          fontSize: 16.sp,
                          fontWeight: pw.FontWeight.bold,
                          font: fontBold,
                        ),
                      ),
                    ),
                  ],
                ),
                // Example rows (you can loop or hardcode here)
                createTableRow("Swing(A)", data.swingA ?? 'N/A'),
                createTableRow("Opening Width (B)", data.widthB ?? 'N/A'),
                createTableRow("Opening Height (C)", data.heightC ?? 'N/A'),
                createTableRow("Hinge Size (D)", data.hingeD ?? 'N/A'),
                createTableRow("First Hinge (E)", data.firstHingeE ?? 'N/A'),
                createTableRow("Second Hinge (F)", data.secondHingeF ?? 'N/A'),
                createTableRow("Third Hinge (G)", data.thirdHingeG ?? 'N/A'),
                createTableRow("Fourth Hinge (H)", data.fourthHingeH ?? 'N/A'),
                createTableRow("Strike Size (I)", data.strikeI ?? 'N/A'),
                createTableRow("Top of Strike (J)", data.topStrikeJ ?? 'N/A'),

                // createTableRow("Strike Size (I)", data.swingA ?? 'N/A'),
                // createTableRow("Top of Strike (J)", data.swingA ?? 'N/A'),
                // createTableRow("Swing", data.swingA ?? 'N/A'),
                // Add more rows if needed
              ],
            ),
          ],
        );
      },
    ),
  );

  // Second page without the title
  pdf.addPage(
    pw.Page(
      margin: pw.EdgeInsets.all(40.sp),
      pageFormat: PdfPageFormat.a4,
      build: (context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            // Continue from where the first page ends without repeating the title
            // Only add content from here
            pw.Table(
              border: pw.TableBorder.all(width: 1, color: PdfColors.black),
              columnWidths: {
                0: pw.FixedColumnWidth(200.w),
                1: pw.FixedColumnWidth(300.w),
              },
              children: [
                createTableRow(
                    "C/L Strike Hole (K)", data.strikeHoleK ?? 'N/A'),
                createTableRow("Treshold Height (L)", data.thresholdL ?? 'N/A'),
                createTableRow("Door Thickness (O)", data.thicknessO ?? 'N/A'),
                createTableRow(
                    "Hardware Rabbet (P)", data.hardwareRabbetP ?? 'N/A'),
                createTableRow("Stop Height (Q)", data.stopHeightQ ?? 'N/A'),
                createTableRow(
                    "Hinge Backset (R)", data.hingeBacksetR ?? 'N/A'),
                createTableRow("Jamp Depth (T)", data.jambDepthT ?? 'N/A'),
                createTableRow(
                    "Jamb Thickness (U)", data.jambThicknessU ?? 'N/A'),
                // Add more rows if needed
              ],
            ),
          ],
        );
      },
    ),
  );

  return pdf.save();
}
