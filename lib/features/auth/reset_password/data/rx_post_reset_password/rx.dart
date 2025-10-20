import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:door_manage_app/helpers/all_routes.dart';
import 'package:door_manage_app/helpers/navigation_service.dart';
import 'package:door_manage_app/networks/stream_cleaner.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import '../model/reset_password_response_model.dart';
import 'api.dart';

final class  ResetPasswordRx
    extends RxResponseInt<ResetPasswordResponseModel> {
  final api = ResetPasswordApi.instance;
  ValueStream<ResetPasswordResponseModel> get resetPasswordResponseRxStream =>
      dataFetcher.stream;

   ResetPasswordRx({required super.empty, required super.dataFetcher});

  Future<bool> resetPasswordRx({
    required String email,
    required String newPassword,
  }) async {
    try {
      ResetPasswordResponseModel data = await api.resetPasswordApi(
        email: email,
        newPassword: newPassword,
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
      } else if (error.response!.statusCode == 401) {
        totalDataClean();
        NavigationService.navigateToReplacement(Routes.signInScreen);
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
