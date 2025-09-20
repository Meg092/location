import 'package:get/get.dart';

import 'camera_filter_logic.dart';

class CameraFilterBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(
      CameraFilterLogic(),
      permanent: true,
    );
  }
}
