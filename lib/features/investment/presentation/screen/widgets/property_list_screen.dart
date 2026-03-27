import 'package:divido/core/theme/styles.dart';
import 'package:divido/features/investment/presentation/cubit/available_properties_cubit.dart';
import 'package:divido/features/investment/presentation/screen/widgets/property_list_widget.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PropertyListScreen extends StatefulWidget {
  const PropertyListScreen({super.key});

  @override
  State<PropertyListScreen> createState() => _PropertyListScreenState();
}

class _PropertyListScreenState extends State<PropertyListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.w),
          child:
              BlocBuilder<AvailablePropertiesCubit, AvailablePropertiesState>(
                buildWhen: (prev, curr) =>
                    curr is AvailablePropertiesSuccess ||
                    curr is AvailablePropertiesInitial ||
                    curr is AvailablePropertiesLoading,
                builder: (context, state) {
                  final availableCount = state is AvailablePropertiesSuccess
                      ? state.meta.total
                      : 0;
                  final pendingCount = state is AvailablePropertiesSuccess
                      ? state.pendingCount
                      : 0;
                  return TabBar(
                    controller: _tabController,
                    labelColor: const Color(0xFFFF7000),
                    unselectedLabelColor: const Color(0xff8A8A8A),
                    labelStyle: font16w500.copyWith(
                      fontSize: 16.sp,
                      fontFamily: "poppins",
                    ),
                    indicatorWeight: 2.5.h,
                    indicatorColor: const Color(0xFFFF7000),
                    tabs: [
                      Tab(text: '${S().statusActive} ($availableCount)'),
                      Tab(text: '${S().statusPending} ($pendingCount)'),
                    ],
                  );
                },
              ),
        ),
        SizedBox(height: 12.h),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              PropertyListWidget(tabIndex: 0),
              PropertyListWidget(tabIndex: 1),
            ],
          ),
        ),
      ],
    );
  }
}
