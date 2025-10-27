import 'package:dartz/dartz.dart';
import 'package:divido/core/error/failure.dart';
import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/features/notification/data/model/notification_response.dart';

class NotificationRepository {
  final NetworkService networkService;

  NotificationRepository(this.networkService);

  Future<Either<Failure, NotificationResponse>> getNotifications(
    int pageKey,
  ) async {
    final response = await networkService.getData(
      endPoint: EndPoints.notifications,
      queryParameters: {'page': pageKey},
    );

    return response.fold((failure) => Left(failure), (data) {
      try {
        final notificationResponse = NotificationResponse.fromJson(
          data,
        );
        return Right(notificationResponse);
      } catch (e) {
        return Left(Failure(e.toString()));
      }
    });
  }
}
