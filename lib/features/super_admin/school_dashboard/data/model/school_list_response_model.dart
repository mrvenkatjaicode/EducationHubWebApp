List<SchoolListResponse> schoolListResponseFromJson(dynamic jsonData) {
  return List<SchoolListResponse>.from(
    jsonData.map((x) => SchoolListResponse.fromJson(x)),
  );
}

class SchoolListResponse {
  final int id;
  final String name;
  final String schoolCode;
  final String email;
  final String phone;
  final String address;
  final String schoolType;
  final bool isActive;

  SchoolListResponse({
    required this.id,
    required this.name,
    required this.schoolCode,
    required this.email,
    required this.phone,
    required this.address,
    required this.schoolType,
    required this.isActive,
  });

  factory SchoolListResponse.fromJson(Map<String, dynamic> json) {
    return SchoolListResponse(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      schoolCode: json['school_code'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      address: json['address'] ?? '',
      schoolType: json['school_type'] ?? '',
      isActive: json['is_active'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'school_code': schoolCode,
    'email': email,
    'phone': phone,
    'address': address,
    'school_type': schoolType,
    'is_active': isActive,
  };
}
