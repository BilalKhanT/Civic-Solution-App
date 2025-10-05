import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:civic_solution_mobile/logic/camera/camera_state.dart';
import 'package:camera/camera.dart';
import 'package:image_picker/image_picker.dart';

class CameraCubit extends Cubit<CameraState> {
  CameraCubit() : super(CameraInitial());

  CameraController? cameraController;
  late List<CameraDescription> cameras;
  bool isFront = false;
  XFile? image;

  Future<void> initializeCamera(bool isFrontCamera) async {
    emit(CameraLoading());
    try {
      isFront = isFrontCamera;
      cameras = await availableCameras();
      await _initializeCamera(isFrontCamera);
    } catch (e) {
      log('Camera Initialization Error: ${e.toString()}');
      emit(
        CameraError(
          'Image Capture Error',
          "Failed to load camera, please try again",
          true,
        ),
      );
    }
  }

  Future<void> _initializeCamera(bool useFrontCamera) async {
    final camera = cameras.firstWhere(
      (camera) =>
          camera.lensDirection ==
          (useFrontCamera
              ? CameraLensDirection.front
              : CameraLensDirection.back),
      orElse: () => cameras.first,
    );

    cameraController = CameraController(
      camera,
      ResolutionPreset.medium,
      imageFormatGroup: ImageFormatGroup.jpeg,
      enableAudio: false,
    );

    if (cameraController != null) {
      await cameraController!.initialize();
      await cameraController!.setFlashMode(FlashMode.off);
      await cameraController!.setFocusMode(FocusMode.auto);
      emit(CameraLoaded(cameraController!));
    } else {
      emit(
        CameraError(
          'Image Capture Error',
          "Failed to load camera, please try again",
          true,
        ),
      );
    }
  }

  Future<void> switchCamera() async {
    emit(CameraLoading());
    try {
      await cameraController?.dispose();
      isFront = !isFront;
      await _initializeCamera(isFront);
    } catch (e) {
      log('Camera Switch Error: ${e.toString()}');
      emit(
        CameraError(
          'Camera Switch Error',
          "Failed to switch camera, please try again",
          false,
        ),
      );
    }
  }

  Future<void> takePicture() async {
    if (image != null) {
      clearCapturedImage();
    }
    if (cameraController == null || !cameraController!.value.isInitialized) {
      log('Camera not initialized');
      emit(
        CameraError(
          'Camera Error',
          "Camera is not ready. Please try again.",
          false,
        ),
      );
    }

    if (cameraController!.value.isTakingPicture) {
      log('Already taking a picture');
    }

    try {
      final XFile cameraImage = await cameraController!.takePicture();
      image = cameraImage;
      emit(CameraSuccess());
      log('Picture taken: ${image?.path}');
    } catch (e) {
      log('Error taking picture: ${e.toString()}');
      emit(
        CameraError(
          'Image Capture Error',
          "Failed to capture image. Please try again.",
          false,
        ),
      );
    }
  }

  Future<void> pickImageFromGallery() async {
    try {
      if (image != null) {
        clearCapturedImage();
      }
      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        log('Image picked from gallery: ${pickedFile.path}');
        image = pickedFile;
        emit(CameraSuccess());
      } else {
        log('No image selected from gallery');
      }
    } catch (e) {
      log('Error picking image from gallery: ${e.toString()}');
      emit(
        CameraError(
          'Image Gallery Error',
          "Failed to pick image from gallery. Please try again.",
          false,
        ),
      );
    }
  }

  void clearCapturedImage() {
    image = null;
  }

  Future<void> dispose() async {
    await cameraController?.dispose();
    cameraController = null;
  }
}
