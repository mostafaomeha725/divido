import 'package:divido/core/extensions/extensions.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/notification/data/model/notification_response.dart';
import 'package:divido/features/notification/data/repository/notification_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit(this.networkService)
    : super(NotificationInitial());

  final NetworkService networkService;

  Future<List<NotificationData>> getNotifications(int pageKey) async {
    emit(NotificationLoading());
    showLoading();

    final result = await NotificationRepository(
      networkService,
    ).getNotifications(pageKey);

    hideLoading();

    if (result.isRight()) {
      if (result.getRight()?.success == true &&
          result.getRight()?.data != null) {
        emit(
          NotificationSuccess(
            notifications: result.getRight()!.data!,
            meta: result.getRight()!.meta,
          ),
        );
        return result.getRight()!.data!.values.toList();
      } else {
        showError(result.getRight()!.message);
        emit(NotificationFailure(result.getRight()!.message));
        return [];
      }
    } else {
      showError(result.getLeft()!.message);
      emit(NotificationFailure(result.getLeft()!.message));
      return [];
    }
  }
}
