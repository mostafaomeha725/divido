part of 'register_cubit.dart';

sealed class RegisterState {
  const RegisterState();
}

final class RegisterInitial extends RegisterState {}

final class RegisterLoading extends RegisterState {}

final class RegisterSuccess extends RegisterState {
  final String message;
  final String phoneNumber;
  RegisterSuccess(this.message, this.phoneNumber);
}

final class RegisterFailure extends RegisterState {
  final String message;
  RegisterFailure(this.message);
}
