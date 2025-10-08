class ResetPasswordResponse {
  final bool success;
  final String message;
  final ResetPasswordData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  ResetPasswordResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory ResetPasswordResponse.fromJson(Map<String, dynamic> json) {
    return ResetPasswordResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? ResetPasswordData.fromJson(json['data'])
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

class ResetPasswordData {
  final bool passwordChanged;

  ResetPasswordData({required this.passwordChanged});

  factory ResetPasswordData.fromJson(Map<String, dynamic> json) {
    return ResetPasswordData(
      passwordChanged: json['password_changed'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {'password_changed': passwordChanged};
  }
}
