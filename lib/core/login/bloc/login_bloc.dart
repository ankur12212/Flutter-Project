import 'package:flutter_bloc/flutter_bloc.dart';

class LoginEvent {}
class LoginSubmitted extends LoginEvent {
  final String email;
  final String password;
  LoginSubmitted(this.email, this.password);
}

class LoginState {
  final bool isValidEmail;
  final bool isValidPassword;
  final String? errorMessage;
  LoginState({this.isValidEmail = true, this.isValidPassword = true, this.errorMessage});
}

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginState()) {
    on<LoginSubmitted>((event, emit) {
      final emailValid = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(event.email);
      final passwordValid = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$')
          .hasMatch(event.password);

      if (!emailValid) {
        emit(LoginState(isValidEmail: false, isValidPassword: passwordValid, errorMessage: "Invalid Email"));
      } else if (!passwordValid) {
        emit(LoginState(isValidEmail: emailValid, isValidPassword: false, errorMessage: "Weak Password"));
      } else {
        emit(LoginState(isValidEmail: true, isValidPassword: true));
      }
    });
  }
}
