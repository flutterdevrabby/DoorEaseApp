
import 'package:rxdart/rxdart.dart';

import '../../../../networks/rx_base.dart';
import '../../model/measurement_response.dart';
import 'api.dart';

final class GetRecentMeasureRx extends RxResponseInt<MeasurementResponse> {
  final api = GetRecentMeasureApi.instance;

  GetRecentMeasureRx({required super.empty, required super.dataFetcher});

  ValueStream get getRecentStreamStream => dataFetcher.stream;

  Future<bool> getRecentMeasure() async {
    try {
      MeasurementResponse data = await api.getRecentMeasure();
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
