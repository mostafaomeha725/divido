import 'package:divido/core/widgets/bouncing_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class BackWidget extends StatelessWidget {
  const BackWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BounceIt(
      onPressed: () => GoRouter.of(context).pop(),
      child: Icon(Icons.chevron_left, size: 30.sp),
    );
  }
}
