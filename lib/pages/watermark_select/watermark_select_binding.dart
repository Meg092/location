import 'package:get/get.dart';

import 'watermark_select_logic.dart';

class WatermarkSelectBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WatermarkSelectLogic());
  }
}