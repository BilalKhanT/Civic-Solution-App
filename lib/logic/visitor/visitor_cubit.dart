import 'package:bloc/bloc.dart';
import 'package:civic_solution_mobile/data/repositories/visitor/visitor_repo.dart';
import 'package:civic_solution_mobile/logic/visitor/visitor_state.dart';

class VisitorCubit extends Cubit<VisitorState> {
  VisitorCubit() : super(VisitorInitial());

  final VisitorRepository visitorRepo = VisitorRepository();
}