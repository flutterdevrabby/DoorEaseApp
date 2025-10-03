import 'dart:convert';

class ProfileResponse {
    bool? success;
    String? message;
    Data? data;
    int? code;

    ProfileResponse({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    ProfileResponse copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        ProfileResponse(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory ProfileResponse.fromRawJson(String str) => ProfileResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ProfileResponse.fromJson(Map<String, dynamic> json) => ProfileResponse(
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
    dynamic address;
    dynamic avatar;

    Data({
        this.id,
        this.name,
        this.email,
        this.address,
        this.avatar,
    });

    Data copyWith({
        int? id,
        String? name,
        String? email,
        dynamic address,
        dynamic avatar,
    }) => 
        Data(
            id: id ?? this.id,
            name: name ?? this.name,
            email: email ?? this.email,
            address: address ?? this.address,
            avatar: avatar ?? this.avatar,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        address: json["address"],
        avatar: json["avatar"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "address": address,
        "avatar": avatar,
    };
}
