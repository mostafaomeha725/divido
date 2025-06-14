class UpdateAppModel {
  final String message;
  final UpdateAppModelData data;
  final List<dynamic> pagination;
  final List<dynamic> errors;
  final dynamic errorCode;

  UpdateAppModel({
    required this.message,
    required this.data,
    required this.pagination,
    required this.errors,
    this.errorCode,
  });

  factory UpdateAppModel.fromJson(Map<String, dynamic> json) {
    return UpdateAppModel(
      message: json['message'] ?? '',
      data: UpdateAppModelData.fromJson(json['data'] ?? {}),
      pagination: json['pagination'] ?? [],
      errors: json['errors'] ?? [],
      errorCode: json['error_code'],
    );
  }
}

class UpdateAppModelData {
  final int androidNumericCode;
  final String androidStrCode;
  final int androidMinimumVersion;
  final int iosNumericCode;
  final String iosStrCode;
  final int iosMinimumVersion;
  final String message;
  final bool isForcedAndroid;
  final bool isForcedIos;

  UpdateAppModelData({
    required this.androidNumericCode,
    required this.androidStrCode,
    required this.androidMinimumVersion,
    required this.iosNumericCode,
    required this.iosStrCode,
    required this.iosMinimumVersion,
    required this.message,
    required this.isForcedAndroid,
    required this.isForcedIos,
  });

  factory UpdateAppModelData.fromJson(Map<String, dynamic> json) {
    return UpdateAppModelData(
      androidNumericCode: json['android_numeric_code'] ?? 0,
      androidStrCode: json['android_str_code'] ?? '',
      androidMinimumVersion: json['android_minimum_version'] ?? 0,
      iosNumericCode: json['ios_numeric_code'] ?? 0,
      iosStrCode: json['ios_str_code'] ?? '',
      iosMinimumVersion: json['ios_minimum_version'] ?? 0,
      message: json['message'] ?? '',
      isForcedAndroid: json['is_forced_android'] ?? false,
      isForcedIos: json['is_forced_ios'] ?? false,
    );
  }
}
