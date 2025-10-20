import 'dart:convert';

class ForgetPasswordResponseModel {
    bool? success;
    String? message;
    int? code;

    ForgetPasswordResponseModel({
        this.success,
        this.message,
        this.code,
    });

    ForgetPasswordResponseModel copyWith({
        bool? success,
        String? message,
        int? code,
    }) => 
        ForgetPasswordResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            code: code ?? this.code,
        );

    factory ForgetPasswordResponseModel.fromRawJson(String str) => ForgetPasswordResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ForgetPasswordResponseModel.fromJson(Map<String, dynamic> json) => ForgetPasswordResponseModel(
        success: json["success"],
        message: json["message"],
        code: json["code"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "code": code,
    };
}
