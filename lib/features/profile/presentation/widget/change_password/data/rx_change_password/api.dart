import 'dart:convert';

import 'package:dio/dio.dart';


import '../../../../../../../networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';
import '../../../../../../../networks/dio/dio.dart';

class ChangePasswordApi {
  static final ChangePasswordApi _singleton = ChangePasswordApi._internal();
  ChangePasswordApi._internal();

  static ChangePasswordApi get instance => _singleton;

  Future<Map> changePassword({
    required String currentPassword,
    required String password,
    required String confPass,
  }) async {
    try {
      Map data = {
        "current_password": currentPassword,
        "password": password,
        "password_confirmation": confPass,
      };
      Response response = await postHttp(EndPoints.changePassword(), data);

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
