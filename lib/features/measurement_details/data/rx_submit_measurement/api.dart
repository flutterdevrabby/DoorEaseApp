import 'dart:convert';

import 'package:dio/dio.dart';


import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../../../../networks/endpoints.dart';

final class SubmitMeasurementApi {
  static final SubmitMeasurementApi _singleton =
      SubmitMeasurementApi._internal();
  SubmitMeasurementApi._internal();

  static SubmitMeasurementApi get instance => _singleton;

  Future<Map> submitMeasurement({
    required String doorName,
    required String floorNumber,
    required String buildingName,
    required String buildingLocation,
    required String notes,
    String? imageUrl,
    String? file,
    required String? swingA,
    required String? widthB,
    required String? heightC,
    required String? hingeD,
    required String? firstHingeE,
    required String? secondHingeF,
    required String? thirdHingeG,
    required String? fourthHingeH,
    required String? strikeI,
    required String? topStrikeJ,
    required String? strikeHoleK,
    required String? thresholdL,
    required String? frameM,
    required String? thicknessO,
    required String? hardwareRabbetP,
    required String? stopHeightQ,
    required String? hingeBacksetR,
    required String? jambDepthT,
    required String? jambThicknessU,
  }) async {
    try {
      Map<String, dynamic> mapData = ({
        "door_name": doorName,
        "floor_number": floorNumber,
        "building_name": buildingName,
        "building_location": buildingLocation,
        "notes": notes,
        'swing_a': swingA,
        'width_b': widthB,
        'height_c': heightC,
        'hinge_d': hingeD,
        'first_hinge_e': firstHingeE,
        'second_hinge_f': secondHingeF,
        'third_hinge_g': thirdHingeG,
        'fourth_hinge_h': fourthHingeH,
        'strike_i': strikeI,
        'top_strike_j': topStrikeJ,
        'strike_hole_k': strikeHoleK,
        'threshold_l': thresholdL,
        'frame_m': frameM,
        'thickness_o': thicknessO,
        'hardware_rabbet_p': hardwareRabbetP,
        'stop_height_q': stopHeightQ,
        'hinge_backset_r': hingeBacksetR,
        'jamb_depth_t': jambDepthT,
        'jamb_thickness_u': jambThicknessU,
        'image_url': imageUrl,
        'file': file
      });
      // FormData data = FormData.fromMap(mapData);

      // if (imageUrl != null && await File(imageUrl.path).exists()) {
      //   data.files.add(MapEntry(
      //     'image_url',
      //     await MultipartFile.fromFile(imageUrl.path),
      //   ));
      // }

      // if (file != null && await File(file.path).exists()) {
      //   data.files.add(MapEntry(
      //     'file',
      //     await MultipartFile.fromFile(file.path),
      //   ));
      // }

      // Send the request
      Response response =
          await postHttp(EndPoints.submitMeasurement(), mapData);

      // Check the response status
      if (response.statusCode == 201) {
        final data = json.decode(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      throw ErrorHandler.handle(error).failure.responseMessage;
    }
  }
}
