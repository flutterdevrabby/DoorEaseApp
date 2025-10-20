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