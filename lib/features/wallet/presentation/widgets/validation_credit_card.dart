import 'package:divido/generated/l10n.dart';

class ValidationCreditCard {
  bool shouldValidate = false;

  String? requiredValidator(String? val) {
    if (!shouldValidate) return null;
    if (val == null || val.trim().isEmpty) return S().thisFieldIsRequired;
    return null;
  }

  String? validateCardNumber(String? val) {
    if (!shouldValidate) return null;
    if (val == null || val.trim().isEmpty) return S().thisFieldIsRequired;
    final digits = val.replaceAll(' ', '');
    if (digits.length < 16) return S().cardNumber16Digits;
    return null;
  }

  String? validateCVV(String? val) {
    if (!shouldValidate) return null;
    if (val == null || val.trim().isEmpty) return S().thisFieldIsRequired;
    if (val.length < 3) return S().cvv3Digits;
    return null;
  }

  String? validateExpiryDate(String? val) {
    if (!shouldValidate) return null;
    if (val == null || val.trim().isEmpty) return S().thisFieldIsRequired;

    if (val.length < 5) return S().invalidExpirationDate;

    final parts = val.split('/');
    if (parts.length != 2) return S().invalidExpirationDate;

    final month = int.tryParse(parts[0]);
    final year = int.tryParse(parts[1]);

    if (month == null || year == null || month < 1 || month > 12) {
      return S().invalidExpirationDate;
    }

    final now = DateTime.now();
    final currentYear = int.parse(now.year.toString().substring(2));
    final currentMonth = now.month;

    if (year < currentYear || (year == currentYear && month < currentMonth)) {
      return S().cardExpired;
    }

    return null;
  }
}
