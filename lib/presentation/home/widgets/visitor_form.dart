import 'package:civic_solution_mobile/config/utils/app_utils.dart';
import 'package:civic_solution_mobile/logic/home/add_visitor_cubit.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/vehicle_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../config/global/app_global.dart';
import '../../widgets/cstm_flat_btn.dart';
import '../../widgets/cstm_text_field.dart';
import '../../widgets/cstm_text_label.dart';

class VisitorForm extends StatelessWidget {
  final ColorScheme colorScheme;
  final AddVisitorCubit cubit;
  final bool isLoading;
  const VisitorForm({
    super.key,
    required this.colorScheme,
    required this.cubit,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    return Form(
      key: formKey,
      child: Column(
        children: <Widget>[
          CustomTextLabel(
            colorScheme: colorScheme,
            textAlignment: Alignment.centerLeft,
            labelText: 'What\'s their name?',
          ),
          SizedBox(height: screenHeight * 0.01),
          CustomTextField(
            isDense: true,
            hintText: 'Type their full name',
            focusNode: cubit.visitorNameFocusNode,
            obscureText: false,
            controller: cubit.visitorNameController,
            editable: !isLoading,
            prefixIcon: Padding(
              padding: EdgeInsets.all(screenWidth * 0.025),
              child: SvgPicture.asset('assets/svgs/person.svg'),
            ),
            validatorFunction: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Name is required';
              }
              if (value.trim().length < 3) {
                return 'Name must be at least 3 characters';
              }
              return null;
            },
            colorScheme: colorScheme,
          ),
          SizedBox(height: screenHeight * 0.03),
          CustomTextLabel(
            colorScheme: colorScheme,
            textAlignment: Alignment.centerLeft,
            labelText: 'What\'s their vehicle number?',
          ),
          SizedBox(height: screenHeight * 0.01),
          CustomTextField(
            isDense: true,
            hintText: 'Enter plate number',
            focusNode: cubit.licensePlateFocusNode,
            obscureText: false,
            controller: cubit.licensePlateController,
            editable: !isLoading,
            prefixIcon: Padding(
              padding: EdgeInsets.all(screenWidth * 0.03),
              child: SvgPicture.asset('assets/svgs/license.svg'),
            ),
            validatorFunction: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Vehicle number is required';
              }

              final plateRegex = RegExp(r'^[A-Z0-9\- ]{4,15}$', caseSensitive: false);
              if (!plateRegex.hasMatch(value.trim())) {
                return 'Enter a valid vehicle number';
              }

              return null;
            },
            colorScheme: colorScheme,
          ),
          SizedBox(height: screenHeight * 0.03),
          CustomTextLabel(
            colorScheme: colorScheme,
            textAlignment: Alignment.centerLeft,
            labelText: 'How will they arrive?',
          ),
          SizedBox(height: screenHeight * 0.01),
          Row(
            children: [
              VehicleChip(
                isSelected: cubit.isVehicleTypeSelected('Car'),
                colorScheme: colorScheme,
                image: '🚗',
                title: 'Car',
                onPress: () => cubit.changeVehicleType('Car'),
              ),
              SizedBox(width: screenWidth * 0.04),
              VehicleChip(
                isSelected: cubit.isVehicleTypeSelected('Bike'),
                colorScheme: colorScheme,
                image: '🏍',
                title: 'Bike',
                onPress: () => cubit.changeVehicleType('Bike'),
              ),
              SizedBox(width: screenWidth * 0.04),
              VehicleChip(
                isSelected: cubit.isVehicleTypeSelected('Rickshaw'),
                colorScheme: colorScheme,
                image: '🛺',
                title: 'Rickshaw',
                onPress: () => cubit.changeVehicleType('Rickshaw'),
              ),
            ],
          ),
          SizedBox(height: screenHeight * 0.015),
          Row(
            children: [
              VehicleChip(
                isSelected: cubit.isVehicleTypeSelected('No Vehicle'),
                colorScheme: colorScheme,
                image: '🚶',
                title: 'No Vehicle',
                onPress: () => cubit.changeVehicleType('No Vehicle'),
              ),
              SizedBox(width: screenWidth * 0.04),
              VehicleChip(
                isSelected: cubit.isVehicleTypeSelected('Pickup/Truck'),
                colorScheme: colorScheme,
                image: '🚚',
                title: 'Pickup/Truck',
                onPress: () => cubit.changeVehicleType('Pickup/Truck'),
              ),
            ],
          ),
          SizedBox(height: screenHeight * 0.03),
          CustomTextLabel(
            colorScheme: colorScheme,
            textAlignment: Alignment.centerLeft,
            labelText: 'When are they coming?',
          ),
          SizedBox(height: screenHeight * 0.01),
          GestureDetector(
            onTap: () async {
              final DateTime? pickedDate = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 365)),
                builder: (context, child) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: colorScheme.copyWith(
                        primary: colorScheme.primary,
                        onPrimary: colorScheme.scrim,
                        surface: colorScheme.surface,
                        onSurface: colorScheme.primary,
                      ),
                    ),
                    child: child!,
                  );
                },
              );
              if (pickedDate != null) {
                cubit.dateController.text = AppUtils.formatDateTime(pickedDate);
              }
            },
            child: AbsorbPointer(
              child: CustomTextField(
                isDense: true,
                hintText: 'Select a date',
                focusNode: cubit.dateFocusNode,
                obscureText: false,
                controller: cubit.dateController,
                editable: false,
                prefixIcon: Padding(
                  padding: EdgeInsets.all(screenWidth * 0.025),
                  child: SvgPicture.asset('assets/svgs/calendar.svg'),
                ),
                validatorFunction: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Date is required';
                  }
                  return null;
                },
                colorScheme: colorScheme,
              ),
            ),
          ),
          SizedBox(height: screenHeight * 0.05),
          CustomFlatButton(
            btnColor: colorScheme.primary,
            textColor: colorScheme.scrim,
            onPress: () {
              if (formKey.currentState?.validate() ?? false) {
                cubit.addVisitor();
              }
            },
            text: 'Generate Visitor Pass',
            isLoading: isLoading,
            isDisabled: false,
          ),
        ],
      ),
    );
  }
}
