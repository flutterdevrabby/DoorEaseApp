import 'dart:convert';

class SignupResponseModel {
    bool? success;
    String? message;
    int? code;

    SignupResponseModel({
        this.success,
        this.message,
        this.code,
    });

    SignupResponseModel copyWith({
        bool? success,
        String? message,
        int? code,
    }) => 
        SignupResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            code: code ?? this.code,
        );

    factory SignupResponseModel.fromRawJson(String str) => SignupResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory SignupResponseModel.fromJson(Map<String, dynamic> json) => SignupResponseModel(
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
