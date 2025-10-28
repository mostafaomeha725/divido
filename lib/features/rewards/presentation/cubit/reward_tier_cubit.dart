import 'package:divido/core/extensions/extensions.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/rewards/data/model/rewards_response.dart';
import 'package:divido/features/rewards/data/model/tier_response.dart';
import 'package:divido/features/rewards/data/repository/tier_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'reward_tier_state.dart';

class RewardTierCubit extends Cubit<RewardTierState> {
  RewardTierCubit(this.networkService) : super(RewardTierInitial());

  final NetworkService networkService;

  Future<void> getMyTier() async {
    emit(RewardTierLoading());
    showLoading();

    final result = await TierRepository(networkService).getMyTier();

    hideLoading();

    if (result.isRight()) {
      if (result.getRight()?.success == true &&
          result.getRight()?.data != null) {
        emit(RewardTierSuccess(tierData: result.getRight()!.data!));
      } else {
        final errorMessage = result.getRight()!.message;
        showError(errorMessage);
        emit(RewardTierFailure(message: errorMessage));
      }
    } else {
      final errorMessage =
          result.getLeft()?.message ?? 'An error occurred';
      showError(errorMessage);
      emit(RewardTierFailure(message: errorMessage));
    }
  }

  Future<void> getRewards() async {
    emit(RewardsLoading());
    showLoading();

    final result = await TierRepository(networkService).getRewards();

    hideLoading();

    if (result.isRight()) {
      if (result.getRight()?.success == true &&
          result.getRight()?.data != null) {
        emit(RewardsSuccess(rewardsData: result.getRight()!.data!));
      } else {
        final errorMessage = result.getRight()!.message;
        showError(errorMessage);
        emit(RewardsFailure(message: errorMessage));
      }
    } else {
      final errorMessage =
          result.getLeft()?.message ?? 'An error occurred';
      showError(errorMessage);
      emit(RewardsFailure(message: errorMessage));
    }
  }
}
