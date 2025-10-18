part of 'setup_profile_cubit.dart';

sealed class SetupProfileState {
  const SetupProfileState();
}

final class SetupProfileInitial extends SetupProfileState {}

final class SetupProfileLoading extends SetupProfileState {}

final class SetupProfileSuccess extends SetupProfileState {
  final String message;

  const SetupProfileSuccess({required this.message});
}

final class SetupProfileFailure extends SetupProfileState {
  final String message;

  const SetupProfileFailure({required this.message});
}
