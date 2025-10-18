part of 'property_cubit.dart';

sealed class PropertyState {
  const PropertyState();
}

final class PropertyInitial extends PropertyState {}

final class PropertyLoading extends PropertyState {}

final class PropertySuccess extends PropertyState {
  final List<Property> properties;
  
  PropertySuccess(this.properties);
}

final class PropertyFailure extends PropertyState {
  final String message;
  
  PropertyFailure(this.message);
}
