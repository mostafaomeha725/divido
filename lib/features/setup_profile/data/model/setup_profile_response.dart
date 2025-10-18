class SetupProfileResponse {
  final bool success;
  final String message;
  final SetupProfileData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  SetupProfileResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory SetupProfileResponse.fromJson(Map<String, dynamic> json) {
    return SetupProfileResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? SetupProfileData.fromJson(json['data'])
          : null,
      errors: json['errors'] ?? {},
      meta: json['meta'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data?.toJson(),
      'errors': errors,
      'meta': meta,
    };
  }
}

class SetupProfileData {
  final ProfileUser user;

  SetupProfileData({required this.user});

  factory SetupProfileData.fromJson(Map<String, dynamic> json) {
    return SetupProfileData(user: ProfileUser.fromJson(json['user']));
  }

  Map<String, dynamic> toJson() {
    return {'user': user.toJson()};
  }
}

class ProfileUser {
  final int id;
  final String fullName;
  final String email;
  final String countryCode;
  final String phoneNumber;
  final String status;

  ProfileUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.countryCode,
    required this.phoneNumber,
    required this.status,
  });

  factory ProfileUser.fromJson(Map<String, dynamic> json) {
    return ProfileUser(
      id: json['id'] ?? 0,
      fullName: json['full_name'] ?? '',
      email: json['email'] ?? '',
      countryCode: json['country_code'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      status: json['status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'email': email,
      'country_code': countryCode,
      'phone_number': phoneNumber,
      'status': status,
    };
  }
}
