import 'package:divido/features/home/presentation/data/model/property_response.dart';

class SimilarPropertiesResponse {
  final bool success;
  final String message;
  final Map<String, SimilarProperty> data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  SimilarPropertiesResponse({
    required this.success,
    required this.message,
    required this.data,
    required this.errors,
    required this.meta,
  });

  factory SimilarPropertiesResponse.fromJson(Map<String, dynamic> json) {
    final Map<String, SimilarProperty> properties = {};
    if (json['data'] != null) {
      json['data'].forEach((key, value) {
        properties[key] = SimilarProperty.fromJson(value);
      });
    }

    return SimilarPropertiesResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: properties,
      errors: json['errors'] ?? {},
      meta: json['meta'] ?? {},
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
      'meta': meta,
    };
  }

  List<SimilarProperty> get propertiesList => data.values.toList();
}

class SimilarProperty {
  final String id;
  final String title;
  final double price;
  final String? beds;
  final double? annualCapitalGrowth;
  final double? netYield;
  final PropertyStatus? status;
  final bool isSaved;
  final PropertyStrategy strategy;
  final List<PropertyStrategy> strategies;
  final String image;

  SimilarProperty({
    required this.id,
    required this.title,
    required this.price,
    this.beds,
    this.annualCapitalGrowth,
    this.netYield,
    this.status,
    required this.isSaved,
    required this.strategy,
    required this.strategies,
    required this.image,
  });

  factory SimilarProperty.fromJson(Map<String, dynamic> json) {
    return SimilarProperty(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      beds: json['beds']?.toString(),
      annualCapitalGrowth: json['annual_capital_growth']?.toDouble(),
      netYield: json['net_yield']?.toDouble(),
      status: json['status'] != null
          ? PropertyStatus.fromJson(json['status'])
          : null,
      isSaved: json['is_saved'] ?? false,
      strategy: PropertyStrategy.fromJson(json['strategy'] ?? {}),
      strategies: (json['strategies'] as List<dynamic>?)
              ?.map((e) => PropertyStrategy.fromJson(e))
              .toList() ??
          [],
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'beds': beds,
      'annual_capital_growth': annualCapitalGrowth,
      'net_yield': netYield,
      'status': status?.toJson(),
      'is_saved': isSaved,
      'strategy': strategy.toJson(),
      'strategies': strategies.map((e) => e.toJson()).toList(),
      'image': image,
    };
  }
}

