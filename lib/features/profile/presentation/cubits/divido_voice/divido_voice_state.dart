part of 'divido_voice_cubit.dart';

abstract class DividoVoiceState extends Equatable {
  const DividoVoiceState();

  @override
  List<Object?> get props => [];
}

class DividoVoiceInitial extends DividoVoiceState {}

class DividoVoiceLoading extends DividoVoiceState {}

class DividoVoiceSuccess extends DividoVoiceState {
  final DividoVoicesData data;

  const DividoVoiceSuccess({required this.data});

  @override
  List<Object?> get props => [data];
}

class DividoVoiceFailure extends DividoVoiceState {
  final String message;

  const DividoVoiceFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
