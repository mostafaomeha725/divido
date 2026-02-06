class ReferralStatsResponse {
  final bool success;
  final String message;
  final ReferralStatsData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  ReferralStatsResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory ReferralStatsResponse.fromJson(Map<String, dynamic> json) {
    return ReferralStatsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? ReferralStatsData.fromJson(json['data'])
          : null,
      errors: json['errors'] ?? {},
      meta: json['meta'] ?? {},
    );
  }
}

class ReferralStatsData {
  final String referralCode;
  final String referralLink;
  final int friendsJoined;
  final int friendsInvested;
  final ReferralProgram program;
  final ReferralStatsSummary stats;
  final List<Map<String, dynamic>> referrals;

  ReferralStatsData({
    required this.referralCode,
    required this.referralLink,
    required this.friendsJoined,
    required this.friendsInvested,
    required this.program,
    required this.stats,
    required this.referrals,
  });

  factory ReferralStatsData.fromJson(Map<String, dynamic> json) {
    return ReferralStatsData(
      referralCode: json['referral_code'] ?? '',
      referralLink: json['referral_link'] ?? '',
      friendsJoined: json['friends_joined'] ?? 0,
      friendsInvested: json['friends_invested'] ?? 0,
      program: ReferralProgram.fromJson(
        json['program'] ?? <String, dynamic>{},
      ),
      stats: ReferralStatsSummary.fromJson(
        json['stats'] ?? <String, dynamic>{},
      ),
      referrals: (json['referrals'] as List<dynamic>?)
              ?.map((e) => Map<String, dynamic>.from(e))
              .toList() ??
          [],
    );
  }
}

class ReferralProgram {
  final String currency;
  final int bonusAmount;
  final int investmentThreshold;
  final String bonusAvailableAfter;
  final List<ReferralStep> steps;
  final String? note;

  ReferralProgram({
    required this.currency,
    required this.bonusAmount,
    required this.investmentThreshold,
    required this.bonusAvailableAfter,
    required this.steps,
    this.note,
  });

  factory ReferralProgram.fromJson(Map<String, dynamic> json) {
    return ReferralProgram(
      currency: json['currency'] ?? '',
      bonusAmount: json['bonus_amount'] ?? 0,
      investmentThreshold: json['investment_threshold'] ?? 0,
      bonusAvailableAfter: json['bonus_available_after'] ?? '',
      steps: (json['steps'] as List<dynamic>?)
              ?.map((e) => ReferralStep.fromJson(Map<String, dynamic>.from(e)))
              .toList() ??
          [],
      note: json['note'],
    );
  }
}

class ReferralStep {
  final String title;
  final String description;

  ReferralStep({
    required this.title,
    required this.description,
  });

  factory ReferralStep.fromJson(Map<String, dynamic> json) {
    return ReferralStep(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
    );
  }
}

class ReferralStatsSummary {
  final int totalReferrals;
  final int successfulReferrals;
  final int pendingReferrals;
  final int failedReferrals;
  final num totalBonusEarned;

  ReferralStatsSummary({
    required this.totalReferrals,
    required this.successfulReferrals,
    required this.pendingReferrals,
    required this.failedReferrals,
    required this.totalBonusEarned,
  });

  factory ReferralStatsSummary.fromJson(Map<String, dynamic> json) {
    return ReferralStatsSummary(
      totalReferrals: json['total_referrals'] ?? 0,
      successfulReferrals: json['successful_referrals'] ?? 0,
      pendingReferrals: json['pending_referrals'] ?? 0,
      failedReferrals: json['failed_referrals'] ?? 0,
      totalBonusEarned: json['total_bonus_earned'] ?? 0,
    );
  }
}
