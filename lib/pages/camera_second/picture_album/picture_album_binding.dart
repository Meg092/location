import 'package:get/get.dart';

import 'picture_album_logic.dart';

class PictureAlbumBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PictureAlbumLogic());
  }
}