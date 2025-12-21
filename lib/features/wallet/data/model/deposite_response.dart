class DepositResponse {
  final bool success;
  final String message;
  final DepositData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  DepositResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory DepositResponse.fromJson(Map<String, dynamic> json) {
    return DepositResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? DepositData.fromJson(json['data'])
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

class DepositData {
  final int paymentId;
  final String reference;
  final int amount;
  final PaymentCurrency currency;
  final String status;
  final String provider;
  final String paymentToken;
  final String redirectUrl;

  DepositData({
    required this.paymentId,
    required this.reference,
    required this.amount,
    required this.currency,
    required this.status,
    required this.provider,
    required this.paymentToken,
    required this.redirectUrl,
  });

  factory DepositData.fromJson(Map<String, dynamic> json) {
    return DepositData(
      paymentId: json['payment_id'] ?? 0,
      reference: json['reference'] ?? '',
      amount: json['amount'] ?? 0,
      currency: PaymentCurrency.fromJson(json['currency']),
      status: json['status'] ?? '',
      provider: json['provider'] ?? '',
      paymentToken: json['payment_token'] ?? '',
      redirectUrl: json['redirect_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'payment_id': paymentId,
      'reference': reference,
      'amount': amount,
      'currency': currency.toJson(),
      'status': status,
      'provider': provider,
      'payment_token': paymentToken,
      'redirect_url': redirectUrl,
    };
  }
}

class PaymentCurrency {
  final String id;
  final String code;

  PaymentCurrency({
    required this.id,
    required this.code,
  });

  factory PaymentCurrency.fromJson(Map<String, dynamic> json) {
    return PaymentCurrency(
      id: json['id'] ?? '',
      code: json['code'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
    };
  }
}
