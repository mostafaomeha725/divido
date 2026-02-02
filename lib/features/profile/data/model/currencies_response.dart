import 'package:divido/features/wallet/data/model/wallet_response.dart';

class CurrenciesResponse {
  final bool success;
  final String message;
  final Map<String, Currency> data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  CurrenciesResponse({
    required this.success,
    required this.message,
    required this.data,
    required this.errors,
    required this.meta,
  });

  factory CurrenciesResponse.fromJson(Map<String, dynamic> json) {
    final Map<String, Currency> currencies = {};
    if (json['data'] != null) {
      json['data'].forEach((key, value) {
        currencies[key] = Currency.fromJson(value);
      });
    }

    return CurrenciesResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: currencies,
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
}

// class Currency {
//   final String id;
//   final String currencyCode;
//   final String icon;
//   final double exchangeRate;

//   Currency({
//     required this.id,
//     required this.currencyCode,
//     required this.icon,
//     required this.exchangeRate,
//   });

//   factory Currency.fromJson(Map<String, dynamic> json) {
//     return Currency(
//       id: json['id']?.toString() ?? '',
//       currencyCode: json['currency_code'] ?? '',
//       icon: json['icon'] ?? '',
//       exchangeRate: (json['exchange_rate'] ?? 0).toDouble(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'currency_code': currencyCode,
//       'icon': icon,
//       'exchange_rate': exchangeRate,
//     };
//   }
// }
