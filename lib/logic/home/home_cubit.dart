import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:civic_solution_mobile/config/utils/app_utils.dart';
import 'package:civic_solution_mobile/data/models/api/response/create_visitor_response.dart';
import 'package:civic_solution_mobile/data/models/ui/home_ui_model.dart';
import 'package:civic_solution_mobile/data/models/ui/visitor_ui_model.dart';
import 'package:civic_solution_mobile/logic/home/home_state.dart';
import 'package:share_plus/share_plus.dart';
import '../../config/local/preferences/secure_preferences.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final List<VisitorUiModel> visitorList = [];
  bool dataFetched = false;
  HomeUiModel? userData;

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

  Future<void> loadHomeData() async {
    emit(HomeLoading());
    try {
      // api call
      if (!dataFetched) {
        // await Future.delayed(Duration(milliseconds: 2));
        userData = HomeUiModel(
          homeNumber: SecurePreferences.instance.homeNumberCached,
          homeCode: SecurePreferences.instance.homeCodeCached,
          street: SecurePreferences.instance.streetCached,
          society: SecurePreferences.instance.societyCached,
          currentDate: AppUtils.getCurrentDate(),
        );
        dataFetched = true;
      }
      if (userData != null) {
        emit(HomeLoaded(userData!, visitorList));
      } else {
        dataFetched = false;
        emit(
          HomeError(
            'Data not Available',
            'Sorry for inconvenience. Failed to load data, please try again.',
          ),
        );
      }
    } catch (e) {
      log('Home Cubit Error: $e');
    }
  }

  void appendVisitorList(VisitorUiModel data) {
    emit(HomeLoading());
    visitorList.insert(0, data);
    loadHomeData();
  }

  VisitorUiModel mapVisitorToUiModel(Visitor data) {
    return VisitorUiModel(
      id: data.id,
      visitorName: data.visitorName,
      vehicleType: data.vehicleType,
      visitorType: data.visitorType,
      licensePlate: data.licensePlate,
      date: data.date,
      entryCode: data.entryCode,
      image: mapImageToVisitorType(data.visitorType),
    );
  }

  Future<void> shareVisitorAccess(String entryCode, String visitorName) async {
    const double latitude = 24.952013;
    const double longitude = 67.174130;
    final String mapsUrl = 'https://maps.google.com/?q=$latitude,$longitude';

    final message =
        '''
🏡 Falcon New Malir Visitor Access

${'Visitor: $visitorName\n'}
Entry Code: $entryCode

📍 Location:
$mapsUrl

Please show this code at the gate.  
Thank you!
''';

    try {
      await SharePlus.instance.share(ShareParams(text: message));
    } catch (e) {
      log('Share failed: $e');
    }
  }
}
