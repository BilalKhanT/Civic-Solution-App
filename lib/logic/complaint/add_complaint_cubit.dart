import 'package:bloc/bloc.dart';
import 'package:civic_solution_mobile/logic/complaint/add_complaint_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';

class AddComplaintCubit extends Cubit<AddComplaintState>{
  AddComplaintCubit() : super(AddComplaintInitial());

  final complaintSubjectController = TextEditingController();
  final complaintDescriptionController = TextEditingController();

  final complaintSubjectFocusNode = FocusNode();
  final complaintDescriptionFocusNode = FocusNode();

  List<XFile> attachments = [];


  void changeComplaintType(String value) {
    complaintSubjectController.text = value;
    emit(AddComplaintLoading());
    emit(AddComplaintForm());
  }

  void updateAttachments(List<XFile> newAttachments) {
    print('image capturing ${attachments.length}');
    attachments = newAttachments;
    emit(AddComplaintLoading());
    emit(AddComplaintForm());
  }

  Future<void> addComplaint() async {
    emit(AddComplaintLoading());
    await Future.delayed(Duration(seconds: 2));
  }
}