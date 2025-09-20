import 'package:get/get.dart';

class WatermarkSelectLogic extends GetxController {

  var watermark = 0.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    watermark.value = Get.arguments;
    super.onInit();
  }

}
