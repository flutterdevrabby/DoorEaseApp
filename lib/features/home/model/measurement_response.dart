import 'dart:convert';

class MeasurementResponse {
  bool? success;
  String? message;
  List<Datum>? data;
  int? code;

  MeasurementResponse({
    this.success,
    this.message,
    this.data,
    this.code,
  });

  MeasurementResponse copyWith({
    bool? success,
    String? message,
    List<Datum>? data,
    int? code,
  }) =>
      MeasurementResponse(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
        code: code ?? this.code,
      );

  factory MeasurementResponse.fromRawJson(String str) =>
      MeasurementResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MeasurementResponse.fromJson(Map<String, dynamic> json) =>
      MeasurementResponse(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        code: json["code"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "code": code,
      };
}

class Datum {
  int? id;
  String? status;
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

  Datum({
    this.id,
    this.status,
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
  });

  Datum copyWith({
    int? id,
    String? status,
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
  }) =>
      Datum(
        id: id ?? this.id,
        status: status ?? this.status,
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
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        status: json["status"],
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
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "status": status,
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
      };
}
