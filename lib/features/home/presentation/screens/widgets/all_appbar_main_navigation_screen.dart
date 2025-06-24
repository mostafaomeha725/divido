import 'package:divido/features/home/presentation/screens/widgets/home_appbar.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/wallet_appbar.dart';
import 'package:flutter/material.dart';

PreferredSizeWidget? buildMainAppBar(int currentIndex) {
  switch (currentIndex) {
    case 0:
      return AppBar(automaticallyImplyLeading: false, title: HomeAppbar());
    case 1:
      return AppBar(
        backgroundColor: Color(0XFFEBEBEB),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: WalletAppbar(),
      );
    case 2:
      return AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Investments'),
      );
    case 3:
      return AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Rewards'),
      );
    case 4:
      return AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Profile'),
      );
    default:
      return null;
  }
}
