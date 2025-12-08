part of 'favorites_cubit.dart';

sealed class FavoritesState {
  const FavoritesState();
}

final class FavoritesInitial extends FavoritesState {}

final class FavoritesLoading extends FavoritesState {}

final class FavoritesSuccess extends FavoritesState {
  final List<Property> properties;

  const FavoritesSuccess(this.properties);
}

final class FavoritesFailure extends FavoritesState {
  final String message;

  const FavoritesFailure(this.message);
}
