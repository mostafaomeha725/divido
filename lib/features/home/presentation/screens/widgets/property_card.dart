import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/extensions/ext.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_image.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/bouncing_widgets.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/home/presentation/data/model/property_data_model.dart';
import 'package:divido/features/home/presentation/data/model/property_response.dart';
import 'package:divido/features/home/presentation/screens/widgets/custom_icon_home.dart';
import 'package:divido/features/home/presentation/screens/widgets/information_property_card.dart';
import 'package:divido/features/home/presentation/screens/widgets/line_price_property_card.dart';
import 'package:divido/features/home/presentation/screens/widgets/location_text_property_card.dart';
import 'package:divido/features/home/presentation/screens/widgets/tag_icon_property_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PropertyCard extends StatefulWidget {
  const PropertyCard({
    super.key,
    this.issaved = false,
    this.property,
  });
  final bool issaved;
  final Property? property;

  @override
  State<PropertyCard> createState() => _PropertyCardState();
}

class _PropertyCardState extends State<PropertyCard> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  // final List<PropertyDataModel> properties = [
  //   PropertyDataModel(
  //     image: Assets.passpord,
  //     title: 'Blissful Living Studio',
  //     bedrooms: 2,
  //     location: 'Cairo, Egypt',
  //     price: '1,546,000',
  //     investmentTerm: '10-16 M',
  //     totalReturn: '48.88%',
  //     netYield: '5.12%',
  //     annualizedReturn: '9.78%',
  //     investors: '164 investors',
  //     daysLeft: '18 days left',
  //     funded: '20% Funded',
  //   ),
  //   PropertyDataModel(
  //     image: Assets.passport,
  //     title: 'Downtown Luxury Loft',
  //     bedrooms: 3,
  //     location: 'Alexandria, Egypt',
  //     price: '2,120,000',
  //     investmentTerm: '8-12 M',
  //     totalReturn: '42.15%',
  //     netYield: '4.75%',
  //     annualizedReturn: '8.61%',
  //     investors: '250 investors',
  //     daysLeft: '10 days left',
  //     funded: '50% Funded',
  //   ),
  // ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      int newIndex = _pageController.page!.round();
      if (newIndex != currentIndex) {
        setState(() {
          currentIndex = newIndex;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // final data = properties[currentIndex];

    return Material(
      elevation: 0,
      borderRadius: BorderRadius.circular(20.r),
      color: Colors.white,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: const Color(0xFFE6E6E6),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20.r),
                  ),
                  child: SizedBox(
                    height: 180.h,
                    child: PageView(
                      controller: _pageController,
                      children:
                          widget.property?.images
                              .map((e) => AppImage(imageUrl: e.image))
                              .toList() ??
                          [],
                    ),
                  ),
                ),
                Positioned(
                  top: 16.h,
                  left: 18.w,
                  child: CustomHomeIcon(
                    assetName: widget.property?.strategy.icon ?? '',
                    backgroundColor: widget.property?.strategy.color
                        .toColor(),
                    // .withValues(alpha: 0.9),
                    borderColor: widget.property?.strategy.color
                        .toColor(),
                    text: widget.property?.strategy.title ?? '',
                    text2: '',
                  ),
                ),
                Positioned(
                  top: 16.h,
                  right: 18.w,
                  child: BounceIt(
                    onPressed: () {},
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 16.r,
                      child: Icon(
                        widget.issaved
                            ? Icons.bookmark
                            : Icons.bookmark_outline,
                        color: widget.issaved
                            ? Color(0xffFF7000)
                            : Colors.black,
                        size: 18.sp,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 16.h,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: SmoothPageIndicator(
                      controller: _pageController,
                      count: widget.property?.images.length ?? 0,
                      effect: WormEffect(
                        dotHeight: 8.r,
                        dotWidth: 8.r,
                        spacing: 6.w,
                        activeDotColor: Colors.white,
                        dotColor: Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            12.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: AppText(
                widget.property?.title ?? '',
                style: font18w500,
              ),
            ),
            4.verticalSpace,
            LocationTextPropertyCard(
              bedroomsNumber: widget.property?.beds ?? '0',
              location: widget.property?.region.title ?? '1',
            ),
            22.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: InformationPropertyCard(
                data: PropertyDataModel(
                  image: '',
                  title: '',
                  bedrooms: 0,
                  location: '',
                  price: '',
                  investmentTerm:
                      widget.property?.investmentTerm ?? '',
                  totalReturn:
                      widget.property?.yearlyInvestmentReturn
                          .toString() ??
                      '0',
                  netYield:
                      widget.property?.netYield.toString() ?? '0',
                  annualizedReturn:
                      widget.property?.annualCapitalGrowth
                          .toString() ??
                      '0',
                  investors: '',
                  daysLeft: '',
                  funded: '',
                ),
              ),
            ),

            22.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: "EGP  ",
                      style: font12w700.copyWith(
                        color: Color(0xffFF7000),
                      ),
                    ),
                    TextSpan(
                      text:
                          widget.property?.price.toStringAsFixed(0) ??
                          '0',
                      style: font18w700.copyWith(
                        color: Color(0xffFF7000),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            8.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: LinePricePropertyCard(
                percentageFunded: 0,

                /// TODO: change to percentage funded
                funded: widget.property?.isFunded == true
                    ? 'Funded'
                    : 'Not Funded',
              ),
            ),
            12.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TagIconPropertyCard(
                    text2: ' ${S().investor}',
                    assetName: Assets.investors,
                    text:
                        widget.property?.investorCount.toString() ??
                        '0',
                  ),
                  TagIconPropertyCard(
                    text2: ' ${S().daysLeft}',
                    text:
                        widget.property?.daysLeft?.toStringAsFixed(
                          0,
                        ) ??
                        '0',
                    assetName: Assets.clock,
                  ),
                  Row(
                    children: [
                      AppSVG(assetName: Assets.electric),
                      AppText(
                        '${widget.property?.yearlyInvestmentReturn}% ${S().funded}',
                        style: font14w400.copyWith(
                          color: Color(0xffFF7000),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            16.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: AppButton(
                text: S().investNow,
                onPressed: () {
                  GoRouter.of(context).push(
                    Routes.propertyScreen,
                    extra: widget.property?.id,
                  );
                },
                height: 36.h,
                textSize: 14.sp,
                textWeight: FontWeight.w500,
                color: Color(0xffFF7000),
              ),
            ),
            18.verticalSpace,
          ],
        ),
      ),
    );
  }
}
