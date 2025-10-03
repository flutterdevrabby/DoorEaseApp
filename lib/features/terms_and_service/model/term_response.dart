import 'dart:convert';

class TermResponse {
  bool? success;
  String? message;
  Data? data;
  int? code;

  TermResponse({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  TermResponse copyWith({
    bool? success,
    String? message,
    Data? data,
    int? code,
  }) =>
      TermResponse(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
        code: code ?? this.code,
      );

  factory TermResponse.fromRawJson(String str) =>
      TermResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TermResponse.fromJson(Map<String, dynamic> json) => TermResponse(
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
  String? pageTitle;
  String? pageSlug;
  String? pageContent;

  Data({
    this.id,
    this.pageTitle,
    this.pageSlug,
    this.pageContent,
  });

  Data copyWith({
    int? id,
    String? pageTitle,
    String? pageSlug,
    String? pageContent,
  }) =>
      Data(
        id: id ?? this.id,
        pageTitle: pageTitle ?? this.pageTitle,
        pageSlug: pageSlug ?? this.pageSlug,
        pageContent: pageContent ?? this.pageContent,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        pageTitle: json["page_title"],
        pageSlug: json["page_slug"],
        pageContent: json["page_content"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "page_title": pageTitle,
        "page_slug": pageSlug,
        "page_content": pageContent,
      };
}
