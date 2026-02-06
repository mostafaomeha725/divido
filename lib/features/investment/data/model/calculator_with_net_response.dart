class CalculatorWithNetResponse {
  final bool success;
  final String message;
  final CalculatorWithNetData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  CalculatorWithNetResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory CalculatorWithNetResponse.fromJson(Map<String, dynamic> json) {
    return CalculatorWithNetResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? CalculatorWithNetData.fromJson(
              Map<String, dynamic>.from(json['data'] as Map))
          : null,
      errors: json['errors'] != null
          ? Map<String, dynamic>.from(json['errors'] as Map)
          : {},
      meta: json['meta'] != null
          ? Map<String, dynamic>.from(json['meta'] as Map)
          : {},
    );
  }
}

class CalculatorWithNetData {
  final int propertyId;
  final int years;
  final int inputAmount;
  final int acceptedAmount;
  final int sharePrice;
  final int units;
  final num netYieldPercentAnnual;
  final num annualCapitalGrowthPercent;
  final int annualIncome;
  final int monthlyIncome;
  final int totalIncome;
  final int capitalAppreciation;
  final int projectedValue;
  final num roiPercent;

  CalculatorWithNetData({
    required this.propertyId,
    required this.years,
    required this.inputAmount,
    required this.acceptedAmount,
    required this.sharePrice,
    required this.units,
    required this.netYieldPercentAnnual,
    required this.annualCapitalGrowthPercent,
    required this.annualIncome,
    required this.monthlyIncome,
    required this.totalIncome,
    required this.capitalAppreciation,
    required this.projectedValue,
    required this.roiPercent,
  });

  factory CalculatorWithNetData.fromJson(Map<String, dynamic> json) {
    return CalculatorWithNetData(
      propertyId: (json['property_id'] as num?)?.toInt() ?? 0,
      years: (json['years'] as num?)?.toInt() ?? 0,
      inputAmount: (json['input_amount'] as num?)?.toInt() ?? 0,
      acceptedAmount: (json['accepted_amount'] as num?)?.toInt() ?? 0,
      sharePrice: (json['share_price'] as num?)?.toInt() ?? 0,
      units: (json['units'] as num?)?.toInt() ?? 0,
      netYieldPercentAnnual:
          (json['net_yield_percent_annual'] as num?) ?? 0,
      annualCapitalGrowthPercent:
          (json['annual_capital_growth_percent'] as num?) ?? 0,
      annualIncome: (json['annual_income'] as num?)?.toInt() ?? 0,
      monthlyIncome: (json['monthly_income'] as num?)?.toInt() ?? 0,
      totalIncome: (json['total_income'] as num?)?.toInt() ?? 0,
      capitalAppreciation:
          (json['capital_appreciation'] as num?)?.toInt() ?? 0,
      projectedValue: (json['projected_value'] as num?)?.toInt() ?? 0,
      roiPercent: (json['roi_percent'] as num?) ?? 0,
    );
  }
}
