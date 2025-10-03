
import 'package:door_manage_app/features/measurement_details/data/rx_submit_measurement/api.dart';

import 'package:rxdart/rxdart.dart';

import '../../../../networks/rx_base.dart';

final class SubmitMeasurementRx extends RxResponseInt {
  final api = SubmitMeasurementApi.instance;
  ValueStream get getProfile => dataFetcher.stream;

  SubmitMeasurementRx({required super.empty, required super.dataFetcher});

  Future<bool> submitMeasurement({
    required String doorName,
    required String floorNumber,
    required String buildingName,
    required String buildingLocation,
    required String notes,
    String? imageUrl,
    String? file,
    required String? swingA,
    required String? widthB,
    required String? heightC,
    required String? hingeD,
    required String? firstHingeE,
    required String? secondHingeF,
    required String? thirdHingeG,
    required String? fourthHingeH,
    required String? strikeI,
    required String? topStrikeJ,
    required String? strikeHoleK,
    required String? thresholdL,
    required String? frameM,
    required String? thicknessO,
    required String? hardwareRabbetP,
    required String? stopHeightQ,
    required String? hingeBacksetR,
    required String? jambDepthT,
    required String? jambThicknessU,
  }) async {
    try {
      var data = await api.submitMeasurement(
        doorName: doorName,
        floorNumber: floorNumber,
        buildingName: buildingName,
        buildingLocation: buildingLocation,
        notes: notes,
        swingA: swingA,
        widthB: widthB,
        heightC: heightC,
        hingeD: hingeD,
        firstHingeE: firstHingeE,
        secondHingeF: secondHingeF,
        thirdHingeG: thirdHingeG,
        fourthHingeH: fourthHingeH,
        strikeI: strikeI,
        topStrikeJ: topStrikeJ,
        strikeHoleK: strikeHoleK,
        thresholdL: thresholdL,
        frameM: frameM,
        thicknessO: thicknessO,
        hardwareRabbetP: hardwareRabbetP,
        stopHeightQ: stopHeightQ,
        hingeBacksetR: hingeBacksetR,
        jambDepthT: jambDepthT,
        jambThicknessU: jambThicknessU,
        imageUrl: imageUrl,
        file: file,
      );
      handleSuccessWithReturn(data);
      // log("Data ====> $data");
      return true;
    } catch (e) {
      return handleErrorWithReturn(e);
    }
  }

  @override
  handleSuccessWithReturn(dynamic data) {
    dataFetcher.sink.add(data);
    return data;
  }

/*   @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 401) {
        totalDataClean();
        appData.write(kKeyIsLoggedIn, false);
        NavigationService.navigateToReplacementUntil(Routes.loginScreen);
        ToastUtil.showShortToast("Unauthorized");
      } else {
        ToastUtil.showShortToast("Unknown error occured");
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  } */
}
