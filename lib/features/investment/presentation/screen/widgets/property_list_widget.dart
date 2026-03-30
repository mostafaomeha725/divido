import 'package:divido/core/cache/preferences_storage.dart';
import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/di/services_locator.dart';
import 'package:divido/features/investment/presentation/cubit/available_properties_cubit.dart';
import 'package:divido/features/investment/presentation/screen/widgets/property_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PropertyListWidget extends StatelessWidget {
  const PropertyListWidget({super.key, required this.tabIndex});

  final int tabIndex;

  @override
  Widget build(BuildContext context) {
    if (tabIndex != 0) {
      return ListView.separated(
        padding: EdgeInsets.all(16.w),
        itemCount: 0,
        physics: const NeverScrollableScrollPhysics(),
        separatorBuilder: (_, _) => SizedBox(height: 16.h),
        itemBuilder: (_, _) => const SizedBox.shrink(),
      );
    }
    return BlocBuilder<
      AvailablePropertiesCubit,
      AvailablePropertiesState
    >(
      builder: (context, state) {
        if (state is AvailablePropertiesLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is AvailablePropertiesFailure) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Text(state.message),
            ),
          );
        }
        if (state is AvailablePropertiesSuccess) {
          final list = state.properties;
          if (list.isEmpty) {
            return const Center(
              child: Text('No properties available'),
            );
          }
          return ListView.separated(
            padding: EdgeInsets.all(16.w),
            itemCount: list.length,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (_, _) => SizedBox(height: 16.h),
            itemBuilder: (context, index) {
              final p = list[index];

              return PropertyCardWidget(
                id: p.id,
                image: Assets.propertyimage,
                title: p.title,
                location: sl<PreferencesStorage>().isEnglish()
                    ? p.region?.titleEn ?? ''
                    : p.region?.titleAr ?? '',

                amount: _formatAmount(p.investedAmount),
                percentage:
                    '${(p.netYield * 100).toStringAsFixed(1)}%',
                isUp: true,
                chartAsset: Assets.graphup,
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  static String _formatAmount(int amount) {
    if (amount >= 1000000) {
      return '${(amount / 1000000).toStringAsFixed(1)}M';
    }
    if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(1)}K';
    }
    return amount.toString();
  }
}
