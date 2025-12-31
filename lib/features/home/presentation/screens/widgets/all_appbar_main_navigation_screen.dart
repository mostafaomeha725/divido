import 'package:divido/features/home/presentation/screens/widgets/home_appbar.dart';
import 'package:flutter/material.dart';

PreferredSizeWidget? buildMainAppBar(int currentIndex) {
  switch (currentIndex) {
    case 0:
      return AppBar(
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        title: HomeAppbar(),
      );
    default:
      return null;
  }
}
