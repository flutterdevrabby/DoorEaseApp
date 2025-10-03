import 'dart:developer';

import 'package:dio/dio.dart';

import 'package:rxdart/rxdart.dart';

import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import '../../../terms_and_service/model/term_response.dart';
import 'api.dart';

final class GetPolicyRx extends RxResponseInt<TermResponse> {
  final api = GetPolicyApi.instance;

  GetPolicyRx({required super.empty, required super.dataFetcher});

  ValueStream get getPolicyStream => dataFetcher.stream;

  Future<bool> getPolicy() async {
    try {
      TermResponse data = await api.getPolicy();
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      ToastUtil.showShortToast(error.response!.data["message"]);
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return false;
  }
}
