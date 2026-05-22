
class RegisterState {
  final bool showPassword;
  final bool showConfirmPassword;

  const RegisterState({
    this.showPassword = false,
    this.showConfirmPassword = false,
  });

  RegisterState copyWith({
    bool? showPassword,
    bool? showConfirmPassword,
  }) {
    return RegisterState(
      showPassword: showPassword ?? this.showPassword,
      showConfirmPassword: showConfirmPassword ?? this.showConfirmPassword,
    );
  }
}