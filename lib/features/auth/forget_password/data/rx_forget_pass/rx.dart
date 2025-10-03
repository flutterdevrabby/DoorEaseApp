import 'dart:developer';

import 'package:dio/dio.dart';

import 'package:rxdart/rxdart.dart';

import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import 'api.dart';

final class ForgetPassRx extends RxResponseInt<Map> {
  final api = ForgetPassApi.instance;
  ValueStream get getFileData => dataFetcher.stream;

  ForgetPassRx({required super.empty, required super.dataFetcher});

  Future<bool> forgetPass({required String email}) async {
    try {
      final data = await api.forgetPass(
        email: email,
      );
      handleSuccessWithReturn(data);
      log("Data ====> $data");
      return true;
    } catch (e) {
      return handleErrorWithReturn(e);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(error.response!.data["message"]);
      } else {
        ToastUtil.showShortToast(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
// import 'package:dio/dio.dart';
// import 'package:get/get.dart';
// import 'package:nitrothecat_app/features/auth/login/data/rx_login/api.dart';
// import 'package:nitrothecat_app/networks/rx_base.dart';
// import 'package:rxdart/rxdart.dart';

// final class LoginRx extends RxResponseInt<Map> {
//   final api = LoginApi.instance;

//   LoginRx({required super.empty, required super.dataFetcher});

//   ValueStream<Map> get postLoginRxStream => dataFetcher.stream;

//   Future<bool> login({
//     required String email,
//     required String password,
//   }) async {
//     try {
//       Map resdata = await api.login(email: email, password: password);
//       return await handleSuccessWithReturn(resdata);
//     } catch (error) {
//       return await handleErrorWithReturn(error);
//     }
//   }

//   @override
//   handleSuccessWithReturn(data) async {
//     // Token Save data to Storage
//     // await appData.write(kKeyToken, accesstoken);
//     // await appData.write(kKeyIsLoggedIn, true);

//     // DioSingleton.instance.update(accesstoken!);
//     dataFetcher.sink.add(data);
//     return true;
//   }

//   @override
//   handleErrorWithReturn(error) {
//     String message = 'Something went wrong';
//     if (error is DioException) {
//       message = error.response?.data["message"] ?? "Something went wrong";
//       if (error.type == DioExceptionType.connectionError) {
//         message = "Check Your Network Connection";
//       }
//     }
//     // customsSnakBar(title: 'Error', message: message);

//     Get.snackbar('Error', message);

//     return false;
//   }
// }
