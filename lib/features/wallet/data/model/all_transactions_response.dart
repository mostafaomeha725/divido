class AllTransactionsResponse {
  final bool success;
  final String message;
  final AllTransactionsData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  AllTransactionsResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory AllTransactionsResponse.fromJson(Map<String, dynamic> json) {
    return AllTransactionsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? AllTransactionsData.fromJson(json['data'])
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

class AllTransactionsData {
  final List<Transaction> transactions;
  final Pagination pagination;
  final TransactionSummary summary;

  AllTransactionsData({
    required this.transactions,
    required this.pagination,
    required this.summary,
  });

  factory AllTransactionsData.fromJson(Map<String, dynamic> json) {
    return AllTransactionsData(
      transactions:
          (json['transactions'] as List<dynamic>?)
              ?.map((e) => Transaction.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      pagination: Pagination.fromJson(json['pagination'] ?? {}),
      summary: TransactionSummary.fromJson(json['summary'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'transactions': transactions.map((e) => e.toJson()).toList(),
      'pagination': pagination.toJson(),
      'summary': summary.toJson(),
    };
  }
}

class Transaction {
  final int id;
  final String type;
  final double amount;
  final double balanceBefore;
  final double balanceAfter;
  final String description;
  final String reference;
  final String status;
  final String transactionDate;
  final dynamic property;

  Transaction({
    required this.id,
    required this.type,
    required this.amount,
    required this.balanceBefore,
    required this.balanceAfter,
    required this.description,
    required this.reference,
    required this.status,
    required this.transactionDate,
    this.property,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] ?? 0,
      type: json['type'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      balanceBefore: (json['balance_before'] ?? 0).toDouble(),
      balanceAfter: (json['balance_after'] ?? 0).toDouble(),
      description: json['description'] ?? '',
      reference: json['reference'] ?? '',
      status: json['status'] ?? '',
      transactionDate: json['transaction_date'] ?? '',
      property: json['property'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'amount': amount,
      'balance_before': balanceBefore,
      'balance_after': balanceAfter,
      'description': description,
      'reference': reference,
      'status': status,
      'transaction_date': transactionDate,
      'property': property,
    };
  }
}

class Pagination {
  final int currentPage;
  final int perPage;
  final int total;
  final int lastPage;

  Pagination({
    required this.currentPage,
    required this.perPage,
    required this.total,
    required this.lastPage,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      currentPage: json['current_page'] ?? 1,
      perPage: json['per_page'] ?? 20,
      total: json['total'] ?? 0,
      lastPage: json['last_page'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'per_page': perPage,
      'total': total,
      'last_page': lastPage,
    };
  }
}

class TransactionSummary {
  final int totalTransactions;
  final double totalAmount;
  final double totalDeposits;
  final double totalWithdrawals;
  final double totalInvestments;
  final double totalReturns;
  final double totalRewards;
  final double totalReferralBonuses;
  final String latestTransaction;

  TransactionSummary({
    required this.totalTransactions,
    required this.totalAmount,
    required this.totalDeposits,
    required this.totalWithdrawals,
    required this.totalInvestments,
    required this.totalReturns,
    required this.totalRewards,
    required this.totalReferralBonuses,
    required this.latestTransaction,
  });

  factory TransactionSummary.fromJson(Map<String, dynamic> json) {
    return TransactionSummary(
      totalTransactions: json['total_transactions'] ?? 0,
      totalAmount: (json['total_amount'] ?? 0).toDouble(),
      totalDeposits: (json['total_deposits'] ?? 0).toDouble(),
      totalWithdrawals: (json['total_withdrawals'] ?? 0).toDouble(),
      totalInvestments: (json['total_investments'] ?? 0).toDouble(),
      totalReturns: (json['total_returns'] ?? 0).toDouble(),
      totalRewards: (json['total_rewards'] ?? 0).toDouble(),
      totalReferralBonuses: (json['total_referral_bonuses'] ?? 0).toDouble(),
      latestTransaction: json['latest_transaction'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_transactions': totalTransactions,
      'total_amount': totalAmount,
      'total_deposits': totalDeposits,
      'total_withdrawals': totalWithdrawals,
      'total_investments': totalInvestments,
      'total_returns': totalReturns,
      'total_rewards': totalRewards,
      'total_referral_bonuses': totalReferralBonuses,
      'latest_transaction': latestTransaction,
    };
  }
}
