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
