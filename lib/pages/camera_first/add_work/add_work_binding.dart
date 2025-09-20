import 'package:get/get.dart';

import 'add_work_logic.dart';

class AddWorkBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddWorkLogic());
  }
}