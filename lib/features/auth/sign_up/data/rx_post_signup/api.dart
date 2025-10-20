import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/sign_up_response_mode.dart';

final class SignUpApi {
  static final SignUpApi _singleton = SignUpApi._internal();
  SignUpApi._internal();
  static SignUpApi get instance => _singleton;

  Future<SignupResponseModel> signUpApi({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      Map data = {"name": name, "email": email, "password": password};
      Response response = await postHttp(EndPoints.signUp(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        SignupResponseModel data = SignupResponseModel.fromRawJson(
          json.encode(response.data),
        );
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (e) {
      rethrow;
    }
  }
}
