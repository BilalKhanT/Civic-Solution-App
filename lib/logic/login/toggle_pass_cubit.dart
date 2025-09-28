import 'package:bloc/bloc.dart';
import 'package:civic_solution_mobile/logic/login/toggle_pass_state.dart';

class PassToggleCubit extends Cubit<PassToggleState> {
  PassToggleCubit() : super(TogglePasswordInitial());

  bool passwordToggle = true;
  bool confirmPasswordToggle = true;

  togglePasswordVisibility() {
    passwordToggle = !passwordToggle;
    emit(TogglePasswordInitial());
    emit(PasswordToggle(passwordToggle, confirmPasswordToggle));
  }

  toggleConfirmPasswordVisibility() {
    confirmPasswordToggle = !confirmPasswordToggle;
    emit(TogglePasswordInitial());
    emit(PasswordToggle(passwordToggle, confirmPasswordToggle));
  }
}