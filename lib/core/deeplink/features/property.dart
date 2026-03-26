import 'package:divido/core/cache/preferences_storage.dart';
import 'package:divido/core/deeplink/deep_link_share.dart';
import 'package:divido/core/deeplink/message_builder.dart';
import 'package:divido/core/di/services_locator.dart';
import 'package:share_plus/share_plus.dart';

class PropertyDeepLink implements DeepLinkShare {
  final DeepLinkMessageBuilder messageBuilder;

  PropertyDeepLink({required this.messageBuilder});

  @override
  void share({
    required String merchantName,
    required String propertyId,
  }) {
    final deepLink =
        'https://app.projectdivido.com/property/$propertyId';

    final message = messageBuilder.build(
      sl<PreferencesStorage>().getCurrentLanguage(),
      merchantName,
      deepLink,
    );

    SharePlus.instance.share(ShareParams(text: message));
  }
}

class ReelArabicMessageStrategy implements MessageStrategy {
  @override
  String buildMessage(String merchantName, String deepLink) {
    return '''
فرصة استثمار عقاري 🏡

أشارك معكم وحدة عقارية متاحة حالياً عبر تطبيق استثمار عقاري، بموقع مميز وعائد جيد.

📊 التفاصيل من هنا:
$deepLink''';
  }
}

class ReelEnglishMessageStrategy implements MessageStrategy {
  @override
  String buildMessage(String merchantName, String deepLink) {
    return '''
Real Estate Investment Opportunity 🏡

Sharing a real estate unit available on an investment platform, with a great location and solid returns.

📊 Check details here:
$deepLink''';
  }
}
