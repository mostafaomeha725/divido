abstract class MessageStrategy {
  String buildMessage(String merchantName, String deepLink);
}

class DeepLinkMessageBuilder {
  final Map<String, MessageStrategy> _strategies;

  DeepLinkMessageBuilder(this._strategies);

  String build(String languageCode, String merchantName, String deepLink) {
    final strategy = _strategies[languageCode] ?? _strategies['ar']!;
    return strategy.buildMessage(merchantName, deepLink);
  }
}
