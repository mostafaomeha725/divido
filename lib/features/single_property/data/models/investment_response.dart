class CalculateReturnsResponse {
  final bool success;
  final String message;
  final CalculateReturnsData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  CalculateReturnsResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory CalculateReturnsResponse.fromJson(Map<String, dynamic> json) {
    return CalculateReturnsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? CalculateReturnsData.fromJson(json['data'])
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

class CalculateReturnsData {
  final int propertyId;
  final double inputAmount;
  final double acceptedAmount;
  final double sharePrice;
  final int units;
  final int durationMonths;
  final double roiPercentAnnual;
  final double projectedEarnings;
  final double projectedTotalValue;

  CalculateReturnsData({
    required this.propertyId,
    required this.inputAmount,
    required this.acceptedAmount,
    required this.sharePrice,
    required this.units,
    required this.durationMonths,
    required this.roiPercentAnnual,
    required this.projectedEarnings,
    required this.projectedTotalValue,
  });

  factory CalculateReturnsData.fromJson(Map<String, dynamic> json) {
    return CalculateReturnsData(
      propertyId: json['property_id'] ?? 0,
      inputAmount: (json['input_amount'] ?? 0).toDouble(),
      acceptedAmount: (json['accepted_amount'] ?? 0).toDouble(),
      sharePrice: (json['share_price'] ?? 0).toDouble(),
      units: json['units'] ?? 0,
      durationMonths: json['duration_months'] ?? 0,
      roiPercentAnnual: (json['roi_percent_annual'] ?? 0).toDouble(),
      projectedEarnings: (json['projected_earnings'] ?? 0).toDouble(),
      projectedTotalValue: (json['projected_total_value'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'property_id': propertyId,
      'input_amount': inputAmount,
      'accepted_amount': acceptedAmount,
      'share_price': sharePrice,
      'units': units,
      'duration_months': durationMonths,
      'roi_percent_annual': roiPercentAnnual,
      'projected_earnings': projectedEarnings,
      'projected_total_value': projectedTotalValue,
    };
  }
}

class InvestmentWalletResponse {
  final bool success;
  final String message;
  final InvestmentWalletData? data;
  final Map<String, dynamic> errors;
  final InvestmentMeta? meta;

  InvestmentWalletResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    this.meta,
  });

  factory InvestmentWalletResponse.fromJson(Map<String, dynamic> json) {
    return InvestmentWalletResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? InvestmentWalletData.fromJson(json['data'])
          : null,
      errors: json['errors'] ?? {},
      meta: json['meta'] != null ? InvestmentMeta.fromJson(json['meta']) : null,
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

class InvestmentWalletData {
  final int propertyId;
  final int units;
  final double amount;
  final String paymentMethod;
  final String status;

  InvestmentWalletData({
    required this.propertyId,
    required this.units,
    required this.amount,
    required this.paymentMethod,
    required this.status,
  });

  factory InvestmentWalletData.fromJson(Map<String, dynamic> json) {
    return InvestmentWalletData(
      propertyId: json['property_id'] ?? 0,
      units: json['units'] ?? 0,
      amount: (json['amount'] ?? 0).toDouble(),
      paymentMethod: json['payment_method'] ?? '',
      status: json['status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'property_id': propertyId,
      'units': units,
      'amount': amount,
      'payment_method': paymentMethod,
      'status': status,
    };
  }
}

class InvestmentCardResponse {
  final bool success;
  final String message;
  final InvestmentCardData? data;
  final Map<String, dynamic> errors;
  final InvestmentMeta? meta;

  InvestmentCardResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    this.meta,
  });

  factory InvestmentCardResponse.fromJson(Map<String, dynamic> json) {
    return InvestmentCardResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? InvestmentCardData.fromJson(json['data'])
          : null,
      errors: json['errors'] ?? {},
      meta: json['meta'] != null ? InvestmentMeta.fromJson(json['meta']) : null,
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

class InvestmentCardData {
  final int? paymentId;
  final String status;
  final String? redirectUrl;
  final int propertyId;
  final double amount;
  final int units;

  InvestmentCardData({
    this.paymentId,
    required this.status,
    this.redirectUrl,
    required this.propertyId,
    required this.amount,
    required this.units,
  });

  factory InvestmentCardData.fromJson(Map<String, dynamic> json) {
    return InvestmentCardData(
      paymentId: json['payment_id'],
      status: json['status'] ?? '',
      redirectUrl: json['redirect_url'],
      propertyId: json['property_id'] ?? 0,
      amount: (json['amount'] ?? 0).toDouble(),
      units: json['units'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'payment_id': paymentId,
      'status': status,
      'redirect_url': redirectUrl,
      'property_id': propertyId,
      'amount': amount,
      'units': units,
    };
  }
}

class InvestmentMeta {
  final int? status;

  InvestmentMeta({this.status});

  factory InvestmentMeta.fromJson(Map<String, dynamic> json) {
    return InvestmentMeta(
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
    };
  }
}

class InvestmentCalculatorResponse {
  final bool success;
  final String message;
  final InvestmentCalculatorData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  InvestmentCalculatorResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory InvestmentCalculatorResponse.fromJson(Map<String, dynamic> json) {
    return InvestmentCalculatorResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? InvestmentCalculatorData.fromJson(json['data'])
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

class InvestmentCalculatorData {
  final int propertyId;
  final int years;
  final double inputAmount;
  final double acceptedAmount;
  final double sharePrice;
  final int units;
  final double netYieldPercentAnnual;
  final double annualCapitalGrowthPercent;
  final double annualIncome;
  final double totalIncome;
  final double capitalAppreciation;
  final double projectedValue;
  final double roiPercent;

  InvestmentCalculatorData({
    required this.propertyId,
    required this.years,
    required this.inputAmount,
    required this.acceptedAmount,
    required this.sharePrice,
    required this.units,
    required this.netYieldPercentAnnual,
    required this.annualCapitalGrowthPercent,
    required this.annualIncome,
    required this.totalIncome,
    required this.capitalAppreciation,
    required this.projectedValue,
    required this.roiPercent,
  });

  factory InvestmentCalculatorData.fromJson(Map<String, dynamic> json) {
    return InvestmentCalculatorData(
      propertyId: json['property_id'] ?? 0,
      years: json['years'] ?? 0,
      inputAmount: (json['input_amount'] ?? 0).toDouble(),
      acceptedAmount: (json['accepted_amount'] ?? 0).toDouble(),
      sharePrice: (json['share_price'] ?? 0).toDouble(),
      units: json['units'] ?? 0,
      netYieldPercentAnnual: (json['net_yield_percent_annual'] ?? 0).toDouble(),
      annualCapitalGrowthPercent: (json['annual_capital_growth_percent'] ?? 0).toDouble(),
      annualIncome: (json['annual_income'] ?? 0).toDouble(),
      totalIncome: (json['total_income'] ?? 0).toDouble(),
      capitalAppreciation: (json['capital_appreciation'] ?? 0).toDouble(),
      projectedValue: (json['projected_value'] ?? 0).toDouble(),
      roiPercent: (json['roi_percent'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'property_id': propertyId,
      'years': years,
      'input_amount': inputAmount,
      'accepted_amount': acceptedAmount,
      'share_price': sharePrice,
      'units': units,
      'net_yield_percent_annual': netYieldPercentAnnual,
      'annual_capital_growth_percent': annualCapitalGrowthPercent,
      'annual_income': annualIncome,
      'total_income': totalIncome,
      'capital_appreciation': capitalAppreciation,
      'projected_value': projectedValue,
      'roi_percent': roiPercent,
    };
  }
}
