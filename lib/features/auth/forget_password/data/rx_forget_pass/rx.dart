import 'dart:developer';

import 'package:dio/dio.dart';

import 'package:rxdart/rxdart.dart';

import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import '../model/forget_password_response_model.dart';
import 'api.dart';

final class ForgetPasswordRx extends RxResponseInt<ForgetPasswordResponseModel> {
  final api = ForgetPasswordApi.instance;
  ValueStream<ForgetPasswordResponseModel>  get getFileData => dataFetcher.stream;

  ForgetPasswordRx({required super.empty, required super.dataFetcher});

  Future<bool> forgetPasswordRx({required String email}) async {
    try {
      ForgetPasswordResponseModel data = await api.forgetPasswordApi(email: email);
      handleSuccessWithReturn(data);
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
