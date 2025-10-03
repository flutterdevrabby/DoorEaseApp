import 'dart:convert';

import 'package:dio/dio.dart';

import '/networks/endpoints.dart';
import '../../../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/exception_handler/data_source.dart';

class ClearNotificationApi {
  static final ClearNotificationApi _singleton =
      ClearNotificationApi._internal();
  ClearNotificationApi._internal();

  static ClearNotificationApi get instance => _singleton;

  Future<Map> clearNotification() async {
    try {
      Response response = await deleteHttp(EndPoints.clearNotification());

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
