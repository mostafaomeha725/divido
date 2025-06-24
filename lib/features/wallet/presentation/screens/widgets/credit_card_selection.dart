import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/apple_pay_view_widget.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/bank_view_widget.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/card_tab_bar.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/card_view_widget.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreditCardSelection extends StatefulWidget {
  const CreditCardSelection({super.key});

  @override
  State<CreditCardSelection> createState() => _CreditCardSelectionState();
}

class _CreditCardSelectionState extends State<CreditCardSelection> {
  int selectedCardIndex = 0;

  final List<Map<String, dynamic>> cards = [
    {
      'image': Assets.mastercardLogo,
      'name': 'Kiroles Adel Azmy',
      'number': '0886',
      'expiry': '03/30',
    },
    {
      'image': Assets.mastercardLogo,
      'name': 'Kiroles Adel Azmy',
      'number': '0886',
      'expiry': '03/30',
    },
    {
      'image': Assets.visaLogo,
      'name': 'Kiroles Adel',
      'number': '0886',
      'expiry': '03/30',
    },
  ];

  final List<String> tabs = [S().card, S().bank, S().applePay];
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CardTabsBar(
          tabs: tabs,
          selectedIndex: selectedTab,
          onTabSelected: (i) => setState(() => selectedTab = i),
        ),
        SizedBox(height: 20.h),
        if (selectedTab == 0)
          CardListView(
            cards: cards,
            selectedIndex: selectedCardIndex,
            onCardTap: (i) => setState(() => selectedCardIndex = i),
          )
        else if (selectedTab == 1)
          const BankView()
        else if (selectedTab == 2)
          const ApplePayView(),
      ],
    );
  }
}
