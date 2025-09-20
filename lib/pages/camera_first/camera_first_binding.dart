import 'package:get/get.dart';

import 'camera_first_logic.dart';

class CameraFirstBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CameraFirstLogic());
  }
}