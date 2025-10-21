import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/forget_resend_otp_response_model.dart';

final class ForgetResendOtpApi {
  static final ForgetResendOtpApi _singleton = ForgetResendOtpApi._internal();
  ForgetResendOtpApi._internal();
  static ForgetResendOtpApi get instance => _singleton;

  Future<ForgetResendOtpResponseModel> forgetResendOtpApi({
    required String email,
  }) async {
    try {
      Map data = {"email": email};
      Response response = await postHttp(EndPoints.forgetResendOtp(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        ForgetResendOtpResponseModel data =
            ForgetResendOtpResponseModel.fromRawJson(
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
