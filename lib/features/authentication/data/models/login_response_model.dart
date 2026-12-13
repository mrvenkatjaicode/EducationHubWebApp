// To parse this JSON data, do
//
//     final loginResponseModel = loginResponseModelFromJson(jsonString);

import 'dart:convert';

LoginResponseModel loginResponseModelFromJson(String str) =>
    LoginResponseModel.fromJson(json.decode(str));

String loginResponseModelToJson(LoginResponseModel data) =>
    json.encode(data.toJson());

class LoginResponseModel {
  final String accessToken;
  final String tokenType;
  final User user;
  final String accountType;
  final List<PlatformRole> platformRoles;
  final List<SchoolMembership> schoolMemberships;

  LoginResponseModel({
    required this.accessToken,
    required this.tokenType,
    required this.user,
    required this.accountType,
    required this.platformRoles,
    required this.schoolMemberships,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      LoginResponseModel(
        accessToken: json["access_token"],
        tokenType: json["token_type"],
        user: User.fromJson(json["user"]),
        accountType: json["account_type"],
        platformRoles: List<PlatformRole>.from(
          json["platform_roles"].map((x) => PlatformRole.fromJson(x)),
        ),
        schoolMemberships: List<SchoolMembership>.from(
          json["school_memberships"].map((x) => SchoolMembership.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "access_token": accessToken,
    "token_type": tokenType,
    "user": user.toJson(),
    "account_type": accountType,
    "platform_roles": List<dynamic>.from(platformRoles.map((x) => x.toJson())),
    "school_memberships": List<dynamic>.from(
      schoolMemberships.map((x) => x.toJson()),
    ),
  };
}

class PlatformRole {
  final int roleId;
  final String roleCode;
  final String roleName;

  PlatformRole({
    required this.roleId,
    required this.roleCode,
    required this.roleName,
  });

  factory PlatformRole.fromJson(Map<String, dynamic> json) => PlatformRole(
    roleId: json["role_id"],
    roleCode: json["role_code"],
    roleName: json["role_name"],
  );

  Map<String, dynamic> toJson() => {
    "role_id": roleId,
    "role_code": roleCode,
    "role_name": roleName,
  };
}

class SchoolMembership {
  final int membershipId;
  final int schoolId;
  final String schoolName;
  final String schoolCode;
  final int roleId;
  final String roleCode;
  final String roleName;
  final String status;

  SchoolMembership({
    required this.membershipId,
    required this.schoolId,
    required this.schoolName,
    required this.schoolCode,
    required this.roleId,
    required this.roleCode,
    required this.roleName,
    required this.status,
  });

  factory SchoolMembership.fromJson(Map<String, dynamic> json) =>
      SchoolMembership(
        membershipId: json["membership_id"],
        schoolId: json["school_id"],
        schoolName: json["school_name"],
        schoolCode: json["school_code"],
        roleId: json["role_id"],
        roleCode: json["role_code"],
        roleName: json["role_name"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
    "membership_id": membershipId,
    "school_id": schoolId,
    "school_name": schoolName,
    "school_code": schoolCode,
    "role_id": roleId,
    "role_code": roleCode,
    "role_name": roleName,
    "status": status,
  };
}

class User {
  final int id;
  final String fullName;
  final String phone;
  final String email;
  final String preferredLanguage;

  User({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.email,
    required this.preferredLanguage,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    fullName: json["full_name"],
    phone: json["phone"],
    email: json["email"],
    preferredLanguage: json["preferred_language"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "full_name": fullName,
    "phone": phone,
    "email": email,
    "preferred_language": preferredLanguage,
  };
}
