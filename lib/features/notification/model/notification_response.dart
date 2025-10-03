import 'dart:convert';

class NotificationResponse {
  bool? success;
  String? message;
  Data? data;
  int? code;

  NotificationResponse({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  NotificationResponse copyWith({
    bool? success,
    String? message,
    Data? data,
    int? code,
  }) =>
      NotificationResponse(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
        code: code ?? this.code,
      );

  factory NotificationResponse.fromRawJson(String str) =>
      NotificationResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotificationResponse.fromJson(Map<String, dynamic> json) =>
      NotificationResponse(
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
  List<Notification>? notifications;
  int? unreadNotification;

  Data({
    this.notifications,
    this.unreadNotification,
  });

  Data copyWith({
    List<Notification>? notifications,
    int? unreadNotification,
  }) =>
      Data(
        notifications: notifications ?? this.notifications,
        unreadNotification: unreadNotification ?? this.unreadNotification,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        notifications: json["notifications"] == null
            ? []
            : List<Notification>.from(
                json["notifications"]!.map((x) => Notification.fromJson(x))),
        unreadNotification: json["unread_notification"],
      );

  Map<String, dynamic> toJson() => {
        "notifications": notifications == null
            ? []
            : List<dynamic>.from(notifications!.map((x) => x.toJson())),
        "unread_notification": unreadNotification,
      };
}

class Notification {
  String? id;
  String? title;
  String? message;
  DateTime? readAt;
  String? createdAt;

  Notification({
    this.id,
    this.title,
    this.message,
    this.readAt,
    this.createdAt,
  });

  Notification copyWith({
    String? id,
    String? title,
    String? message,
    DateTime? readAt,
    String? createdAt,
  }) =>
      Notification(
        id: id ?? this.id,
        title: title ?? this.title,
        message: message ?? this.message,
        readAt: readAt ?? this.readAt,
        createdAt: createdAt ?? this.createdAt,
      );

  factory Notification.fromRawJson(String str) =>
      Notification.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Notification.fromJson(Map<String, dynamic> json) => Notification(
        id: json["id"],
        title: json["title"],
        message: json["message"],
        readAt:
            json["read_at"] == null ? null : DateTime.parse(json["read_at"]),
        createdAt: json["created_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "message": message,
        "read_at": readAt?.toIso8601String(),
        "created_at": createdAt,
      };
}
