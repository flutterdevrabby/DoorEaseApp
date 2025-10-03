import 'dart:convert';

import 'package:dio/dio.dart';


import '../../model/profile_respose.dart';
import '/networks/endpoints.dart';
import '../../../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

class UserProfileApi {
  static final UserProfileApi _singleton = UserProfileApi._internal();
  UserProfileApi._internal();

  static UserProfileApi get instance => _singleton;

  Future<ProfileResponse> getProfile() async {
    try {


      Response response = await getHttp(EndPoints.viewProfile());

      if (response.statusCode == 200) {
        final data = ProfileResponse.fromRawJson(json.encode(response.data));

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
