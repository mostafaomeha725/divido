class PropertyResponse {
  final bool success;
  final String message;
  final Map<String, Property> data;
  final Map<String, dynamic> errors;
  final PropertyMeta meta;

  PropertyResponse({
    required this.success,
    required this.message,
    required this.data,
    required this.errors,
    required this.meta,
  });

  factory PropertyResponse.fromJson(Map<String, dynamic> json) {
    final Map<String, Property> properties = {};
    if (json['data'] != null) {
      json['data'].forEach((key, value) {
        properties[key] = Property.fromJson(value);
      });
    }

    return PropertyResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: properties,
      errors: json['errors'] ?? {},
      meta: PropertyMeta.fromJson(json['meta'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};
    data.forEach((key, value) {
      dataMap[key] = value.toJson();
    });

    return {
      'success': success,
      'message': message,
      'data': dataMap,
      'errors': errors,
      'meta': meta.toJson(),
    };
  }
}

class Property {
  final String id;
  final String title;
  final String? beds;
  final String? bathrooms;
  final double totalPrice;
  final double? squareFootage;
  final String? investmentTerm;
  final double? annualCapitalGrowth;
  final double? netYield;
  final double? yearlyInvestmentReturn;
  final String? deadline;
  final double? daysLeft;
  final double? percentageFunded;
  final bool isFunded;
  final bool isActive;
  bool isSaved;
  final int investorCount;
  final PropertyStatus status;
  final PropertyCountry country;
  final PropertyRegion region;
  final PropertyStrategy strategy;
  final List<PropertyStrategy> strategies;
  final List<PropertyImage> images;

  Property({
    required this.id,
    required this.title,
    this.beds,
    this.bathrooms,
    required this.totalPrice,
    this.squareFootage,
    this.investmentTerm,
    this.annualCapitalGrowth,
    this.netYield,
    this.yearlyInvestmentReturn,
    this.deadline,
    this.daysLeft,
    this.percentageFunded,
    required this.isFunded,
    required this.isActive,
    this.isSaved = false,
    required this.investorCount,
    required this.status,
    required this.country,
    required this.region,
    required this.strategy,
    required this.strategies,
    required this.images,
  });

  factory Property.fromJson(Map<String, dynamic> json) {
    return Property(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      beds: json['beds']?.toString(),
      bathrooms: json['bathrooms']?.toString(),
      totalPrice: (json['total_price'] ?? 0).toDouble(),
      squareFootage: json['square_footage']?.toDouble(),
      investmentTerm: json['investment_term'],
      annualCapitalGrowth: json['annual_capital_growth']?.toDouble(),
      netYield: json['net_yield']?.toDouble(),
      yearlyInvestmentReturn: json['yearly_investment_return']?.toDouble(),
      deadline: json['deadline'],
      daysLeft: json['days_left']?.toDouble(),
      percentageFunded: json['percentage_funded']?.toDouble(),
      isFunded: json['is_funded'] ?? false,
      isActive: json['is_active'] ?? false,
      isSaved: json['is_saved'] ?? false,
      investorCount: json['investor_count'] ?? 0,
      status: PropertyStatus.fromJson(json['status'] ?? {}),
      country: PropertyCountry.fromJson(json['country'] ?? {}),
      region: PropertyRegion.fromJson(json['region'] ?? {}),
      strategy: PropertyStrategy.fromJson(json['strategy'] ?? {}),
      strategies:
          (json['strategies'] as List<dynamic>?)
              ?.map((e) => PropertyStrategy.fromJson(e))
              .toList() ??
          [],
      images:
          (json['images'] as List<dynamic>?)
              ?.map((e) => PropertyImage.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'beds': beds,
      'bathrooms': bathrooms,
      'price': totalPrice,
      'square_footage': squareFootage,
      'investment_term': investmentTerm,
      'annual_capital_growth': annualCapitalGrowth,
      'net_yield': netYield,
      'yearly_investment_return': yearlyInvestmentReturn,
      'deadline': deadline,
      'days_left': daysLeft,
      'is_funded': isFunded,
      'is_saved': isSaved,
      'investor_count': investorCount,
      'status': status.toJson(),
      'country': country.toJson(),
      'region': region.toJson(),
      'strategy': strategy.toJson(),
      'strategies': strategies.map((e) => e.toJson()).toList(),
      'images': images.map((e) => e.toJson()).toList(),
    };
  }
}

class PropertyStatus {
  final int id;
  final String title;

  PropertyStatus({required this.id, required this.title});

  factory PropertyStatus.fromJson(Map<String, dynamic> json) {
    return PropertyStatus(id: json['id'] ?? 0, title: json['title'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title};
  }
}

class PropertyCountry {
  final int id;
  final String title;

  PropertyCountry({required this.id, required this.title});

  factory PropertyCountry.fromJson(Map<String, dynamic> json) {
    return PropertyCountry(id: json['id'] ?? 0, title: json['title'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title};
  }
}

class PropertyRegion {
  final int id;
  final String title;

  PropertyRegion({required this.id, required this.title});

  factory PropertyRegion.fromJson(Map<String, dynamic> json) {
    return PropertyRegion(id: json['id'] ?? 0, title: json['title'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title};
  }
}

class PropertyStrategy {
  final String id;
  final String title;
  final String? icon;
  final String color;

  PropertyStrategy({
    required this.id,
    required this.title,
    this.icon,
    required this.color,
  });

  factory PropertyStrategy.fromJson(Map<String, dynamic> json) {
    return PropertyStrategy(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      icon: json['icon'],
      color: json['color'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'icon': icon, 'color': color};
  }
}

class PropertyImage {
  final String? id;
  final String image;
  final int displayOrder;

  PropertyImage({this.id, required this.image, required this.displayOrder});

  factory PropertyImage.fromJson(Map<String, dynamic> json) {
    return PropertyImage(
      id: json['id']?.toString(),
      image: json['image'] ?? '',
      displayOrder: json['display_order'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'image': image, 'display_order': displayOrder};
  }
}

class PropertyMeta {
  final int currentPage;
  final int perPage;
  final int total;
  final int lastPage;

  PropertyMeta({
    required this.currentPage,
    required this.perPage,
    required this.total,
    required this.lastPage,
  });

  factory PropertyMeta.fromJson(Map<String, dynamic> json) {
    return PropertyMeta(
      currentPage: json['current_page'] ?? 1,
      perPage: json['per_page'] ?? 10,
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
