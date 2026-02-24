part of 'academy_lessons_cubit.dart';

abstract class AcademyLessonsState extends Equatable {
  const AcademyLessonsState();

  @override
  List<Object?> get props => [];
}

class AcademyLessonsInitial extends AcademyLessonsState {}

class AcademyLessonsLoading extends AcademyLessonsState {}

class AcademyLessonsSuccess extends AcademyLessonsState {
  final List<AcademyLesson> items;
  final int completedCount;
  final int totalCount;

  const AcademyLessonsSuccess({
    required this.items,
    required this.completedCount,
    required this.totalCount,
  });

  @override
  List<Object?> get props => [items, completedCount, totalCount];
}

class AcademyLessonsFailure extends AcademyLessonsState {
  final String message;

  const AcademyLessonsFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
