class SinglePropertyResponse {
  final bool success;
  final String message;
  final SingleProperty? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  SinglePropertyResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory SinglePropertyResponse.fromJson(Map<String, dynamic> json) {
    return SinglePropertyResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? SingleProperty.fromJson(json['data'])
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

class SingleProperty {
  final String id;
  final String title;
  final double totalPrice;
  final double investedPrice;
  final double percentageFunded;
  final double availableToInvest;
  final int investorCount;
  final int investorCountLastDay;
  final double sharePrice;
  final String? beds;
  final String? bathrooms;
  final double? squareFootage;
  final String? location;
  final String? investmentTerm;
  final double? annualCapitalGrowth;
  final double? netYield;
  final double? yearlyInvestmentReturn;
  final String? deadline;
  final int? daysLeft;
  final bool isActive;
  bool isSaved;
  final PropertyCountry country;
  final PropertyRegion region;
  final PropertyCategory category;
  final PropertyType type;
  final PropertyStatus status;
  final PropertyDeveloper developer;
  final List<PropertyImage> images;
  final List<PropertyDocument> documents;
  final List<PropertyStrategyDetail> strategies;

  SingleProperty({
    required this.id,
    required this.title,
    required this.totalPrice,
    required this.investedPrice,
    required this.percentageFunded,
    required this.availableToInvest,
    required this.investorCount,
    required this.investorCountLastDay,
    required this.sharePrice,
    this.beds,
    this.bathrooms,
    this.squareFootage,
    this.location,
    this.investmentTerm,
    this.annualCapitalGrowth,
    this.netYield,
    this.yearlyInvestmentReturn,
    this.deadline,
    this.daysLeft,
    required this.isActive,
    required this.isSaved,
    required this.country,
    required this.region,
    required this.category,
    required this.type,
    required this.status,
    required this.developer,
    required this.images,
    required this.documents,
    required this.strategies,
  });

  factory SingleProperty.fromJson(Map<String, dynamic> json) {
    return SingleProperty(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      totalPrice: (json['total_price'] ?? 0).toDouble(),
      investedPrice: (json['invested_price'] ?? 0).toDouble(),
      percentageFunded: (json['percentage_funded'] ?? 0).toDouble(),
      availableToInvest: (json['available_to_invest'] ?? 0)
          .toDouble(),
      investorCount: json['investor_count'] ?? 0,
      investorCountLastDay: json['investor_count_last_day'] ?? 0,
      sharePrice: (json['share_price'] ?? 0).toDouble(),
      beds: json['beds']?.toString(),
      bathrooms: json['bathrooms']?.toString(),
      squareFootage: json['square_footage']?.toDouble(),
      location: json['location'],
      investmentTerm: json['investment_term'],
      annualCapitalGrowth: json['annual_capital_growth']?.toDouble(),
      netYield: json['net_yield']?.toDouble(),
      yearlyInvestmentReturn: json['yearly_investment_return']
          ?.toDouble(),
      deadline: json['deadline'],
      daysLeft: json['days_left'] is int
          ? json['days_left']
          : (json['days_left'] as num?)?.toInt(),
      isActive: json['is_active'] ?? false,
      isSaved: json['is_saved'] ?? false,
      country: PropertyCountry.fromJson(json['country'] ?? {}),
      region: PropertyRegion.fromJson(json['region'] ?? {}),
      category: PropertyCategory.fromJson(json['category'] ?? {}),
      type: PropertyType.fromJson(json['type'] ?? {}),
      status: PropertyStatus.fromJson(json['status'] ?? {}),
      developer: PropertyDeveloper.fromJson(json['developer'] ?? {}),
      images:
          (json['images'] as List<dynamic>?)
              ?.map((e) => PropertyImage.fromJson(e))
              .toList() ??
          [],
      documents:
          (json['documents'] as List<dynamic>?)
              ?.map((e) => PropertyDocument.fromJson(e))
              .toList() ??
          [],
      strategies:
          (json['strategies'] as List<dynamic>?)
              ?.map((e) => PropertyStrategyDetail.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'total_price': totalPrice,
      'invested_price': investedPrice,
      'percentage_funded': percentageFunded,
      'available_to_invest': availableToInvest,
      'investor_count': investorCount,
      'investor_count_last_day': investorCountLastDay,
      'share_price': sharePrice,
      'beds': beds,
      'bathrooms': bathrooms,
      'square_footage': squareFootage,
      'location': location,
      'investment_term': investmentTerm,
      'annual_capital_growth': annualCapitalGrowth,
      'net_yield': netYield,
      'yearly_investment_return': yearlyInvestmentReturn,
      'deadline': deadline,
      'days_left': daysLeft,
      'is_active': isActive,
      'country': country.toJson(),
      'region': region.toJson(),
      'category': category.toJson(),
      'type': type.toJson(),
      'status': status.toJson(),
      'developer': developer.toJson(),
      'images': images.map((e) => e.toJson()).toList(),
      'documents': documents.map((e) => e.toJson()).toList(),
      'strategies': strategies.map((e) => e.toJson()).toList(),
    };
  }
}

class PropertyCountry {
  final String id;
  final String title;

  PropertyCountry({required this.id, required this.title});

  factory PropertyCountry.fromJson(Map<String, dynamic> json) {
    return PropertyCountry(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title};
  }
}

class PropertyRegion {
  final String id;
  final String title;

  PropertyRegion({required this.id, required this.title});

  factory PropertyRegion.fromJson(Map<String, dynamic> json) {
    return PropertyRegion(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title};
  }
}

class PropertyCategory {
  final String id;
  final String title;

  PropertyCategory({required this.id, required this.title});

  factory PropertyCategory.fromJson(Map<String, dynamic> json) {
    return PropertyCategory(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title};
  }
}

class PropertyType {
  final String id;
  final String title;

  PropertyType({required this.id, required this.title});

  factory PropertyType.fromJson(Map<String, dynamic> json) {
    return PropertyType(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title};
  }
}

class PropertyStatus {
  final String id;
  final String title;

  PropertyStatus({required this.id, required this.title});

  factory PropertyStatus.fromJson(Map<String, dynamic> json) {
    return PropertyStatus(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title};
  }
}

class PropertyDeveloper {
  final String id;
  final String? name;
  final String? icon;
  final String? description;

  PropertyDeveloper({
    required this.id,
    this.name,
    this.icon,
    this.description,
  });

  factory PropertyDeveloper.fromJson(Map<String, dynamic> json) {
    return PropertyDeveloper(
      id: json['id']?.toString() ?? '',
      name: json['name'],
      icon: json['icon'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'description': description,
    };
  }
}

class PropertyImage {
  final String id;
  final String image;
  final String displayOrder;

  PropertyImage({
    required this.id,
    required this.image,
    required this.displayOrder,
  });

  factory PropertyImage.fromJson(Map<String, dynamic> json) {
    return PropertyImage(
      id: json['id']?.toString() ?? '',
      image: json['image'] ?? '',
      displayOrder: json['display_order']?.toString() ?? '0',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'image': image, 'display_order': displayOrder};
  }
}

class PropertyDocument {
  final String id;
  final String documentUrl;
  final String documentName;
  final String displayOrder;
  final String type;
  final String icon;

  PropertyDocument({
    required this.id,
    required this.documentUrl,
    required this.documentName,
    required this.displayOrder,
    required this.type,
    required this.icon,
  });

  factory PropertyDocument.fromJson(Map<String, dynamic> json) {
    return PropertyDocument(
      id: json['id']?.toString() ?? '',
      documentUrl: json['document_url'] ?? '',
      documentName: json['document_name'] ?? '',
      displayOrder: json['display_order']?.toString() ?? '0',
      type: json['type'] ?? '',
      icon: json['icon'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'document_url': documentUrl,
      'document_name': documentName,
      'display_order': displayOrder,
      'type': type,
      'icon': icon,
    };
  }
}

class PropertyStrategyDetail {
  final String id;
  final String title;
  final String description;
  final String icon;
  final String color;
  final List<PropertyStrategyList> lists;

  PropertyStrategyDetail({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.lists,
  });

  factory PropertyStrategyDetail.fromJson(Map<String, dynamic> json) {
    return PropertyStrategyDetail(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      icon: json['icon'] ?? '',
      color: json['color'] ?? '',
      lists:
          (json['lists'] as List<dynamic>?)
              ?.map((e) => PropertyStrategyList.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'icon': icon,
      'color': color,
      'lists': lists.map((e) => e.toJson()).toList(),
    };
  }
}

class PropertyStrategyList {
  final String id;
  final String title;
  final String description;

  PropertyStrategyList({
    required this.id,
    required this.title,
    required this.description,
  });

  factory PropertyStrategyList.fromJson(Map<String, dynamic> json) {
    return PropertyStrategyList(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'description': description};
  }
}
