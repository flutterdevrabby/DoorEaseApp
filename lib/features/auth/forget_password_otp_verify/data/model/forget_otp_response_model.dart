import 'dart:convert';

class ForgetOtpResponseModel {
    bool? success;
    String? message;
    int? code;

    ForgetOtpResponseModel({
        this.success,
        this.message,
        this.code,
    });

    ForgetOtpResponseModel copyWith({
        bool? success,
        String? message,
        int? code,
    }) => 
        ForgetOtpResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            code: code ?? this.code,
        );

    factory ForgetOtpResponseModel.fromRawJson(String str) => ForgetOtpResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ForgetOtpResponseModel.fromJson(Map<String, dynamic> json) => ForgetOtpResponseModel(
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
