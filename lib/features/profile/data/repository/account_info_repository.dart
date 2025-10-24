import 'package:dartz/dartz.dart';
import 'package:divido/core/error/failure.dart';
import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/features/profile/data/model/account_info_response.dart';

class AccountInfoRepository {
  final NetworkService networkService;

  AccountInfoRepository(this.networkService);

  Future<Either<Failure, AccountInfoResponse>>
  getAccountInfo() async {
    final response = await networkService.getData(
      endPoint: EndPoints.profile,
    );

    return response.fold((failure) => Left(failure), (data) {
      try {
        final accountInfoResponse = AccountInfoResponse.fromJson(
          data,
        );
        return Right(accountInfoResponse);
      } catch (e) {
        return Left(Failure('Failed to parse account info response'));
      }
    });
  }
}
