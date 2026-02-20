part of 'academy_stories_cubit.dart';

abstract class AcademyStoriesState extends Equatable {
  const AcademyStoriesState();

  @override
  List<Object?> get props => [];
}

class AcademyStoriesInitial extends AcademyStoriesState {}

class AcademyStoriesLoading extends AcademyStoriesState {}

class AcademyStoriesSuccess extends AcademyStoriesState {
  final List<AcademyStory> items;

  const AcademyStoriesSuccess({required this.items});

  @override
  List<Object?> get props => [items];
}

class AcademyStoriesFailure extends AcademyStoriesState {
  final String message;

  const AcademyStoriesFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
