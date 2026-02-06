part of 'referral_stats_cubit.dart';

sealed class ReferralStatsState {
  const ReferralStatsState();
}

final class ReferralStatsInitial extends ReferralStatsState {}

final class ReferralStatsLoading extends ReferralStatsState {}

final class ReferralStatsSuccess extends ReferralStatsState {
  final ReferralStatsData data;

  ReferralStatsSuccess(this.data);
}

final class ReferralStatsFailure extends ReferralStatsState {
  final String message;

  ReferralStatsFailure(this.message);
}
