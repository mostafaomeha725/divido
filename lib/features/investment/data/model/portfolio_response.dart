class PortfolioResponse {
  final bool success;
  final String message;
  final PortfolioData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  PortfolioResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory PortfolioResponse.fromJson(Map<String, dynamic> json) {
    return PortfolioResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? PortfolioData.fromJson(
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

class PortfolioData {
  final int totalInvestment;
  final int totalAppreciation;
  final int propertiesOwned;
  final int occupancyRate;
  final String currencyCode;
  final int monthlyIncome;
  final int totalRentalIncome;
  final PortfolioChart? chart;

  PortfolioData({
    required this.totalInvestment,
    required this.totalAppreciation,
    required this.propertiesOwned,
    required this.occupancyRate,
    required this.currencyCode,
    required this.monthlyIncome,
    required this.totalRentalIncome,
    this.chart,
  });

  factory PortfolioData.fromJson(Map<String, dynamic> json) {
    return PortfolioData(
      totalInvestment: (json['total_investment'] as num?)?.toInt() ?? 0,
      totalAppreciation: (json['total_appreciation'] as num?)?.toInt() ?? 0,
      propertiesOwned: (json['properties_owned'] as num?)?.toInt() ?? 0,
      occupancyRate: (json['occupancy_rate'] as num?)?.toInt() ?? 0,
      currencyCode: json['currency_code'] as String? ?? 'EGP',
      monthlyIncome: (json['monthly_income'] as num?)?.toInt() ?? 0,
      totalRentalIncome: (json['total_rental_income'] as num?)?.toInt() ?? 0,
      chart: json['chart'] != null
          ? PortfolioChart.fromJson(
              Map<String, dynamic>.from(json['chart'] as Map))
          : null,
    );
  }
}

class PortfolioChart {
  final String range;
  final List<PortfolioChartPoint> points;

  PortfolioChart({
    required this.range,
    required this.points,
  });

  factory PortfolioChart.fromJson(Map<String, dynamic> json) {
    final pointsRaw = json['points'] as List<dynamic>? ?? [];
    final pointsList = pointsRaw
        .map((e) => PortfolioChartPoint.fromJson(
            Map<String, dynamic>.from(e as Map)))
        .toList();
    return PortfolioChart(
      range: json['range'] as String? ?? '',
      points: pointsList,
    );
  }
}

class PortfolioChartPoint {
  final String label;
  final num value;

  PortfolioChartPoint({
    required this.label,
    required this.value,
  });

  factory PortfolioChartPoint.fromJson(Map<String, dynamic> json) {
    return PortfolioChartPoint(
      label: json['label']?.toString() ?? '',
      value: (json['value'] as num?) ?? 0,
    );
  }
}
