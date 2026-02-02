class SetCurrencyResponse {
  final bool success;
  final String message;
  final WalletCurrencyData data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  SetCurrencyResponse({
    required this.success,
    required this.message,
    required this.data,
    required this.errors,
    required this.meta,
  });

  factory SetCurrencyResponse.fromJson(Map<String, dynamic> json) {
    return SetCurrencyResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: WalletCurrencyData.fromJson(
        json['data'] as Map<String, dynamic>? ?? {},
      ),
      errors: json['errors'] as Map<String, dynamic>? ?? {},
      meta: json['meta'] as Map<String, dynamic>? ?? {},
    );
  }
}

class WalletCurrencyData {
  final String id;
  final String currencyCode;

  WalletCurrencyData({required this.id, required this.currencyCode});

  factory WalletCurrencyData.fromJson(Map<String, dynamic> json) {
    return WalletCurrencyData(
      id: json['id']?.toString() ?? '',
      currencyCode: json['currency_code'] ?? '',
    );
  }
}
