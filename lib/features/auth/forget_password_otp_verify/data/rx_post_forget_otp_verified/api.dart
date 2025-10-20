import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/forget_otp_response_model.dart';

final class ForgetOtpApi {
  static final ForgetOtpApi _singleton = ForgetOtpApi._internal();
  ForgetOtpApi._internal();
  static ForgetOtpApi get instance => _singleton;

  Future<ForgetOtpResponseModel> forgetOtpApi({
    required String email,
    required String otp,
  }) async {
    try {
      Map data = {"email": email, "otp": otp};
      Response response = await postHttp(EndPoints.forgetOtpVerify(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        ForgetOtpResponseModel data = ForgetOtpResponseModel.fromRawJson(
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
