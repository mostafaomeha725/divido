class AvailablePropertiesResponse {
  final bool success;
  final String message;
  final Map<String, dynamic>? data;
  final Map<String, dynamic> errors;
  final AvailablePropertiesMeta? meta;

  AvailablePropertiesResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    this.meta,
  });

  factory AvailablePropertiesResponse.fromJson(Map<String, dynamic> json) {
    final dataRaw = json['data'];
    return AvailablePropertiesResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: dataRaw != null ? Map<String, dynamic>.from(dataRaw) : null,
      errors: json['errors'] != null
          ? Map<String, dynamic>.from(json['errors'])
          : {},
      meta: json['meta'] != null
          ? AvailablePropertiesMeta.fromJson(
              Map<String, dynamic>.from(json['meta']))
          : null,
    );
  }

  /// Returns data as list (API returns object with "0", "1", ... keys).
  List<AvailableProperty> get propertiesList {
    if (data == null || data!.isEmpty) return [];
    return data!.entries
        .map((e) => AvailableProperty.fromJson(
            Map<String, dynamic>.from(e.value as Map)))
        .toList();
  }
}

class AvailableProperty {
  final int id;
  final String name;
  final int sharePrice;
  final int minInvestment;
  final num expectedRoi;
  final String investmentTerm;
  final int availableShares;
  final int availableAmount;
  final AvailablePropertyStatus status;

  AvailableProperty({
    required this.id,
    required this.name,
    required this.sharePrice,
    required this.minInvestment,
    required this.expectedRoi,
    required this.investmentTerm,
    required this.availableShares,
    required this.availableAmount,
    required this.status,
  });

  factory AvailableProperty.fromJson(Map<String, dynamic> json) {
    return AvailableProperty(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      sharePrice: (json['share_price'] as num?)?.toInt() ?? 0,
      minInvestment: (json['min_investment'] as num?)?.toInt() ?? 0,
      expectedRoi: (json['expected_roi'] as num?) ?? 0,
      investmentTerm: json['investment_term'] as String? ?? '',
      availableShares: (json['available_shares'] as num?)?.toInt() ?? 0,
      availableAmount: (json['available_amount'] as num?)?.toInt() ?? 0,
      status: json['status'] != null
          ? AvailablePropertyStatus.fromJson(
              Map<String, dynamic>.from(json['status'] as Map))
          : AvailablePropertyStatus(id: 0, title: ''),
    );
  }
}

class AvailablePropertyStatus {
  final int id;
  final String title;

  AvailablePropertyStatus({required this.id, required this.title});

  factory AvailablePropertyStatus.fromJson(Map<String, dynamic> json) {
    return AvailablePropertyStatus(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title'] as String? ?? '',
    );
  }
}

class AvailablePropertiesMeta {
  final int currentPage;
  final int perPage;
  final int total;
  final int lastPage;

  AvailablePropertiesMeta({
    required this.currentPage,
    required this.perPage,
    required this.total,
    required this.lastPage,
  });

  factory AvailablePropertiesMeta.fromJson(Map<String, dynamic> json) {
    return AvailablePropertiesMeta(
      currentPage: (json['current_page'] as num?)?.toInt() ?? 1,
      perPage: (json['per_page'] as num?)?.toInt() ?? 10,
      total: (json['total'] as num?)?.toInt() ?? 0,
      lastPage: (json['last_page'] as num?)?.toInt() ?? 1,
    );
  }
}
