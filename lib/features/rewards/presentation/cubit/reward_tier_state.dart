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
