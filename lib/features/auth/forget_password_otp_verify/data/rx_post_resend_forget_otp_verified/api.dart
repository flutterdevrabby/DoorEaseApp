// import 'dart:convert';
// import 'package:dio/dio.dart';
// import '../../../../../networks/dio/dio.dart';
// import '../../../../../networks/endpoints.dart';
// import '../../../../../networks/exception_handler/data_source.dart';
// import '../model/forget_otp_response_model.dart';

// final class SignUpResendOtpVerifiedApi {
//   static final SignUpResendOtpVerifiedApi _singleton =
//       SignUpResendOtpVerifiedApi._internal();
//   SignUpResendOtpVerifiedApi._internal();
//   static SignUpResendOtpVerifiedApi get instance => _singleton;

//   Future<SignupOtpVerifiedResponseModel> signUpOtpVerifiedApi({
//     required String email,
//     required String otp,
//   }) async {
//     try {
//       Map data = {"email": email, "otp": otp};
//       Response response = await postHttp(EndPoints.signUpResendOtpverify(), data);
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         SignupOtpVerifiedResponseModel data =
//             SignupOtpVerifiedResponseModel.fromRawJson(
//               json.encode(response.data),
//             );
//         return data;
//       } else {
//         throw DataSource.DEFAULT.getFailure();
//       }
//     } catch (e) {
//       rethrow;
//     }
//   }
// }
