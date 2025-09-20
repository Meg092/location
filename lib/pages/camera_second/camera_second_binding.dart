import 'package:get/get.dart';

import 'camera_second_logic.dart';

class CameraSecondBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CameraSecondLogic());
  }
}