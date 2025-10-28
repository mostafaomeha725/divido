class TierResponse {
  final bool success;
  final String message;
  final TierData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  TierResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory TierResponse.fromJson(Map<String, dynamic> json) {
    return TierResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? TierData.fromJson(json['data'])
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

class TierData {
  final String id;
  final String title;
  final String icon;
  final int amountFrom;
  final int amountTo;
  final String assignedDate;
  final int value;

  TierData({
    required this.id,
    required this.title,
    required this.icon,
    required this.amountFrom,
    required this.amountTo,
    required this.assignedDate,
    required this.value,
  });

  factory TierData.fromJson(Map<String, dynamic> json) {
    return TierData(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      icon: json['icon'] ?? '',
      amountFrom: json['amount_from'] ?? 0,
      amountTo: json['amount_to'] ?? 0,
      assignedDate: json['assigned_date'] ?? '25/03/2025',
      value: json['value'] ?? 70,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'icon': icon,
      'amount_from': amountFrom,
      'amount_to': amountTo,
      'assigned_date': assignedDate,
      'value': value,
    };
  }
}
