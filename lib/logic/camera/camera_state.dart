import 'package:camera/camera.dart';
import 'package:equatable/equatable.dart';

sealed class CameraState extends Equatable {
  const CameraState();

  @override
  List<Object?> get props => [];
}

class CameraInitial extends CameraState {}

class CameraLoading extends CameraState {}

class CameraLoaded extends CameraState {
  final CameraController camera;

  const CameraLoaded(this.camera);

  @override
  List<Object?> get props => [camera];
}

class CameraSuccess extends CameraState {}

class CameraError extends CameraState {
  final String errorTitle;
  final String errorMsg;
  final bool canPop;

  const CameraError(this.errorTitle, this.errorMsg, this.canPop);

  @override
  List<Object?> get props => [errorTitle, errorMsg, canPop];
}