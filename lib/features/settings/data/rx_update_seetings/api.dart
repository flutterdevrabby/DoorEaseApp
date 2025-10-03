import 'dart:convert';

import 'package:dio/dio.dart';


import '../../model/settings_response.dart';
import '/networks/endpoints.dart';
import '../../../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

class GetSettingsApi {
  static final GetSettingsApi _singleton = GetSettingsApi._internal();
  GetSettingsApi._internal();

  static GetSettingsApi get instance => _singleton;

  Future<SettingsResponse> getSettings() async {
    try {
      Response response = await getHttp(EndPoints.getSettings());

      if (response.statusCode == 200) {
        final data = SettingsResponse.fromRawJson(json.encode(response.data));

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
