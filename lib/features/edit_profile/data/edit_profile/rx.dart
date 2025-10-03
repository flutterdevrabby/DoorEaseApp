import 'dart:developer';
import 'dart:io';


import 'package:door_manage_app/features/edit_profile/data/edit_profile/api.dart';

import 'package:rxdart/rxdart.dart';

import '../../../../networks/rx_base.dart';

final class UpdateProfileRx extends RxResponseInt {
  final api = UpdateProfileAPi.instance;
  ValueStream get getProfile => dataFetcher.stream;

  UpdateProfileRx({required super.empty, required super.dataFetcher});

  Future<bool> updateProfile({
    required String name,
    required String email,
    File? avatar,
    String? password,
    String? confirmPass,
    String? address,
  }) async {
    try {
      var data =
          await api.updateProfile(name: name, avtar: avatar, address: address);
      // handleSuccessWithReturn(data);
      log("Data ====> $data");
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
/* 
  @override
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
