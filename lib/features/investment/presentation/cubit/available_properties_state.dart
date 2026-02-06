part of 'available_properties_cubit.dart';

sealed class AvailablePropertiesState {
  const AvailablePropertiesState();
}

final class AvailablePropertiesInitial extends AvailablePropertiesState {}

final class AvailablePropertiesLoading extends AvailablePropertiesState {}

final class AvailablePropertiesSuccess extends AvailablePropertiesState {
  final List<AvailableProperty> properties;
  final AvailablePropertiesMeta meta;
  final int pendingCount;

  AvailablePropertiesSuccess(this.properties, this.meta,
      {this.pendingCount = 0});
}

final class AvailablePropertiesFailure extends AvailablePropertiesState {
  final String message;

  AvailablePropertiesFailure(this.message);
}
