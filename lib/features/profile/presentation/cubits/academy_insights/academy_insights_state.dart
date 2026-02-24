part of 'academy_insights_cubit.dart';

abstract class AcademyInsightsState extends Equatable {
  const AcademyInsightsState();

  @override
  List<Object?> get props => [];
}

class AcademyInsightsInitial extends AcademyInsightsState {}

class AcademyInsightsLoading extends AcademyInsightsState {}

class AcademyInsightsSuccess extends AcademyInsightsState {
  final List<AcademyInsightItem> featured;
  final List<AcademyInsightItem> items;

  const AcademyInsightsSuccess({
    required this.featured,
    required this.items,
  });

  @override
  List<Object?> get props => [featured, items];
}

class AcademyInsightsFailure extends AcademyInsightsState {
  final String message;

  const AcademyInsightsFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
