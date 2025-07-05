import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/home/presentation/data/model/property_data_model.dart';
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
  const PropertyCard({super.key});

  @override
  State<PropertyCard> createState() => _PropertyCardState();
}

class _PropertyCardState extends State<PropertyCard> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  final List<PropertyDataModel> properties = [
    PropertyDataModel(
      image: Assets.passpord,
      title: 'Blissful Living Studio',
      bedrooms: 2,
      location: 'Cairo, Egypt',
      price: '1,546,000',
      investmentTerm: '10-16 M',
      totalReturn: '48.88%',
      netYield: '5.12%',
      annualizedReturn: '9.78%',
      investors: '164 investors',
      daysLeft: '18 days left',
      funded: '20% Funded',
    ),
    PropertyDataModel(
      image: Assets.passport,
      title: 'Downtown Luxury Loft',
      bedrooms: 3,
      location: 'Alexandria, Egypt',
      price: '2,120,000',
      investmentTerm: '8-12 M',
      totalReturn: '42.15%',
      netYield: '4.75%',
      annualizedReturn: '8.61%',
      investors: '250 investors',
      daysLeft: '10 days left',
      funded: '50% Funded',
    ),
  ];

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
    final data = properties[currentIndex];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9.r),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.25),
            offset: Offset(4.w, 9.h),
            blurRadius: 25.r,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              SizedBox(
                height: 180.h,
                child: PageView(
                  controller: _pageController,
                  children: properties
                      .map(
                        (e) => ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12.r),
                            topRight: Radius.circular(7.r),
                          ),
                          child: AppSVG(assetName: e.image),
                        ),
                      )
                      .toList(),
                ),
              ),
              Positioned(
                top: 16.h,
                left: 18.w,
                child: CustomHomeIcon(
                  assetName: Assets.coines,
                  text: 'High Yield',
                  text2: '',
                ),
              ),
              Positioned(
                top: 16.h,
                right: 18.w,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 15.r,
                  child: Icon(
                    Icons.bookmark_outline,
                    color: Colors.black,
                    size: 18.sp,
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
                    count: properties.length,
                    effect: WormEffect(
                      dotHeight: 8.r,
                      dotWidth: 8.r,
                      spacing: 6.w,
                      activeDotColor: Colors.white,
                      // ignore: deprecated_member_use
                      dotColor: Colors.white.withOpacity(0.5),
                    ),
                  ),
                ),
              ),
            ],
          ),
          12.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: AppText(data.title, style: font18w500),
          ),
          4.verticalSpace,
          LocationTextPropertyCard(
            bedroomsNumber: '${data.bedrooms}',
            location: data.location,
          ),
          22.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: InformationPropertyCard(data: data),
          ),
          22.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "EGP  ",
                    style: font12w700.copyWith(color: Color(0xffFF7000)),
                  ),
                  TextSpan(
                    text: data.price,
                    style: font18w700.copyWith(color: Color(0xffFF7000)),
                  ),
                ],
              ),
            ),
          ),
          8.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: LinePricePropertyCard(funded: data.funded),
          ),
          12.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TagIconPropertyCard(
                  text2: '',
                  assetName: Assets.investors,
                  text: data.investors,
                ),
                TagIconPropertyCard(
                  text2: '',
                  text: data.daysLeft,
                  assetName: Assets.clock,
                ),
                Row(
                  children: [
                    AppSVG(assetName: Assets.electric),
                    AppText(
                      ' ${data.funded}',
                      style: font14w400.copyWith(color: Color(0xffFF7000)),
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
                GoRouter.of(context).push(Routes.propertyScreen);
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
    );
  }
}
