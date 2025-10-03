

import 'package:rxdart/rxdart.dart';

import '../../../../../../../networks/rx_base.dart';

import 'api.dart';

final class ChangePasswordRx extends RxResponseInt<Map> {
  final api = ChangePasswordApi.instance;

  ChangePasswordRx({required super.empty, required super.dataFetcher});

  ValueStream get changePasswordStream => dataFetcher.stream;

  Future<bool> changePassword({
    required String currentPassword,
    required String password,
    required String confPass,
  }) async {
    try {
      final data = await api.changePassword(
        currentPassword: currentPassword,
        password: password,
        confPass: confPass,
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

 /*  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 401) {
        totalDataClean();
        appData.write(kKeyIsLoggedIn, false);
        NavigationService.navigateToReplacementUntil(Routes.loginScreen);
      } else {
        ToastUtil.showShortToast(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  } */
}
