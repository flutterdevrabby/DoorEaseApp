

import 'package:rxdart/rxdart.dart';

import '../../../../../networks/rx_base.dart';
import '../../model/notification_response.dart';
import 'api.dart';

final class GetNotificationRx extends RxResponseInt<NotificationResponse> {
  final api = GetNotificationApi.instance;

  GetNotificationRx({required super.empty, required super.dataFetcher});

  ValueStream get getNotificationStream => dataFetcher.stream;

  Future<bool> getNotification() async {
    try {
      NotificationResponse data = await api.getNotification();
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
