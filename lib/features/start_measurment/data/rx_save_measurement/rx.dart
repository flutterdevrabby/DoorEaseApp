import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';

import 'package:rxdart/rxdart.dart';

import '../../../../constants/app_constants.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import '../../../../networks/stream_cleaner.dart';
import '../../model/save_measurement_response.dart';
import 'api.dart';

final class SaveMeasurementRx extends RxResponseInt<SaveMeasurementResponse> {
  int? id;
  final api = SaveMeasurementApi.instance;
  ValueStream get getProfile => dataFetcher.stream;

  SaveMeasurementRx({required super.empty, required super.dataFetcher});

  Future<bool> saveMeasurement({
    required String doorName,
    required String floorNumber,
    required String buildingName,
    required String buildingLocation,
    required String notes,
    File? imageUrl,
    File? file,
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
      SaveMeasurementResponse data = await api.saveMeasurement(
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
      id = data.data!.id;
      log("Data ====> $data");
      return true;
    } catch (e) {
      return handleErrorWithReturn(e);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 401) {
        totalDataClean();
        appData.write(kKeyIsLoggedIn, false);
       // NavigationService.navigateToReplacementUntil(Routes.loginScreen);
        ToastUtil.showShortToast("Unauthorized");
      } else {
        ToastUtil.showShortToast("Unknown error occured");
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
