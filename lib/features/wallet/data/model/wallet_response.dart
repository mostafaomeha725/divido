class WalletResponse {
  final bool success;
  final String message;
  final WalletData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  WalletResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory WalletResponse.fromJson(Map<String, dynamic> json) {
    return WalletResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? WalletData.fromJson(json['data'])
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

class WalletData {
  final double totalBalance;
  final double rewardsBalance;
  final Currency currency;
  final List<Transaction> recentTransactions;

  WalletData({
    required this.totalBalance,
    required this.rewardsBalance,
    required this.currency,
    required this.recentTransactions,
  });

  factory WalletData.fromJson(Map<String, dynamic> json) {
    return WalletData(
      totalBalance: (json['total_balance'] ?? 0).toDouble(),
      rewardsBalance: (json['rewards_balance'] ?? 0).toDouble(),
      currency: Currency.fromJson(json['currency'] ?? {}),
      recentTransactions:
          (json['recent_transactions'] as List<dynamic>?)
              ?.map((e) => Transaction.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_balance': totalBalance,
      'rewards_balance': rewardsBalance,
      'currency': currency.toJson(),
      'recent_transactions': recentTransactions
          .map((e) => e.toJson())
          .toList(),
    };
  }
}

class Currency {
  final String id;
  final String currencyCode;
  final String icon;

  Currency({
    required this.id,
    required this.currencyCode,
    required this.icon,
  });

  factory Currency.fromJson(Map<String, dynamic> json) {
    return Currency(
      id: json['id'] ?? '',
      currencyCode: json['currency_code'] ?? '',
      icon: json['icon'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'currency_code': currencyCode, 'icon': icon};
  }
}

class Transaction {
  final String id;
  final double amount;
  final String type;
  final String description;
  final String transactionDate;
  final String status;
  final String reference;

  Transaction({
    required this.id,
    required this.amount,
    required this.type,
    required this.description,
    required this.transactionDate,
    required this.status,
    required this.reference,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id']?.toString() ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      type: json['type'] ?? '',
      description: json['description'] ?? '',
      transactionDate: json['transaction_date'] ?? '',
      status: json['status'] ?? '',
      reference: json['reference'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'type': type,
      'description': description,
      'transaction_date': transactionDate,
      'status': status,
      'reference': reference,
    };
  }
}
