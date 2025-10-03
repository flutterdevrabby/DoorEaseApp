import 'dart:convert';

class UpdateResponseModel {
    bool? success;
    String? message;
    Data? data;
    int? code;

    UpdateResponseModel({
        this.success,
        this.message,
        this.data,
        this.code,
    });

    UpdateResponseModel copyWith({
        bool? success,
        String? message,
        Data? data,
        int? code,
    }) => 
        UpdateResponseModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
            code: code ?? this.code,
        );

    factory UpdateResponseModel.fromRawJson(String str) => UpdateResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory UpdateResponseModel.fromJson(Map<String, dynamic> json) => UpdateResponseModel(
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
    String? address;

    Data({
        this.id,
        this.name,
        this.address,
    });

    Data copyWith({
        int? id,
        String? name,
        String? address,
    }) => 
        Data(
            id: id ?? this.id,
            name: name ?? this.name,
            address: address ?? this.address,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        name: json["name"],
        address: json["address"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "address": address,
    };
}
