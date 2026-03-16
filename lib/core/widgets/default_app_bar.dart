import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '/core/cache/preferences_storage.dart';
import '/core/di/services_locator.dart';
import '/core/theme/styles.dart';

class DefaultAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const DefaultAppBar({
    super.key,
    required this.title,
    this.actions,
    this.enableBack = true,
    this.centerTitle = true,
    this.elevation,
  });

  final String title;
  final List<Widget>? actions;
  final bool enableBack;
  final double? elevation;
  final bool? centerTitle;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: centerTitle,
      elevation: elevation,
      leading: enableBack
          ? IconButton(
              onPressed: () => context.pop(),
              icon: Transform.flip(
                flipX: sl<PreferencesStorage>().isEnglish(),
                child: Icon(
                  Directionality.of(context) == TextDirection.ltr
                      ? Icons.arrow_forward_ios
                      : Icons.arrow_back_ios_new_rounded,
                  color: Colors.black,
                ),
              ),
            )
          : null,
      title: Text(title, style: font18w700),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
