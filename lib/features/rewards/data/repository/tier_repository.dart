import 'package:dartz/dartz.dart';
import 'package:divido/core/error/failure.dart';
import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/features/rewards/data/model/rewards_response.dart';
import 'package:divido/features/rewards/data/model/tier_response.dart';

class TierRepository {
  final NetworkService networkService;

  TierRepository(this.networkService);

  Future<Either<Failure, TierResponse>> getMyTier() async {
    final response = await networkService.getData(
      endPoint: EndPoints.rewardsTier,
    );

    return response.fold((failure) => Left(failure), (data) {
      try {
        final tierResponse = TierResponse.fromJson(data);
        return Right(tierResponse);
      } catch (e) {
        return Left(Failure(e.toString()));
      }
    });
  }

  Future<Either<Failure, RewardsResponse>> getRewards() async {
    final response = await networkService.getData(
      endPoint: EndPoints.rewards,
    );

    return response.fold((failure) => Left(failure), (data) {
      try {
        final rewardsResponse = RewardsResponse.fromJson(data);
        return Right(rewardsResponse);
      } catch (e) {
        return Left(Failure(e.toString()));
      }
    });
  }
}
