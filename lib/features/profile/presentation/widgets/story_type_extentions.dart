import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';

enum StoryType { success, passiveIncome, newbieGuide }

extension StoryTypeExtension on StoryType {
  bool get showPlay => this == StoryType.success;

  bool get showFavorite => this == StoryType.passiveIncome;

  String get tagText {
    switch (this) {
      case StoryType.success:
        return S().successStories;
      case StoryType.passiveIncome:
        return S().passiveIncome;
      case StoryType.newbieGuide:
        return S().newbieGuide;
    }
  }

  Color get tagColor {
    switch (this) {
      case StoryType.success:
        return const Color(0xffFF7A00);
      case StoryType.passiveIncome:
        return const Color(0xffBDBDBD);
      case StoryType.newbieGuide:
        return const Color(0xffEA580C);
    }
  }
}
