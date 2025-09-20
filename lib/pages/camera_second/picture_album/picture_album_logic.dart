import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:watermark_camera/db_camera/db_camera.dart';
import 'package:watermark_camera/db_camera/picture_entity.dart';

class PictureAlbumLogic extends GetxController {

  DBCamera dbCamera = Get.find();

  var list = <PictureEntity>[].obs;

  void getData() async {
    list.value = await dbCamera.getPictureAllData();
  }

  void saveImage(PictureEntity entity) async {
    final result = await ImageGallerySaver.saveImage(
      entity.image,
      name: 'local_image_${DateTime.now()}',
    );
    if (result['isSuccess']) {
      Fluttertoast.showToast(msg: 'Save success');
    } else {
      Fluttertoast.showToast(msg: 'Save failed');
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    getData();
    super.onInit();
  }

}
