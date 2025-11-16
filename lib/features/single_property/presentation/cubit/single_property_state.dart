part of 'single_property_cubit.dart';

sealed class SinglePropertyState extends Equatable {
  const SinglePropertyState();

  @override
  List<Object> get props => [];
}

final class SinglePropertyInitial extends SinglePropertyState {}

final class SinglePropertyLoading extends SinglePropertyState {}

final class SinglePropertySuccess extends SinglePropertyState {
  final SingleProperty property;

  const SinglePropertySuccess({required this.property});

  @override
  List<Object> get props => [property];
}

final class SinglePropertyFailure extends SinglePropertyState {
  final String message;

  const SinglePropertyFailure({required this.message});

  @override
  List<Object> get props => [message];
}

final class FundingTimelineLoading extends SinglePropertyState {}

final class FundingTimelineSuccess extends SinglePropertyState {
  final List<FundingTimelineEvent> events;

  const FundingTimelineSuccess({required this.events});

  @override
  List<Object> get props => [events];
}

final class FundingTimelineFailure extends SinglePropertyState {
  final String message;

  const FundingTimelineFailure({required this.message});

  @override
  List<Object> get props => [message];
}

final class SimilarPropertiesLoading extends SinglePropertyState {}

final class SimilarPropertiesSuccess extends SinglePropertyState {
  final List<SimilarProperty> properties;

  const SimilarPropertiesSuccess({required this.properties});

  @override
  List<Object> get props => [properties];
}

final class SimilarPropertiesFailure extends SinglePropertyState {
  final String message;

  const SimilarPropertiesFailure({required this.message});

  @override
  List<Object> get props => [message];
}
