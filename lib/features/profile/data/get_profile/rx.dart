

import 'package:rxdart/rxdart.dart';

import '../../../../networks/rx_base.dart';
import '../../model/profile_respose.dart';
import 'api.dart';

final class UserProfileRx extends RxResponseInt<ProfileResponse> {
  final api = UserProfileApi.instance;
  UserProfileRx({required super.empty, required super.dataFetcher});
  ValueStream<ProfileResponse> get getProfileStream => dataFetcher.stream;

  Future<ProfileResponse> getProfile() async {
    try {
      ProfileResponse data = await api.getProfile();
      handleSuccessWithReturn(data);
      return data;
      // handleSuccessWithReturn(allRecords);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }
/* 
  @override
  ProfileResponse handleErrorWithReturn(dynamic error) {
    // Handle different error types accordingly
    if (error is DioException) {
      if (error.response!.statusCode == 401) {
        totalDataClean();
        appData.write(kKeyIsLoggedIn, false);
        NavigationService.navigateToReplacementUntil(Routes.loginScreen);
        ToastUtil.showShortToast("Unauthorized");
      } else {
        ToastUtil.showShortToast("Unknown error occurred");
      }
    }
    // Return a default value (empty or null) to maintain consistency with the expected return type
    return ProfileResponse(); // Or return a default value or handle null case based on your logic
  } */
}
