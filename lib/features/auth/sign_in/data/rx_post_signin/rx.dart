import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:door_manage_app/networks/stream_cleaner.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import '../model/sign_in_response_mode.dart';
import 'api.dart';

final class SignInRx extends RxResponseInt<SignInResponseModel> {
  final api = SignInApi.instance;
  ValueStream<SignInResponseModel> get signInRxStream => dataFetcher.stream;

  SignInRx({required super.empty, required super.dataFetcher});

  Future<bool> signInRx({
    required String email,
    required String password,
  }) async {
    try {
      final data = await api.signInApi(email: email, password: password);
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
      } else if (error.response!.statusCode == 401) {
        totalDataClean();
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
