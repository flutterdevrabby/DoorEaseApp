import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/signup_otp_verified_response_mode.dart';

final class SignUpOtpVerifiedApi {
  static final SignUpOtpVerifiedApi _singleton =
      SignUpOtpVerifiedApi._internal();
  SignUpOtpVerifiedApi._internal();
  static SignUpOtpVerifiedApi get instance => _singleton;

  Future<SignupOtpVerifiedResponseModel>  signUpOtpVerifiedApi({
    required String email,
    required String otp,
  }) async {
    try {
      Map data = {"email": email, "otp": otp};
      Response response = await postHttp(EndPoints.signUpOtpverify(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        SignupOtpVerifiedResponseModel data = SignupOtpVerifiedResponseModel.fromRawJson(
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
