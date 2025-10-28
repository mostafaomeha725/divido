part of 'reward_tier_cubit.dart';

abstract class RewardTierState extends Equatable {
  const RewardTierState();

  @override
  List<Object> get props => [];
}

class RewardTierInitial extends RewardTierState {}

class RewardTierLoading extends RewardTierState {}

class RewardTierSuccess extends RewardTierState {
  final TierData tierData;

  const RewardTierSuccess({required this.tierData});

  @override
  List<Object> get props => [tierData];
}

class RewardTierFailure extends RewardTierState {
  final String message;

  const RewardTierFailure({required this.message});

  @override
  List<Object> get props => [message];
}

class RewardsLoading extends RewardTierState {}

class RewardsSuccess extends RewardTierState {
  final RewardsData rewardsData;

  const RewardsSuccess({required this.rewardsData});

  @override
  List<Object> get props => [rewardsData];
}

class RewardsFailure extends RewardTierState {
  final String message;

  const RewardsFailure({required this.message});

  @override
  List<Object> get props => [message];
}
