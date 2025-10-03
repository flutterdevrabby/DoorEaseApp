

import 'package:rxdart/rxdart.dart';

import '../../../../networks/rx_base.dart';

import '../../model/settings_response.dart';
import 'api.dart';

final class GetSettingsRx extends RxResponseInt<SettingsResponse> {
  final api = GetSettingsApi.instance;

  GetSettingsRx({required super.empty, required super.dataFetcher});

  ValueStream get getSettingsStream => dataFetcher.stream;

  Future<bool> getSettings() async {
    try {
      SettingsResponse data = await api.getSettings();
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
    // throw error;
    return false;
  } */
}
