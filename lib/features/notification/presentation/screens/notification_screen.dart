import 'package:divido/features/notification/data/model/notification_response.dart';
import 'package:divido/features/notification/presentation/cubit/notification_cubit.dart';
import 'package:divido/features/notification/presentation/screens/widgets/notification_card.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() =>
      _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  late final _pagingController =
      PagingController<int, NotificationData>(
        getNextPageKey: (state) =>
            state.lastPageIsEmpty ? null : state.nextIntPageKey,
        fetchPage: (pageKey) {
          final cubit = context.read<NotificationCubit>();
          return cubit.getNotifications(pageKey);
        },
      );

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: AppbarProfile(istrue: false, text: S().notifications),
      ),
      body: PagingListener(
        controller: _pagingController,
        builder: (context, state, fetchNextPage) =>
            PagedListView<int, NotificationData>(
              state: state,
              fetchNextPage: fetchNextPage,
              builderDelegate: PagedChildBuilderDelegate(
                itemBuilder: (context, item, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: NotificationCard(
                      isRead: true,
                      notificationData: item,
                    ),
                  );
                },
                firstPageProgressIndicatorBuilder: (context) =>
                    SizedBox.shrink(),
              ),
            ),
      ),
    );
  }
}
