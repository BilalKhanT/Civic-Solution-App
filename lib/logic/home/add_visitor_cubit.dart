import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:civic_solution_mobile/config/local/preferences/secure_preferences.dart';
import 'package:civic_solution_mobile/data/models/api/request/create_visitor_request.dart';
import 'package:flutter/material.dart';
import '../../data/repositories/visitor/visitor_repo.dart';
import 'add_visitor_state.dart';

class AddVisitorCubit extends Cubit<AddVisitorState> {
  AddVisitorCubit() : super(AddVisitorInitial());

  final VisitorRepository visitorRepo = VisitorRepository();

  final visitorNameController = TextEditingController();
  final licensePlateController = TextEditingController();

  final visitorNameFocusNode = FocusNode();
  final licensePlateFocusNode = FocusNode();

  String? selectedVisitorType;
  String? selectedVehicleType;

  final visitorTypeList = [
    "Guest",
    "Delivery",
    "Cab Driver",
    "Service Provider",
  ];

  final vehicleTypeList = ["Car", "Bike", "Pickup", "Rickshaw"];

  void changeVisitorType(String value) {
    selectedVisitorType = value;
    emit(AddVisitorLoading());
    emit(AddVisitorInitial());
  }

  void changeVehicleType(String value) {
    selectedVehicleType = value;
    emit(AddVisitorLoading());
    emit(AddVisitorInitial());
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
      final residentId = await SecurePreferences.instance.getUserId();
      final token = await SecurePreferences.instance.getToken();
      final req = CreateVisitorRequest(
        residentId: residentId ?? '',
        visitorName: visitorNameController.text.trim(),
        vehicleType: selectedVehicleType!,
        visitorType: selectedVisitorType!,
        licensePlate: licensePlateController.text.trim(),
      );
      final response = await visitorRepo.createVisitor(req, token ?? '');
      if (response.success && response.data != null) {
        emit(
          AddVisitorSuccess(
            'Successfully Added Visitor',
            response.message ??
                'Your visitor details have been successfully added',
            response.data!,
          ),
        );
      } else {
        emit(
          AddVisitorError(
            'Failed to Add Visitor',
            response.message ??
                'An error occurred while adding visitor details, please try again.',
          ),
        );
      }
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
