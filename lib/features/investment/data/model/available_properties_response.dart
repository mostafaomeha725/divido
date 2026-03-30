class AvailablePropertiesResponse {
  final bool success;
  final String message;
  final List<AvailableProperty> items;
  final Map<String, dynamic> errors;
  final AvailablePropertiesMeta? meta;

  AvailablePropertiesResponse({
    required this.success,
    required this.message,
    required this.items,
    required this.errors,
    this.meta,
  });

  factory AvailablePropertiesResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    final dataRaw = json['data'] as Map<String, dynamic>?;
    List<AvailableProperty> itemsList = [];
    if (dataRaw != null && dataRaw['items'] != null) {
      final itemsRaw = dataRaw['items'] as List<dynamic>? ?? [];
      itemsList = itemsRaw
          .map(
            (e) => AvailableProperty.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList();
    }

    return AvailablePropertiesResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      items: itemsList,
      errors: json['errors'] != null
          ? Map<String, dynamic>.from(json['errors'])
          : {},
      meta: json['meta'] != null
          ? AvailablePropertiesMeta.fromJson(
              Map<String, dynamic>.from(json['meta']),
            )
          : null,
    );
  }

  List<AvailableProperty> get propertiesList => items;
}

class AvailableProperty {
  final String id;
  final String title;
  final int shares;
  final int sharePrice;
  final int investedAmount;
  final String beds;
  final num annualCapitalGrowth;
  final num netYield;
  final String image;
  final bool isSaved;
  final bool isActive;
  final String state;
  final AvailablePropertyStatus status;
  final AvailablePropertyRegion? region;

  AvailableProperty({
    required this.id,
    required this.title,
    required this.shares,
    required this.sharePrice,
    required this.investedAmount,
    required this.beds,
    required this.annualCapitalGrowth,
    required this.netYield,
    required this.image,
    required this.isSaved,
    required this.isActive,
    required this.state,
    required this.status,
    this.region,
  });

  factory AvailableProperty.fromJson(Map<String, dynamic> json) {
    return AvailableProperty(
      id: json['id']?.toString() ?? '',
      title: json['title'] as String? ?? '',
      shares: (json['shares'] as num?)?.toInt() ?? 0,
      sharePrice: (json['share_price'] as num?)?.toInt() ?? 0,
      investedAmount: (json['invested_amount'] as num?)?.toInt() ?? 0,
      beds: json['beds']?.toString() ?? '',
      annualCapitalGrowth:
          (json['annual_capital_growth'] as num?) ?? 0,
      netYield: (json['net_yield'] as num?) ?? 0,
      image: json['image'] as String? ?? '',
      isSaved: json['is_saved'] as bool? ?? false,
      isActive: json['is_active'] as bool? ?? false,
      state: json['state'] as String? ?? '',
      status: json['status'] != null
          ? AvailablePropertyStatus.fromJson(
              Map<String, dynamic>.from(json['status'] as Map),
            )
          : AvailablePropertyStatus(id: 0, titleEn: '', titleAr: ''),
      region: json['region'] != null
          ? AvailablePropertyRegion.fromJson(
              Map<String, dynamic>.from(json['region'] as Map),
            )
          : null,
    );
  }
}

class AvailablePropertyRegion {
  final int id;
  final String titleEn;
  final String titleAr;

  AvailablePropertyRegion({
    required this.id,
    required this.titleEn,
    required this.titleAr,
  });

  factory AvailablePropertyRegion.fromJson(
    Map<String, dynamic> json,
  ) {
    return AvailablePropertyRegion(
      id: (json['id'] as num?)?.toInt() ?? 0,
      titleEn: json['title_en'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? '',
    );
  }
}

class AvailablePropertyStatus {
  final int id;
  final String titleEn;
  final String titleAr;

  AvailablePropertyStatus({
    required this.id,
    required this.titleEn,
    required this.titleAr,
  });

  /// Use for display; prefer title_en for English, title_ar for Arabic.
  String get title => titleEn.isNotEmpty ? titleEn : titleAr;

  factory AvailablePropertyStatus.fromJson(
    Map<String, dynamic> json,
  ) {
    return AvailablePropertyStatus(
      id: (json['id'] as num?)?.toInt() ?? 0,
      titleEn: json['title_en'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? '',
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

  factory AvailablePropertiesMeta.fromJson(
    Map<String, dynamic> json,
  ) {
    return AvailablePropertiesMeta(
      currentPage: (json['current_page'] as num?)?.toInt() ?? 1,
      perPage: (json['per_page'] as num?)?.toInt() ?? 10,
      total: (json['total'] as num?)?.toInt() ?? 0,
      lastPage: (json['last_page'] as num?)?.toInt() ?? 1,
    );
  }
}
