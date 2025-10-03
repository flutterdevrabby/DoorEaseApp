import 'dart:convert';

import 'package:dio/dio.dart';


import '../../../home/model/measurement_response.dart';
import '/networks/endpoints.dart';
import '../../../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

class GetSavedMeasureApi {
  static final GetSavedMeasureApi _singleton = GetSavedMeasureApi._internal();
  GetSavedMeasureApi._internal();

  static GetSavedMeasureApi get instance => _singleton;

  Future<MeasurementResponse> getSavedMeasure() async {
    try {
      Response response = await getHttp(EndPoints.savedMeasure());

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
