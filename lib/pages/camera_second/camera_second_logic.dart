
import 'dart:async';
import 'dart:typed_data';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:watermark_camera/db_camera/db_camera.dart';
import 'package:watermark_camera/db_camera/picture_entity.dart';
import 'package:watermark_camera/permission_manager.dart';

class CameraSecondLogic extends GetxController {

  DBCamera dbCamera = Get.find();

  Timer? _timer;

  var watermark = 0;
  LocationEntity? location;

  void startGetLocationTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
    location = await PermissionManager.getLocation();
    update();
    if (location != null) {
      _timer?.cancel();
      _timer = null;
    }
    });
  }

  void addData(Uint8List image) async {
    if (watermark != 1 && location == null) {
      Fluttertoast.showToast(msg: 'Please grant location permission to use this feature.');
      return;
    }
    await dbCamera.insertPicture(
      PictureEntity(id: 0, createdTime: DateTime.now(), image: image)
    );
    Fluttertoast.showToast(msg: 'Add success');
  }
  
  @override
  void onClose() {
    // TODO: implement onClose
    _timer?.cancel();
    _timer = null;
    super.onClose();
  }

}
