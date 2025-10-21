import 'dart:convert';

class ForgetResendOtpResponseModel {
    bool? success;
    String? message;
    int? code;

    ForgetResendOtpResponseModel({
        this.success,
        this.message,
        this.code,
    });

    ForgetResendOtpResponseModel copyWith({
        bool? success,
        String? message,
        int? code,
    }) => 
        ForgetResendOtpResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            code: code ?? this.code,
        );

    factory ForgetResendOtpResponseModel.fromRawJson(String str) => ForgetResendOtpResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ForgetResendOtpResponseModel.fromJson(Map<String, dynamic> json) => ForgetResendOtpResponseModel(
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
