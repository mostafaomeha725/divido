import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:intl/intl.dart';
import '/core/cache/preferences_storage.dart';
import '/core/di/services_locator.dart';

extension DoubleExtensions on double {
  String customRound(int places) {
    num mod = pow(10.0, places);
    return ((this * mod).round().toDouble() / mod).toStringAsFixed(places);
  }
}

extension StringExtensions on String {
  int toInt() {
    return int.tryParse(this) ?? 0;
  }

  String customRound(int places) {
    if (isEmpty) {
      return "";
    }
    num mod = pow(10.0, places);
    return ((double.parse(this) * mod).round().toDouble() / mod)
        .toStringAsFixed(places);
  }

  String reformatTime() {
    return "${substring(0, 2)}:${substring(2, 4)}";
  }

  String n() {
    return replaceAll("\\n", "\n");
  }

  String toNamedDate() {
    final date = DateTime.parse(this);
    return DateFormat.yMMMMd(
      sl<PreferencesStorage>().getCurrentLanguage(),
    ).format(date);
  }
}

extension StringsExtensionNull on String? {
  bool isNullOrEmpty() {
    return this == null || this == '';
  }
}

extension EitherExtension<L, R> on Either<L, R> {
  R? getRight() => fold<R?>((_) => null, (r) => r);

  L? getLeft() => fold<L?>((l) => l, (_) => null);

  bool isRight() => getRight() != null;

  bool isLeft() => getLeft() != null;
}

extension ListExtension<T> on List<T>? {
  bool isEmptyOrNull() {
    return this == null || this!.isEmpty;
  }

  bool isNotEmptyOrNull() {
    return this == null || this!.isNotEmpty;
  }
}

// extension EitherX<L, R> on Either<L, R> {
//   R asRight() => (this as Right).value; //
//   L asLeft() => (this as Left).value;
// }
