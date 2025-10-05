part of 'register_cubit.dart';

sealed class RegisterState {
  const RegisterState();
}

final class RegisterInitial extends RegisterState {}

final class RegisterLoading extends RegisterState {}

final class RegisterSuccess extends RegisterState {
  final String message;
  final String phoneNumber;
  final String countryCode;
  
  RegisterSuccess(this.message, this.phoneNumber, this.countryCode);
}

final class RegisterFailure extends RegisterState {
  final String message;
  RegisterFailure(this.message);
}
