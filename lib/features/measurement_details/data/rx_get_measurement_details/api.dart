import 'dart:convert';

import 'package:dio/dio.dart';


import '../../model/measurement_details_response.dart';
import '/networks/endpoints.dart';
import '../../../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

class GetMeasurementDetailsApi {
  static final GetMeasurementDetailsApi _singleton =
      GetMeasurementDetailsApi._internal();
  GetMeasurementDetailsApi._internal();

  static GetMeasurementDetailsApi get instance => _singleton;

  Future<MeasurementDetailsResponse> getMeasurementDetails(
      {required int id}) async {
    try {
      Response response = await getHttp(EndPoints.getMeasurementDetails(id));

      if (response.statusCode == 200) {
        final data =
            MeasurementDetailsResponse.fromRawJson(json.encode(response.data));

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
