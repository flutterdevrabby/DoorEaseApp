

import 'package:rxdart/rxdart.dart';

import '../../../../networks/rx_base.dart';
import '../../../home/model/measurement_response.dart';
import 'api.dart';

final class GetSubmittedMeasureRx extends RxResponseInt<MeasurementResponse> {
  final api = GetSubmittedMeasureApi.instance;

  GetSubmittedMeasureRx({required super.empty, required super.dataFetcher});

  ValueStream get getSubmittedMeasureStream => dataFetcher.stream;

  Future<bool> getSubmittedMeasure() async {
    try {
      MeasurementResponse data = await api.getSubmittedMeasure();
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
