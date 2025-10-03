import 'dart:convert';

import 'package:dio/dio.dart';


import '../../model/term_response.dart';
import '/networks/endpoints.dart';
import '../../../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

class GetTermApi {
  static final GetTermApi _singleton = GetTermApi._internal();
  GetTermApi._internal();

  static GetTermApi get instance => _singleton;

  Future<TermResponse> getTerm() async {
    try {
      Response response = await getHttp(EndPoints.getTerm());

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
