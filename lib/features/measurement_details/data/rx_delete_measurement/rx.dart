

import 'package:rxdart/rxdart.dart';

import '../../../../networks/rx_base.dart';
import 'api.dart';

final class DeleteMeasurementRx extends RxResponseInt<Map> {
  final api = DeleteMeasurementApi.instance;

  DeleteMeasurementRx({required super.empty, required super.dataFetcher});

  ValueStream get deleteMeasurementStream => dataFetcher.stream;

  Future<bool> deleteMeasurement({required int id}) async {
    try {
      final data = await api.deleteMeasurement(id: id);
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
    return false;
  } */
}
