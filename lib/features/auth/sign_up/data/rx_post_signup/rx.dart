import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import '../model/sign_up_response_mode.dart';
import 'api.dart';

final class SignUpRx extends RxResponseInt<SignupResponseModel> {
  final api = SignUpApi.instance;
  ValueStream<SignupResponseModel> get signUpRxStream => dataFetcher.stream;

  SignUpRx({required super.empty, required super.dataFetcher});

  Future<bool> signUpRx({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      SignupResponseModel data = await api.signUpApi(
        name: name,
        email: email,
        password: password,
      );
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
