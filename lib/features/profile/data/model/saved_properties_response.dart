import 'package:divido/features/home/presentation/data/model/property_response.dart';
import 'package:divido/features/single_property/data/models/single_property_response.dart'
    as single_property;

class SavedPropertiesResponse {
  final bool success;
  final String message;
  final SavedPropertiesData data;
  final Map<String, dynamic> errors;
  final PropertyMeta meta;

  SavedPropertiesResponse({
    required this.success,
    required this.message,
    required this.data,
    required this.errors,
    required this.meta,
  });

  factory SavedPropertiesResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return SavedPropertiesResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: SavedPropertiesData.fromJson(json['data'] ?? {}),
      errors: json['errors'] ?? {},
      meta: PropertyMeta.fromJson(json['meta'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.toJson(),
      'errors': errors,
      'meta': meta.toJson(),
    };
  }
}

class SavedPropertiesData {
  final List<Property> items;

  SavedPropertiesData({required this.items});

  factory SavedPropertiesData.fromJson(Map<String, dynamic> json) {
    return SavedPropertiesData(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => Property.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {'items': items.map((e) => e.toJson()).toList()};
  }
}

class SavedProperty {
  final String id;
  final String title;
  final double price;
  final double totalPrice;
  final double investedPrice;
  final double percentageFunded;
  final double availableToInvest;
  final int investorCount;
  final String? beds;
  final String? bathrooms;
  final double? squareFootage;
  final String? investmentTerm;
  final double? netYield;
  final double? annualCapitalGrowth;
  final double? yearlyInvestmentReturn;
  final double? totalReturn;
  final double? annualizedReturn;
  final String? deadline;
  final int? daysLeft;
  final bool isActive;
  final PropertyStatus status;
  final PropertyCountry country;
  final PropertyRegion region;
  final single_property.PropertyDeveloper? developer;
  final String? image;
  final bool isSaved;
  final PropertyStrategy strategy;
  final List<PropertyStrategy> strategies;
  final String? savedAt;

  SavedProperty({
    required this.id,
    required this.title,
    required this.price,
    required this.totalPrice,
    required this.investedPrice,
    required this.percentageFunded,
    required this.availableToInvest,
    required this.investorCount,
    this.beds,
    this.bathrooms,
    this.squareFootage,
    this.investmentTerm,
    this.netYield,
    this.annualCapitalGrowth,
    this.yearlyInvestmentReturn,
    this.totalReturn,
    this.annualizedReturn,
    this.deadline,
    this.daysLeft,
    required this.isActive,
    required this.status,
    required this.country,
    required this.region,
    this.developer,
    this.image,
    required this.isSaved,
    required this.strategy,
    required this.strategies,
    this.savedAt,
  });

  factory SavedProperty.fromJson(Map<String, dynamic> json) {
    return SavedProperty(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      totalPrice: (json['total_price'] ?? 0).toDouble(),
      investedPrice: (json['invested_price'] ?? 0).toDouble(),
      percentageFunded: (json['percentage_funded'] ?? 0).toDouble(),
      availableToInvest: (json['available_to_invest'] ?? 0)
          .toDouble(),
      investorCount: json['investor_count'] ?? 0,
      beds: json['beds']?.toString(),
      bathrooms: json['bathrooms']?.toString(),
      squareFootage: json['square_footage']?.toDouble(),
      investmentTerm: json['investment_term'],
      netYield: json['net_yield']?.toDouble(),
      annualCapitalGrowth: json['annual_capital_growth']?.toDouble(),
      yearlyInvestmentReturn: json['yearly_investment_return']
          ?.toDouble(),
      totalReturn: json['total_return']?.toDouble(),
      annualizedReturn: json['annualized_return']?.toDouble(),
      deadline: json['deadline'],
      daysLeft: json['days_left'] is int
          ? json['days_left']
          : (json['days_left'] as num?)?.toInt(),
      isActive: json['is_active'] ?? false,
      status: PropertyStatus.fromJson({
        'id': json['status']?['id'] is String
            ? int.tryParse(json['status']?['id'] ?? '0') ?? 0
            : json['status']?['id'] ?? 0,
        'title': json['status']?['title'] ?? '',
      }),
      country: PropertyCountry.fromJson({
        'id': json['country']?['id'] is String
            ? int.tryParse(json['country']?['id'] ?? '0') ?? 0
            : json['country']?['id'] ?? 0,
        'title': json['country']?['title'] ?? '',
      }),
      region: PropertyRegion.fromJson({
        'id': json['region']?['id'] is String
            ? int.tryParse(json['region']?['id'] ?? '0') ?? 0
            : json['region']?['id'] ?? 0,
        'title': json['region']?['title'] ?? '',
      }),
      developer: json['developer'] != null
          ? single_property.PropertyDeveloper(
              id: json['developer']?['id']?.toString() ?? '',
              name: json['developer']?['title'],
            )
          : null,
      image: json['image'],
      isSaved: json['is_saved'] ?? false,
      strategy: PropertyStrategy.fromJson(json['strategy'] ?? {}),
      strategies:
          (json['strategies'] as List<dynamic>?)
              ?.map((e) => PropertyStrategy.fromJson(e))
              .toList() ??
          [],
      savedAt: json['saved_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'total_price': totalPrice,
      'invested_price': investedPrice,
      'percentage_funded': percentageFunded,
      'available_to_invest': availableToInvest,
      'investor_count': investorCount,
      'beds': beds,
      'bathrooms': bathrooms,
      'square_footage': squareFootage,
      'investment_term': investmentTerm,
      'net_yield': netYield,
      'annual_capital_growth': annualCapitalGrowth,
      'yearly_investment_return': yearlyInvestmentReturn,
      'total_return': totalReturn,
      'annualized_return': annualizedReturn,
      'deadline': deadline,
      'days_left': daysLeft,
      'is_active': isActive,
      'status': status.toJson(),
      'country': country.toJson(),
      'region': region.toJson(),
      'developer': developer?.toJson(),
      'image': image,
      'is_saved': isSaved,
      'strategy': strategy.toJson(),
      'strategies': strategies.map((e) => e.toJson()).toList(),
      'saved_at': savedAt,
    };
  }
}
