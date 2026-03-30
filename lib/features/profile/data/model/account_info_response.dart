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

class SetupSteps {
  final bool register;
  final bool completeData;
  final bool verification;
  final bool termsAndConditions;

  const SetupSteps({
    this.register = false,
    this.completeData = false,
    this.verification = false,
    this.termsAndConditions = false,
  });

  factory SetupSteps.fromJson(Map<String, dynamic> json) {
    return SetupSteps(
      register: json['register'] ?? false,
      completeData: json['complete_data'] ?? false,
      verification: json['verification'] ?? false,
      termsAndConditions: json['terms_and_conditions'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'register': register,
      'complete_data': completeData,
      'verification': verification,
      'terms_and_conditions': termsAndConditions,
    };
  }
}

class AccountLessons {
  final int completed;
  final int total;

  const AccountLessons({this.completed = 0, this.total = 0});

  factory AccountLessons.fromJson(Map<String, dynamic> json) {
    return AccountLessons(
      completed: (json['completed'] as num?)?.toInt() ?? 0,
      total: (json['total'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'completed': completed, 'total': total};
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
  final SetupSteps setupSteps;
  final AccountLessons lessons;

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
    this.setupSteps = const SetupSteps(),
    this.lessons = const AccountLessons(),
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
      setupSteps: json['setup_steps'] != null
          ? SetupSteps.fromJson(
              Map<String, dynamic>.from(json['setup_steps'] as Map),
            )
          : const SetupSteps(),
      lessons: json['lessons'] != null
          ? AccountLessons.fromJson(
              Map<String, dynamic>.from(json['lessons'] as Map),
            )
          : const AccountLessons(),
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
      'setup_steps': setupSteps.toJson(),
      'lessons': lessons.toJson(),
    };
  }
}
