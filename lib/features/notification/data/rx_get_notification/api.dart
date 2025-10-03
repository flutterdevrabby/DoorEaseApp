import 'dart:convert';

import 'package:dio/dio.dart';


import '../../model/notification_response.dart';
import '/networks/endpoints.dart';
import '../../../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/exception_handler/data_source.dart';

class GetNotificationApi {
  static final GetNotificationApi _singleton = GetNotificationApi._internal();
  GetNotificationApi._internal();

  static GetNotificationApi get instance => _singleton;

  Future<NotificationResponse> getNotification() async {
    try {
      Response response = await getHttp(EndPoints.getNotification());

      if (response.statusCode == 200) {
        final data =
            NotificationResponse.fromRawJson(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
