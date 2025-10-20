import 'dart:convert';

class SignupOtpVerifiedResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    SignupOtpVerifiedResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    SignupOtpVerifiedResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        SignupOtpVerifiedResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory SignupOtpVerifiedResponseModel.fromRawJson(String str) => SignupOtpVerifiedResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory SignupOtpVerifiedResponseModel.fromJson(Map<String, dynamic> json) => SignupOtpVerifiedResponseModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        code: json["code"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
        "code": code,
    };
}

class Data {
    int? id;
    String? name;
    String? email;
    String? token;

    Data({
        this.id,
        this.name,
        this.email,
        this.token,
    });

    Data copyWith({
        int? id,
        String? name,
        String? email,
        String? token,
    }) => 
        Data(
            id: id ?? this.id,
            name: name ?? this.name,
            email: email ?? this.email,
            token: token ?? this.token,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        token: json["token"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "token": token,
    };
}
