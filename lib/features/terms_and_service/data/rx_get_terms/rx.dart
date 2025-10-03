import 'dart:developer';

import 'package:dio/dio.dart';

import 'package:rxdart/rxdart.dart';

import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import '../../model/term_response.dart';
import 'api.dart';

final class GetTermRx extends RxResponseInt<TermResponse> {
  final api = GetTermApi.instance;

  GetTermRx({required super.empty, required super.dataFetcher});

  ValueStream get getTermStream => dataFetcher.stream;

  Future<bool> getTerm() async {
    try {
      TermResponse data = await api.getTerm();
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
