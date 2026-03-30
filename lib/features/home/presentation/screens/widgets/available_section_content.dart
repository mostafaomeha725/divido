import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/home/presentation/cubit/property_cubit.dart';
import 'package:divido/features/home/presentation/screens/widgets/house_card.dart';
import 'package:divido/features/home/presentation/screens/widgets/property_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AvailableSectionContent extends StatefulWidget {
  const AvailableSectionContent({
    super.key,
    required this.selectedIndex,
  });
  final int selectedIndex;

  @override
  State<AvailableSectionContent> createState() =>
      _AvailableSectionContentState();
}

class _AvailableSectionContentState
    extends State<AvailableSectionContent> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<PropertyCubit>()..getProperties(),
      child: BlocBuilder<PropertyCubit, PropertyState>(
        builder: (context, state) {
          return Column(
            children: [
              SizedBox(height: 24.h),
              HouseCard(),
              SizedBox(height: 24.h),
              AppText(
                S().properties,
                style: font18w700,
                textPadding: EdgeInsets.symmetric(horizontal: 28.w),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _buildPropertiesList(state),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPropertiesList(PropertyState state) {
    if (state is PropertyLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (state is PropertyFailure) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Icon(
                Icons.error_outline,
                size: 48.sp,
                color: Colors.red,
              ),
              SizedBox(height: 16.h),
              AppText(
                'Failed to load properties',
                style: font16w500.copyWith(color: Colors.red),
              ),
              SizedBox(height: 8.h),
              AppText(
                state.message,
                style: font14w400.copyWith(color: Colors.grey[600]),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    if (state is PropertySuccess) {
      if (state.properties.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Icon(
                  Icons.home_outlined,
                  size: 48.sp,
                  color: Colors.grey,
                ),
                SizedBox(height: 16.h),
                AppText(
                  'No properties available',
                  style: font16w500.copyWith(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        );
      }

      return Column(
        children: state.properties.map((property) {
          if (widget.selectedIndex == 0 && property.isActive) {
            return PropertyCard(property: property);
          }
          if (widget.selectedIndex == 1 && property.isFunded) {
            return PropertyCard(property: property);
          }
          if (widget.selectedIndex == 2 && !property.isActive) {
            return PropertyCard(property: property);
          }
          return SizedBox.shrink();
        }).toList(),
      );
    }

    return const SizedBox.shrink();
  }
}
