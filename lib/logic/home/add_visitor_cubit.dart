import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:civic_solution_mobile/config/local/preferences/secure_preferences.dart';
import 'package:civic_solution_mobile/config/utils/app_utils.dart';
import 'package:civic_solution_mobile/data/models/api/request/create_visitor_request.dart';
import 'package:civic_solution_mobile/data/models/api/response/create_visitor_response.dart';
import 'package:civic_solution_mobile/data/models/ui/visitor_ui_model.dart';
import 'package:flutter/material.dart';
import '../../data/repositories/visitor/visitor_repo.dart';
import 'add_visitor_state.dart';

class AddVisitorCubit extends Cubit<AddVisitorState> {
  AddVisitorCubit() : super(AddVisitorInitial());

  final VisitorRepository visitorRepo = VisitorRepository();

  final visitorNameController = TextEditingController();
  final dateController = TextEditingController();
  final licensePlateController = TextEditingController();

  final visitorNameFocusNode = FocusNode();
  final dateFocusNode = FocusNode();
  final licensePlateFocusNode = FocusNode();

  String? selectedVisitorType;
  String? selectedVehicleType;

  String mapImageToVisitorType(String visitorType) {
    switch (visitorType) {
      case 'Food Delivery':
        return 'assets/images/food-delivery.png';
      case 'Personal Guests':
        return 'assets/images/personal-guest.png';
      case 'Home Staff':
        return 'assets/images/home-staff.png';
      case 'Ride Pickup':
        return 'assets/images/ride-pickup.png';
      case 'Site Labour':
        return 'assets/images/site-labour.png';
      case 'Home Repairs':
        return 'assets/images/home-repair.png';
      case 'Parcel Delivery':
        return 'assets/images/parcel-delivery.png';
      case 'Service Visits':
        return 'assets/images/service-visits.png';

      default:
        return 'assets/images/food-delivery.png';
    }
  }

  String mapVehicleTypeToApiValue(String uiTitle) {
    switch (uiTitle) {
      case 'Car':
        return 'Car';
      case 'Bike':
        return 'Bike';
      case 'Rickshaw':
        return 'Rickshaw';
      case 'Pickup/Truck':
        return 'Pickup';
      case 'No Vehicle':
        return 'No Vehicle';
      default:
        return uiTitle;
    }
  }

  bool isVehicleTypeSelected(String uiTitle) {
    if (selectedVehicleType == null) return false;
    final apiValue = mapVehicleTypeToApiValue(uiTitle);
    return selectedVehicleType == apiValue;
  }

  void changeVisitorType(String value) {
    selectedVisitorType = value;
    emit(AddVisitorLoading());
    dateController.text = AppUtils.getCurrentDate();
    emit(AddVisitorForm());
  }

  void changeVehicleType(String value) {
    selectedVehicleType = mapVehicleTypeToApiValue(value);
    emit(AddVisitorLoading());
    emit(AddVisitorForm());
  }

  void clearController() {
    visitorNameController.clear();
    licensePlateController.clear();
    selectedVisitorType = null;
    selectedVehicleType = null;
  }

  Future<void> addVisitor() async {
    emit(AddVisitorLoading());
    try {
      await Future.delayed(Duration(seconds: 2));
      emit(
        AddVisitorSuccess(
          'Visitor Pass Generated',
          'Your visitor pass for ${visitorNameController.text.trim()} has been successfully generated',
          VisitorUiModel(
            id: '',
            visitorName: visitorNameController.text.trim(),
            vehicleType: selectedVehicleType!,
            visitorType: selectedVisitorType!,
            licensePlate: licensePlateController.text.trim(),
            date: dateController.text.trim(),
            entryCode: '18175',
            image: mapImageToVisitorType(selectedVisitorType!),
          ),
        ),
      );
      // final residentId = await SecurePreferences.instance.getUserId();
      // final token = await SecurePreferences.instance.getToken();
      // final req = CreateVisitorRequest(
      //   residentId: residentId ?? '',
      //   visitorName: visitorNameController.text.trim(),
      //   vehicleType: selectedVehicleType!,
      //   visitorType: selectedVisitorType!,
      //   licensePlate: licensePlateController.text.trim(),
      //   date: dateController.text.trim(),
      // );
      // final response = await visitorRepo.createVisitor(req, token ?? '');
      // if (response.success && response.data != null) {
      //   emit(
      //     AddVisitorSuccess(
      //       'Successfully Added Visitor',
      //       response.message ??
      //           'Your visitor details have been successfully added',
      //       response.data!,
      //     ),
      //   );
      // } else {
      //   emit(
      //     AddVisitorError(
      //       'Failed to Add Visitor',
      //       response.message ??
      //           'An error occurred while adding visitor details, please try again.',
      //     ),
      //   );
      // }
    } catch (e) {
      log('Visitor Cubit Add Error: ${e.toString()}');
      emit(
        AddVisitorError(
          'Failed to Add Visitor',
          'An error occurred while adding visitor details, please try again.',
        ),
      );
    }
  }

  @override
  Future<void> close() {
    visitorNameController.dispose();
    licensePlateController.dispose();
    licensePlateFocusNode.dispose();
    visitorNameFocusNode.dispose();
    return super.close();
  }
}
