class AccountInfoResponse {
  final bool success;
  final String message;
  final AccountInfoData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  AccountInfoResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory AccountInfoResponse.fromJson(Map<String, dynamic> json) {
    return AccountInfoResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? AccountInfoData.fromJson(json['data'])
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

class AccountInfoData {
  final int id;
  final String fullName;
  final String email;
  final String countryCode;
  final String phoneNumber;
  final String dateOfBirth;
  final String jobStatus;
  final String status;
  final String? idFront;
  final String? idBack;
  final String? passport;

  AccountInfoData({
    required this.id,
    required this.fullName,
    required this.email,
    required this.countryCode,
    required this.phoneNumber,
    required this.dateOfBirth,
    required this.jobStatus,
    required this.status,
    this.idFront,
    this.idBack,
    this.passport,
  });

  factory AccountInfoData.fromJson(Map<String, dynamic> json) {
    return AccountInfoData(
      id: json['id'] ?? 0,
      fullName: json['full_name'] ?? '',
      email: json['email'] ?? '',
      countryCode: json['country_code'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      dateOfBirth: json['date_of_birth'] ?? '',
      jobStatus: json['job_status'] ?? '',
      status: json['status'] ?? '',
      idFront: json['id_front'],
      idBack: json['id_back'],
      passport: json['passport'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'email': email,
      'country_code': countryCode,
      'phone_number': phoneNumber,
      'date_of_birth': dateOfBirth,
      'job_status': jobStatus,
      'status': status,
      'id_front': idFront,
      'id_back': idBack,
      'passport': passport,
    };
  }
}
