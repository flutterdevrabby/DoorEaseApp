

import 'package:rxdart/rxdart.dart';

import '../../../../../networks/rx_base.dart';
import 'api.dart';

final class ClearNotificationRx extends RxResponseInt<Map> {
  final api = ClearNotificationApi.instance;

  ClearNotificationRx({required super.empty, required super.dataFetcher});

  ValueStream get getNotificationStream => dataFetcher.stream;

  Future<bool> clearNotification() async {
    try {
      final data = await api.clearNotification();
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

/*   @override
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
    // throw error;
    return false;
  } */
}
