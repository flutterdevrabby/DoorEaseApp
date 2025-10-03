import 'dart:convert';

import 'package:dio/dio.dart';


import '../../../home/model/measurement_response.dart';
import '/networks/endpoints.dart';
import '../../../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

class GetSubmittedMeasureApi {
  static final GetSubmittedMeasureApi _singleton =
      GetSubmittedMeasureApi._internal();
  GetSubmittedMeasureApi._internal();

  static GetSubmittedMeasureApi get instance => _singleton;

  Future<MeasurementResponse> getSubmittedMeasure() async {
    try {
      Response response = await getHttp(EndPoints.submittedMeasure());

      if (response.statusCode == 200) {
        final data =
            MeasurementResponse.fromRawJson(json.encode(response.data));

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
