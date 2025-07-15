import 'package:divido/features/investment/presentation/screen/widgets/customize_top_card.dart';
import 'package:divido/features/investment/presentation/screen/widgets/view_portfolio_amount_details_bottom_card.dart';
import 'package:divido/features/investment/presentation/screen/widgets/view_portfolio_amount_details_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ViewPortfolioAmountDetailsScreenBody extends StatefulWidget {
  const ViewPortfolioAmountDetailsScreenBody({super.key});

  @override
  State<ViewPortfolioAmountDetailsScreenBody> createState() =>
      _ViewPortfolioAmountDetailsScreenBodyState();
}

class _ViewPortfolioAmountDetailsScreenBodyState
    extends State<ViewPortfolioAmountDetailsScreenBody> {
  final GlobalKey _topKey = GlobalKey();
  final GlobalKey _bottomKey = GlobalKey();

  double topHeight = 0;
  double bottomHeight = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final topBox = _topKey.currentContext?.findRenderObject() as RenderBox?;
      final bottomBox =
          _bottomKey.currentContext?.findRenderObject() as RenderBox?;

      if (mounted) {
        setState(() {
          topHeight = topBox?.size.height ?? 0;
          bottomHeight = bottomBox?.size.height ?? 0;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: (topHeight > 0 && bottomHeight > 0)
              ? EdgeInsets.only(top: topHeight, bottom: bottomHeight)
              : EdgeInsets.zero,
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                children: const [
                  ViewPortfolioAmountDetailsCard(),
                  ViewPortfolioAmountDetailsCard(),
                  ViewPortfolioAmountDetailsCard(),
                  ViewPortfolioAmountDetailsCard(),
                  ViewPortfolioAmountDetailsCard(),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: KeyedSubtree(key: _topKey, child: CustomizeTopCard()),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: KeyedSubtree(
            key: _bottomKey,
            child: ViewPortfolioAmountDetailsBottomCard(),
          ),
        ),
      ],
    );
  }
}
