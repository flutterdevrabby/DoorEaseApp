import 'dart:convert';

class SaveMeasurementResponse {
  bool? success;
  String? message;
  Data? data;
  int? code;

  SaveMeasurementResponse({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  SaveMeasurementResponse copyWith({
    bool? success,
    String? message,
    Data? data,
    int? code,
  }) =>
      SaveMeasurementResponse(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
        code: code ?? this.code,
      );

  factory SaveMeasurementResponse.fromRawJson(String str) =>
      SaveMeasurementResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SaveMeasurementResponse.fromJson(Map<String, dynamic> json) =>
      SaveMeasurementResponse(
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
  String? doorName;
  String? floorNumber;
  String? buildingName;
  String? buildingLocation;
  String? notes;
  String? imageUrl;
  String? file;
  String? swingA;
  String? widthB;
  String? heightC;
  String? hingeD;
  String? firstHingeE;
  String? secondHingeF;
  String? thirdHingeG;
  String? fourthHingeH;
  String? strikeI;
  String? topStrikeJ;
  String? strikeHoleK;
  String? thresholdL;
  String? frameM;
  String? thicknessO;
  String? hardwareRabbetP;
  String? stopHeightQ;
  String? hingeBacksetR;
  String? jambDepthT;
  String? jambThicknessU;
  int? userId;
  String? status;
  String? originalFileName;
  int? id;

  Data({
    this.doorName,
    this.floorNumber,
    this.buildingName,
    this.buildingLocation,
    this.notes,
    this.imageUrl,
    this.file,
    this.swingA,
    this.widthB,
    this.heightC,
    this.hingeD,
    this.firstHingeE,
    this.secondHingeF,
    this.thirdHingeG,
    this.fourthHingeH,
    this.strikeI,
    this.topStrikeJ,
    this.strikeHoleK,
    this.thresholdL,
    this.frameM,
    this.thicknessO,
    this.hardwareRabbetP,
    this.stopHeightQ,
    this.hingeBacksetR,
    this.jambDepthT,
    this.jambThicknessU,
    this.userId,
    this.status,
    this.originalFileName,
    this.id,
  });

  Data copyWith({
    String? doorName,
    String? floorNumber,
    String? buildingName,
    String? buildingLocation,
    String? notes,
    String? imageUrl,
    String? file,
    String? swingA,
    String? widthB,
    String? heightC,
    String? hingeD,
    String? firstHingeE,
    String? secondHingeF,
    String? thirdHingeG,
    String? fourthHingeH,
    String? strikeI,
    String? topStrikeJ,
    String? strikeHoleK,
    String? thresholdL,
    String? frameM,
    String? thicknessO,
    String? hardwareRabbetP,
    String? stopHeightQ,
    String? hingeBacksetR,
    String? jambDepthT,
    String? jambThicknessU,
    int? userId,
    String? status,
    String? originalFileName,
    int? id,
  }) =>
      Data(
        doorName: doorName ?? this.doorName,
        floorNumber: floorNumber ?? this.floorNumber,
        buildingName: buildingName ?? this.buildingName,
        buildingLocation: buildingLocation ?? this.buildingLocation,
        notes: notes ?? this.notes,
        imageUrl: imageUrl ?? this.imageUrl,
        file: file ?? this.file,
        swingA: swingA ?? this.swingA,
        widthB: widthB ?? this.widthB,
        heightC: heightC ?? this.heightC,
        hingeD: hingeD ?? this.hingeD,
        firstHingeE: firstHingeE ?? this.firstHingeE,
        secondHingeF: secondHingeF ?? this.secondHingeF,
        thirdHingeG: thirdHingeG ?? this.thirdHingeG,
        fourthHingeH: fourthHingeH ?? this.fourthHingeH,
        strikeI: strikeI ?? this.strikeI,
        topStrikeJ: topStrikeJ ?? this.topStrikeJ,
        strikeHoleK: strikeHoleK ?? this.strikeHoleK,
        thresholdL: thresholdL ?? this.thresholdL,
        frameM: frameM ?? this.frameM,
        thicknessO: thicknessO ?? this.thicknessO,
        hardwareRabbetP: hardwareRabbetP ?? this.hardwareRabbetP,
        stopHeightQ: stopHeightQ ?? this.stopHeightQ,
        hingeBacksetR: hingeBacksetR ?? this.hingeBacksetR,
        jambDepthT: jambDepthT ?? this.jambDepthT,
        jambThicknessU: jambThicknessU ?? this.jambThicknessU,
        userId: userId ?? this.userId,
        status: status ?? this.status,
        originalFileName: originalFileName ?? this.originalFileName,
        id: id ?? this.id,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        doorName: json["door_name"],
        floorNumber: json["floor_number"],
        buildingName: json["building_name"],
        buildingLocation: json["building_location"],
        notes: json["notes"],
        imageUrl: json["image_url"],
        file: json["file"],
        swingA: json["swing_a"],
        widthB: json["width_b"],
        heightC: json["height_c"],
        hingeD: json["hinge_d"],
        firstHingeE: json["first_hinge_e"],
        secondHingeF: json["second_hinge_f"],
        thirdHingeG: json["third_hinge_g"],
        fourthHingeH: json["fourth_hinge_h"],
        strikeI: json["strike_i"],
        topStrikeJ: json["top_strike_j"],
        strikeHoleK: json["strike_hole_k"],
        thresholdL: json["threshold_l"],
        frameM: json["frame_m"],
        thicknessO: json["thickness_o"],
        hardwareRabbetP: json["hardware_rabbet_p"],
        stopHeightQ: json["stop_height_q"],
        hingeBacksetR: json["hinge_backset_r"],
        jambDepthT: json["jamb_depth_t"],
        jambThicknessU: json["jamb_thickness_u"],
        userId: json["user_id"],
        status: json["status"],
        originalFileName: json["original_file_name"],
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "door_name": doorName,
        "floor_number": floorNumber,
        "building_name": buildingName,
        "building_location": buildingLocation,
        "notes": notes,
        "image_url": imageUrl,
        "file": file,
        "swing_a": swingA,
        "width_b": widthB,
        "height_c": heightC,
        "hinge_d": hingeD,
        "first_hinge_e": firstHingeE,
        "second_hinge_f": secondHingeF,
        "third_hinge_g": thirdHingeG,
        "fourth_hinge_h": fourthHingeH,
        "strike_i": strikeI,
        "top_strike_j": topStrikeJ,
        "strike_hole_k": strikeHoleK,
        "threshold_l": thresholdL,
        "frame_m": frameM,
        "thickness_o": thicknessO,
        "hardware_rabbet_p": hardwareRabbetP,
        "stop_height_q": stopHeightQ,
        "hinge_backset_r": hingeBacksetR,
        "jamb_depth_t": jambDepthT,
        "jamb_thickness_u": jambThicknessU,
        "user_id": userId,
        "status": status,
        "original_file_name": originalFileName,
        "id": id,
      };
}
