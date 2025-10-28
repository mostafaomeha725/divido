class RewardsResponse {
  final bool success;
  final String message;
  final RewardsData? data;
  final Map<String, dynamic> errors;
  final RewardsMeta? meta;

  RewardsResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    this.meta,
  });

  factory RewardsResponse.fromJson(Map<String, dynamic> json) {
    return RewardsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? RewardsData.fromJson(json['data'])
          : null,
      errors: json['errors'] ?? {},
      meta: json['meta'] != null
          ? RewardsMeta.fromJson(json['meta'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data?.toJson(),
      'errors': errors,
      'meta': meta?.toJson(),
    };
  }
}

class RewardsData {
  final double totalEarned;
  final RewardsBreakdown breakdown;
  final List<RewardItem> items;

  RewardsData({
    required this.totalEarned,
    required this.breakdown,
    required this.items,
  });

  factory RewardsData.fromJson(Map<String, dynamic> json) {
    return RewardsData(
      totalEarned: (json['total_earned'] ?? 0).toDouble(),
      breakdown: RewardsBreakdown.fromJson(json['breakdown']),
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => RewardItem.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_earned': totalEarned,
      'breakdown': breakdown.toJson(),
      'items': items.map((e) => e.toJson()).toList(),
    };
  }
}

class RewardsBreakdown {
  final double portfolioAppreciation;
  final double rewardsTransactions;

  RewardsBreakdown({
    required this.portfolioAppreciation,
    required this.rewardsTransactions,
  });

  factory RewardsBreakdown.fromJson(Map<String, dynamic> json) {
    return RewardsBreakdown(
      portfolioAppreciation: (json['portfolio_appreciation'] ?? 0)
          .toDouble(),
      rewardsTransactions: (json['rewards_transactions'] ?? 0)
          .toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'portfolio_appreciation': portfolioAppreciation,
      'rewards_transactions': rewardsTransactions,
    };
  }
}

class RewardItem {
  final String id;
  final String type;
  final double amount;
  final String status;
  final String rewardDate;
  final String description;
  final String reference;

  RewardItem({
    required this.id,
    required this.type,
    required this.amount,
    required this.status,
    required this.rewardDate,
    required this.description,
    required this.reference,
  });

  factory RewardItem.fromJson(Map<String, dynamic> json) {
    return RewardItem(
      id: json['id']?.toString() ?? '',
      type: json['type'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      status: json['status'] ?? '',
      rewardDate: json['reward_date'] ?? '',
      description: json['description'] ?? '',
      reference: json['reference'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'amount': amount,
      'status': status,
      'reward_date': rewardDate,
      'description': description,
      'reference': reference,
    };
  }
}

class RewardsMeta {
  final int total;
  final int perPage;
  final int currentPage;
  final int lastPage;

  RewardsMeta({
    required this.total,
    required this.perPage,
    required this.currentPage,
    required this.lastPage,
  });

  factory RewardsMeta.fromJson(Map<String, dynamic> json) {
    return RewardsMeta(
      total: json['total'] ?? 0,
      perPage: json['per_page'] ?? 0,
      currentPage: json['current_page'] ?? 0,
      lastPage: json['last_page'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total': total,
      'per_page': perPage,
      'current_page': currentPage,
      'last_page': lastPage,
    };
  }
}
