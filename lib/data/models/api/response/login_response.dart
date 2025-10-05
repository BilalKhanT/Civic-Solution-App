class LoginResponse {
  final bool success;
  final User? user;
  final String? token;
  final String? message;
  final String? error;

  const LoginResponse({
    required this.success,
    this.user,
    this.token,
    this.message,
    this.error,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      success: json['success'] ?? false,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      token: json['token'],
      message: json['message'],
      error: json['error'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'user': user?.toJson(),
      'token': token,
      'message': message,
      'error': error,
    };
  }
}

class User {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phoneNumber;
  final Cnic cnic;
  final String role;
  final bool isPOC;
  final House house;
  final List<Vehicle> vehicle;
  final ProfileImage profileImg;
  final String deviceID;
  final bool isFirstLogin;
  final String createdAt;
  final String updatedAt;

  const User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
    required this.cnic,
    required this.role,
    required this.isPOC,
    required this.house,
    required this.vehicle,
    required this.profileImg,
    required this.deviceID,
    required this.isFirstLogin,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      cnic: Cnic.fromJson(json['cnic'] ?? {}),
      role: json['role'] ?? '',
      isPOC: json['isPOC'] ?? false,
      house: House.fromJson(json['house'] ?? {}),
      vehicle:
          (json['vehicle'] as List<dynamic>?)
              ?.map((v) => Vehicle.fromJson(v as Map<String, dynamic>))
              .toList() ??
          [],
      profileImg: ProfileImage.fromJson(json['profileImg'] ?? {}),
      deviceID: json['deviceID'] ?? '',
      isFirstLogin: json['isFirstLogin'] ?? false,
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phoneNumber': phoneNumber,
      'cnic': cnic.toJson(),
      'role': role,
      'isPOC': isPOC,
      'house': house.toJson(),
      'vehicle': vehicle.map((v) => v.toJson()).toList(),
      'profileImg': profileImg.toJson(),
      'deviceID': deviceID,
      'isFirstLogin': isFirstLogin,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class Cnic {
  final String cnicNumber;
  final String dob;
  final String gender;
  final String doe;
  final String permanentAddress;

  const Cnic({
    required this.cnicNumber,
    required this.dob,
    required this.gender,
    required this.doe,
    required this.permanentAddress,
  });

  factory Cnic.fromJson(Map<String, dynamic> json) {
    return Cnic(
      cnicNumber: json['cnicNumber'] ?? '',
      dob: json['dob'] ?? '',
      gender: json['gender'] ?? '',
      doe: json['doe'] ?? '',
      permanentAddress: json['permanentAddress'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cnicNumber': cnicNumber,
      'dob': dob,
      'gender': gender,
      'doe': doe,
      'permanentAddress': permanentAddress,
    };
  }
}

class House {
  final String type;
  final String number;

  const House({required this.type, required this.number});

  factory House.fromJson(Map<String, dynamic> json) {
    return House(type: json['type'] ?? '', number: json['number'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'type': type, 'number': number};
  }
}

class Vehicle {
  final String plateNo;
  final String type;

  const Vehicle({required this.plateNo, required this.type});

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(plateNo: json['plateNo'] ?? '', type: json['type'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'plateNo': plateNo, 'type': type};
  }
}

class ProfileImage {
  final String path;
  final String id;

  const ProfileImage({required this.path, required this.id});

  factory ProfileImage.fromJson(Map<String, dynamic> json) {
    return ProfileImage(
      path: json['imagePath'] ?? '',
      id: json['imageId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'imagePath': path, 'imageId': id};
  }
}
