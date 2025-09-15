import 'package:bloc/bloc.dart';

class PassToggleCubit extends Cubit<bool> {
  PassToggleCubit() : super(true);

  togglePasswordVisibility(bool toggle) {
    emit(toggle);
  }
}