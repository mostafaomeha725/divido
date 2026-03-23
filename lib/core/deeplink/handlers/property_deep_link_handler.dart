import 'package:divido/core/deeplink/deep_link_handler.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/utils/safe_print.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PropertyDeepLinkHandler implements IDeepLinkHandler {
  final BuildContext context;

  PropertyDeepLinkHandler(this.context);

  @override
  bool canHandle(Uri uri) => uri.path.contains('property');

  @override
  void handle(String id) {
    safePrint('PropertyDeepLinkHandler: $id');

    if (id.isEmpty) return;

    context.push(Routes.propertyScreen, extra: id);
  }
}
