import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/deeplink/deep_link_handler.dart';
import 'package:divido/core/deeplink/handlers/property_deep_link_handler.dart';
import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/utils/safe_print.dart';
import 'package:divido/features/home/presentation/screens/home_screen.dart';
import 'package:divido/features/home/presentation/screens/widgets/all_appbar_main_navigation_screen.dart';
import 'package:divido/features/home/presentation/screens/widgets/icon_main_navigation_screen.dart';
import 'package:divido/features/investment/presentation/cubit/calculator_with_net_cubit.dart';
import 'package:divido/features/investment/presentation/screen/investment_screen.dart';
import 'package:divido/features/profile/presentation/cubits/favorites/favorites_cubit.dart';
import 'package:divido/features/profile/presentation/screen/profile_screen.dart';
import 'package:divido/features/rewards/presentation/cubit/reward_tier_cubit.dart';
import 'package:divido/features/rewards/presentation/screen/rewards_screen.dart';
import 'package:divido/features/single_property/presentation/cubit/investment_cubit.dart';
import 'package:divido/features/wallet/presentation/screens/wallet_screen.dart';
import 'package:divido/generated/l10n.dart';
import 'package:divido/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Global key to access [MainNavigationScreen] state from other screens.
/// Use [MainNavigationScreenState.goToTab] to switch tabs, e.g.:
/// `mainNavigationKey.currentState?.goToTab(1);`
final GlobalKey<MainNavigationScreenState> mainNavigationKey =
    GlobalKey<MainNavigationScreenState>();

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      MainNavigationScreenState();
}

class MainNavigationScreenState extends State<MainNavigationScreen> {
  void handleDeppLink() {
    final coordinator = DeepLinkCoordinator([
      PropertyDeepLinkHandler(context),
    ]);

    appLinks.uriLinkStream.listen((uri) {
      safePrint("DeepLink: $uri");
      coordinator.handle(uri);
    });
  }

  @override
  void initState() {
    super.initState();
    handleDeppLink();
  }

  int _currentIndex = 0;

  /// Switch to tab by index (0: Home, 1: Wallet, 2: Investment, 3: Rewards, 4: Profile).
  void goToTab(int index) {
    if (index >= 0 &&
        index < _screens.length &&
        index != _currentIndex) {
      setState(() => _currentIndex = index);
    }
  }

  final List<Widget> _screens = [
    BlocProvider(
      create: (context) => sl<FavoritesCubit>(),
      child: HomeScreen(),
    ),
    WalletScreen(),
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<InvestmentCubit>()),
        BlocProvider(
          create: (context) => sl<CalculatorWithNetCubit>(),
        ),
      ],
      child: InvestmentScreen(),
    ),
    BlocProvider(
      create: (context) => sl<RewardTierCubit>()
        ..getMyTier()
        ..getRewards(),
      child: RewardsScreen(),
    ),
    ProfileScreen(),
  ];

  String getTabIcon(int index, String active, String inactive) {
    return _currentIndex == index ? active : inactive;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildMainAppBar(_currentIndex),
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, -1),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (value) => setState(() => _currentIndex = value),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.orange,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: font12w400.copyWith(
            color: Color(0xffFF7000),
          ),
          unselectedLabelStyle: font12w400.copyWith(
            color: Color(0xff282828),
          ),
          showUnselectedLabels: true,
          items: [
            BottomNavigationBarItem(
              icon: IconMainNavigationScreen(
                assetName: getTabIcon(
                  0,
                  Assets.homeOrange,
                  Assets.home,
                ),
              ),
              label: S().home,
            ),
            BottomNavigationBarItem(
              icon: IconMainNavigationScreen(
                assetName: getTabIcon(
                  1,
                  Assets.walletOrange,
                  Assets.wallet,
                ),
              ),
              label: S().wallet,
            ),
            BottomNavigationBarItem(
              icon: IconMainNavigationScreen(
                assetName: getTabIcon(
                  2,
                  Assets.investimentsOrange,
                  Assets.investiments,
                ),
              ),
              label: S().investments,
            ),
            BottomNavigationBarItem(
              icon: IconMainNavigationScreen(
                assetName: getTabIcon(
                  3,
                  Assets.rewardsOrange,
                  Assets.rewards,
                ),
              ),
              label: S().rewards,
            ),
            BottomNavigationBarItem(
              icon: IconMainNavigationScreen(
                assetName: getTabIcon(
                  4,
                  Assets.userOrange,
                  Assets.user,
                ),
              ),
              label: S().profile,
            ),
          ],
        ),
      ),
    );
  }
}
