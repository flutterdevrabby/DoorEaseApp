import 'dart:convert';

class ResetPasswordResponseModel {
    bool? success;
    String? message;
    int? code;

    ResetPasswordResponseModel({
        this.success,
        this.message,
        this.code,
    });

    ResetPasswordResponseModel copyWith({
        bool? success,
        String? message,
        int? code,
    }) => 
        ResetPasswordResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            code: code ?? this.code,
        );

    factory ResetPasswordResponseModel.fromRawJson(String str) => ResetPasswordResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ResetPasswordResponseModel.fromJson(Map<String, dynamic> json) => ResetPasswordResponseModel(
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
