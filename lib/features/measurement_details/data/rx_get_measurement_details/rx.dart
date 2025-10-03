

import 'package:rxdart/rxdart.dart';

import '../../../../networks/rx_base.dart';
import '../../model/measurement_details_response.dart';
import 'api.dart';

final class GetMeasurementDetailsRx
    extends RxResponseInt<MeasurementDetailsResponse> {
  final api = GetMeasurementDetailsApi.instance;

  GetMeasurementDetailsRx({required super.empty, required super.dataFetcher});

  ValueStream get getMeasurementDetailsStream => dataFetcher.stream;

  Future<bool> getMeasurementDetails({required int id}) async {
    try {
      MeasurementDetailsResponse data = await api.getMeasurementDetails(id: id);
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
