part of 'single_property_cubit.dart';

sealed class SinglePropertyState extends Equatable {
  const SinglePropertyState();

  @override
  List<Object> get props => [];
}

final class SinglePropertyInitial extends SinglePropertyState {}
