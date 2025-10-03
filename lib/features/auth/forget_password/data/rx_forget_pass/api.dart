import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';


final class ForgetPassApi {
  static final ForgetPassApi _singleton = ForgetPassApi._internal();
  ForgetPassApi._internal();
  static ForgetPassApi get instance => _singleton;

  Future<Map> forgetPass({required String email}) async {
    try {
      Map data = {
        'email': email,
      };
      Response response = await postHttp(EndPoints.forgetPass(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (e) {
      rethrow;
    }
  }
}

// import 'dart:convert';

// import 'package:dio/dio.dart';
// import 'package:nitrothecat_app/networks/dio/dio.dart';
// import 'package:nitrothecat_app/networks/endpoints.dart';
// import 'package:nitrothecat_app/networks/exception_handler/data_source.dart';

// final class LoginApi {
//   static final LoginApi _singleton = LoginApi._internal();
//   LoginApi._internal();
//   static LoginApi get instance => _singleton;

//   Future<Map> login({
//     required String email,
//     required String password,
//   }) async {
//     try {
//       Map data = {
//         'email': email,
//         'password': password,
//       };
//       Response response = await postHttp(EndPoints.login(), data);
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         Map data = json.decode(json.encode(response.data));
//         return data;
//       } else {
//         // Handle non-200 status code errors
//         throw DataSource.DEFAULT.getFailure();
//       }
//     } catch (error) {
//       // Handle generic errors
//       rethrow;
//     }
//   }
// }
