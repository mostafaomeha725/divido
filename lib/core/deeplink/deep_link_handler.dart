import 'package:divido/core/utils/safe_print.dart';

abstract class IDeepLinkHandler {
  bool canHandle(Uri uri);
  void handle(String id);
}

class DeepLinkCoordinator {
  final List<IDeepLinkHandler> handlers;

  DeepLinkCoordinator(this.handlers);

  void handle(Uri uri) {
    for (final handler in handlers) {
      if (handler.canHandle(uri)) {
        handler.handle(uri.pathSegments.last);
        return;
      }
    }

    safePrint('No handler found for: $uri');
  }
}
