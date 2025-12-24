class AuthState {}

class AuthInitialState extends AuthState {}

class AuthLoadingState extends AuthState {}

class AuthSuccessState extends AuthState {
  final String? role;

  AuthSuccessState({this.role});
}

class AuthFailureState extends AuthState {
  final String error;

  AuthFailureState(this.error);
}


class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}

class OtpSentSuccess extends AuthState {}

class OtpVerifiedSuccess extends AuthState {}

class RegisterSuccess extends AuthState {}
