import 'dart:convert';

import 'package:dio/dio.dart';


import '../../model/measurement_response.dart';
import '/networks/endpoints.dart';
import '../../../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

class GetRecentMeasureApi {
  static final GetRecentMeasureApi _singleton = GetRecentMeasureApi._internal();
  GetRecentMeasureApi._internal();

  static GetRecentMeasureApi get instance => _singleton;

  Future<MeasurementResponse> getRecentMeasure() async {
    try {
      Response response = await getHttp(EndPoints.recentMeasure());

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
