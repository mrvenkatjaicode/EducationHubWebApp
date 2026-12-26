import 'dart:convert';

SaveSchoolRequestModel saveSchoolRequestModelFromJson(String str) =>
    SaveSchoolRequestModel.fromJson(json.decode(str));

String saveSchoolRequestModelToJson(SaveSchoolRequestModel data) =>
    json.encode(data.toJson());

class SaveSchoolRequestModel {
  final String name;
  final String schoolCode;
  final String email;
  final String phone;
  final String address;
  final String schoolType;

  SaveSchoolRequestModel({
    required this.name,
    required this.schoolCode,
    required this.email,
    required this.phone,
    required this.address,
    required this.schoolType,
  });

  factory SaveSchoolRequestModel.fromJson(Map<String, dynamic> json) =>
      SaveSchoolRequestModel(
        name: json["name"],
        schoolCode: json["school_code"],
        email: json["email"],
        phone: json["phone"],
        address: json["address"],
        schoolType: json["school_type"],
      );

  Map<String, dynamic> toJson() => {
    "name": name,
    "school_code": schoolCode,
    "email": email,
    "phone": phone,
    "address": address,
    "school_type": schoolType,
  };
}
