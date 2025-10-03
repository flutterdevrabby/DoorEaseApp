import 'dart:convert';

import 'package:dio/dio.dart';


import '../../../terms_and_service/model/term_response.dart';
import '/networks/endpoints.dart';
import '../../../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

class GetPolicyApi {
  static final GetPolicyApi _singleton = GetPolicyApi._internal();
  GetPolicyApi._internal();

  static GetPolicyApi get instance => _singleton;

  Future<TermResponse> getPolicy() async {
    try {
      Response response = await getHttp(EndPoints.getPolicy());

      if (response.statusCode == 200) {
        final data = TermResponse.fromRawJson(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
