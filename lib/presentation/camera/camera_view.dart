import 'package:civic_solution_mobile/config/utils/app_utils.dart';
import 'package:civic_solution_mobile/logic/camera/camera_cubit.dart';
import 'package:civic_solution_mobile/logic/camera/camera_state.dart';
import 'package:civic_solution_mobile/presentation/camera/widgets/bottom_camera_btns.dart';
import 'package:civic_solution_mobile/presentation/camera/widgets/camera_close_btn.dart';
import 'package:civic_solution_mobile/presentation/camera/widgets/camera_preview.dart';
import 'package:civic_solution_mobile/presentation/camera/widgets/camera_shutter_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CameraView extends StatelessWidget {
  const CameraView({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CameraCubit>();
    final colorScheme = Theme.of(context).colorScheme;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (!didPop) {
          await cubit.dispose();
          if (context.mounted) {
            context.pop();
          }
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: BlocConsumer<CameraCubit, CameraState>(
          listener: (context, state) async {
            if (state is CameraError) {
              AppUtils.showToast(context, colorScheme, state.errorTitle, state.errorMsg, true);
              if (state.canPop) {
                await cubit.dispose();
                if (context.mounted) {
                  context.pop();
                }
              }
            } else if (state is CameraSuccess) {
              await cubit.dispose();
              if (context.mounted) {
                context.pop();
              }
            }
          },
          builder: (context, state) {
            if (state is CameraLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.black),
              );
            } else if (state is CameraLoaded) {
              return SafeArea(
                child: Stack(
                  children: <Widget>[
                    CustomCameraPreview(camera: state.camera),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        CameraCloseButton(cubit: cubit),
                        Expanded(child: SizedBox()),
                        CameraShutterButton(cubit: cubit),
                        BottomCameraButtons(cubit: cubit),
                      ],
                    ),
                  ],
                ),
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
