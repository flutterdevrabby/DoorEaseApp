import 'dart:convert';

import 'package:dio/dio.dart';

import '/networks/endpoints.dart';
import '../../../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

class DeleteMeasurementApi {
  static final DeleteMeasurementApi _singleton =
      DeleteMeasurementApi._internal();
  DeleteMeasurementApi._internal();

  static DeleteMeasurementApi get instance => _singleton;

  Future<Map> deleteMeasurement({required int id}) async {
    try {
      Response response = await deleteHttp(EndPoints.deleteMeasurement(id));

      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
