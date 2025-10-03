import 'dart:convert';

class SettingsResponse {
  bool? success;
  String? message;
  Data? data;
  int? code;

  SettingsResponse({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  SettingsResponse copyWith({
    bool? success,
    String? message,
    Data? data,
    int? code,
  }) =>
      SettingsResponse(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
        code: code ?? this.code,
      );

  factory SettingsResponse.fromRawJson(String str) =>
      SettingsResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SettingsResponse.fromJson(Map<String, dynamic> json) =>
      SettingsResponse(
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
  int? userId;
  String? measurementUnit;
  String? doorType;
  int? notification;
  int? email;

  Data({
    this.id,
    this.userId,
    this.measurementUnit,
    this.doorType,
    this.notification,
    this.email,
  });

  Data copyWith({
    int? id,
    int? userId,
    String? measurementUnit,
    String? doorType,
    int? notification,
    int? email,
  }) =>
      Data(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        measurementUnit: measurementUnit ?? this.measurementUnit,
        doorType: doorType ?? this.doorType,
        notification: notification ?? this.notification,
        email: email ?? this.email,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        userId: json["user_id"],
        measurementUnit: json["measurement_unit"],
        doorType: json["door_type"],
        notification: json["notification"],
        email: json["email"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "measurement_unit": measurementUnit,
        "door_type": doorType,
        "notification": notification,
        "email": email,
      };
}
