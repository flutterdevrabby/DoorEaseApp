import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/reset_password_response_model.dart';

final class ResetPasswordApi {
  static final ResetPasswordApi _singleton = ResetPasswordApi._internal();
  ResetPasswordApi._internal();
  static ResetPasswordApi get instance => _singleton;

  Future<ResetPasswordResponseModel> resetPasswordApi({
    required String email,
    required String newPassword,
  }) async {
    try {
      Map data = {"email": email, "new_password": newPassword};
      Response response = await postHttp(EndPoints.resetPassword(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        ResetPasswordResponseModel data =
            ResetPasswordResponseModel.fromRawJson(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (e) {
      rethrow;
    }
  }
}
