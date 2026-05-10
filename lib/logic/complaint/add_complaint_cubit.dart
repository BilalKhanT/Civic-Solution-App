import 'package:bloc/bloc.dart';
import 'package:civic_solution_mobile/config/utils/app_utils.dart';
import 'package:civic_solution_mobile/data/models/ui/complaint_ui_model.dart';
import 'package:civic_solution_mobile/logic/complaint/add_complaint_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';

class AddComplaintCubit extends Cubit<AddComplaintState> {
  AddComplaintCubit() : super(AddComplaintInitial());

  final complaintSubjectController = TextEditingController();
  final complaintDescriptionController = TextEditingController();

  final complaintSubjectFocusNode = FocusNode();
  final complaintDescriptionFocusNode = FocusNode();

  List<XFile> attachments = [];

  String mapImageToComplaintType(String visitorType) {
    switch (visitorType) {
      case 'Water Supply':
        return 'assets/images/food-delivery.png';
      case 'Electricity Issue':
        return 'assets/images/personal-guest.png';
      case 'Security Concern':
        return 'assets/images/home-staff.png';
      case 'Noise Complaint':
        return 'assets/images/ride-pickup.png';
      case 'Cleanliness Issue':
        return 'assets/images/site-labour.png';
      case 'Maintenance':
        return 'assets/images/home-repair.png';
      case 'Parking Issue':
        return 'assets/images/parcel-delivery.png';
      case 'Other Issues':
        return 'assets/images/service-visits.png';

      default:
        return 'assets/images/food-delivery.png';
    }
  }

  void changeComplaintType(String value) {
    if (value == 'Other Issues') {
      complaintSubjectController.text = '';
    } else {
      complaintSubjectController.text = value;
    }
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
    emit(
      AddComplaintSuccess(
        ComplaintUiModel(
          id: '',
          category: complaintSubjectController.text.trim(),
          description: complaintDescriptionController.text.trim(),
          date: AppUtils.getCurrentDate(),
          totalImages: attachments,
          image: mapImageToComplaintType(
            complaintSubjectController.text.trim(),
          ),
        ),
      ),
    );
  }
}
