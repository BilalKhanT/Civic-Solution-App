import 'package:civic_solution_mobile/data/models/ui/home_ui_model.dart';
import 'package:civic_solution_mobile/data/models/ui/visitor_ui_model.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/api/response/create_visitor_response.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final HomeUiModel home;
  final List<VisitorUiModel> visitors;

  const HomeLoaded(this.home, this.visitors);

  @override
  List<Object?> get props => [home, visitors];
}

class HomeError extends HomeState {
  final String errorTitle;
  final String errorMsg;

  const HomeError(this.errorTitle, this.errorMsg);

  @override
  List<Object?> get props => [errorTitle, errorMsg];
}
