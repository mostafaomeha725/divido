import 'package:divido/core/cache/preferences_storage.dart';
import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/widgets/default_app_bar.dart';
import 'package:divido/features/investment/presentation/cubit/available_properties_cubit.dart';
import 'package:divido/features/investment/presentation/screen/widgets/property_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyPropertiesScreen extends StatelessWidget {
  const MyPropertiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl<AvailablePropertiesCubit>()..loadAvailableProperties(),
      child: Scaffold(
        appBar: DefaultAppBar(title: S().myProperties),
        body:
            BlocBuilder<
              AvailablePropertiesCubit,
              AvailablePropertiesState
            >(
              builder: (context, state) {
                if (state is AvailablePropertiesLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if (state is AvailablePropertiesFailure) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            state.message,
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 16.h),
                          TextButton(
                            onPressed: () => context
                                .read<AvailablePropertiesCubit>()
                                .loadAvailableProperties(),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                if (state is AvailablePropertiesSuccess) {
                  final list = state.properties;
                  if (list.isEmpty) {
                    return Center(child: Text(S().noSavedProperties));
                  }
                  return ListView.separated(
                    padding: EdgeInsets.all(16.w),
                    itemCount: list.length,
                    separatorBuilder: (_, _) =>
                        SizedBox(height: 16.h),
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
            ),
      ),
    );
  }

  String _formatAmount(int amount) {
    if (amount >= 1000000) {
      return '${(amount / 1000000).toStringAsFixed(1)}M';
    }
    if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(1)}K';
    }
    return amount.toString();
  }
}
