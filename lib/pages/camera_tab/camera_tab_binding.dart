import 'package:get/get.dart';

import '../camera_first/camera_first_logic.dart';
import '../camera_second/camera_second_logic.dart';

import 'camera_tab_logic.dart';

class CameraTabBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CameraTabLogic());
    Get.lazyPut(() => CameraFirstLogic());
    Get.lazyPut(() => CameraSecondLogic());
  }
}