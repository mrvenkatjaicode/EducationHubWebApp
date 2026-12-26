// To parse this JSON data, do
//
//     final saveSchoolResponseModel = saveSchoolResponseModelFromJson(jsonString);

import 'dart:convert';

SaveSchoolResponseModel saveSchoolResponseModelFromJson(String str) =>
    SaveSchoolResponseModel.fromJson(json.decode(str));

String saveSchoolResponseModelToJson(SaveSchoolResponseModel data) =>
    json.encode(data.toJson());

class SaveSchoolResponseModel {
  final int id;
  final String name;
  final String schoolCode;
  final String email;
  final String phone;
  final String address;
  final String schoolType;
  final bool isActive;

  SaveSchoolResponseModel({
    required this.id,
    required this.name,
    required this.schoolCode,
    required this.email,
    required this.phone,
    required this.address,
    required this.schoolType,
    required this.isActive,
  });

  factory SaveSchoolResponseModel.fromJson(Map<String, dynamic> json) =>
      SaveSchoolResponseModel(
        id: json["id"],
        name: json["name"],
        schoolCode: json["school_code"],
        email: json["email"],
        phone: json["phone"],
        address: json["address"],
        schoolType: json["school_type"],
        isActive: json["is_active"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "school_code": schoolCode,
    "email": email,
    "phone": phone,
    "address": address,
    "school_type": schoolType,
    "is_active": isActive,
  };
}
