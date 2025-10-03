import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';


import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../../../../networks/endpoints.dart';

final class UpdateProfileAPi {
  static final UpdateProfileAPi _singleton = UpdateProfileAPi._internal();
  UpdateProfileAPi._internal();

  static UpdateProfileAPi get instance => _singleton;

  Future<Map> updateProfile({
    required String name,
    required File? avtar,
    required String? address,
  }) async {
    try {
      Map<String, dynamic> mapData = ({
        "name": name,
        "avatar": avtar,
        'address': address,
      });
      FormData data = FormData.fromMap(mapData);

      if (avtar != null && await File(avtar.path).exists()) {
        data.files.add(MapEntry(
          'avatar',
          await MultipartFile.fromFile(avtar.path),
        ));
      }

      // Send the request
      Response response = await postHttp(EndPoints.updateProfile(), data);

      // Check the response status
      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      throw ErrorHandler.handle(error).failure.responseMessage;
    }
  }
}
