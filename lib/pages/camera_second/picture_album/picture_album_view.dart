import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:watermark_camera/permission_manager.dart';

import 'picture_album_logic.dart';

class PictureAlbumWidget extends GetView<PictureAlbumLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Picture album'),
      ),
      body: Obx(() {
        return controller.list.isEmpty
            ? const Center(
                child: Text(
                'No data',
                style: TextStyle(color: Colors.white),
              ))
            : GridView.builder(
                padding: const EdgeInsets.all(15),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,childAspectRatio: 0.8),
                itemCount: controller.list.length,
                itemBuilder: (_, index) {
                  final entity = controller.list[index];
                  return <Widget>[
                    Image.memory(
                      entity.image,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                        top: 6,
                        right: 6,
                        child: const Icon(
                          Icons.save,
                          size: 25,
                          color: Colors.white,
                        ).gestures(onTap: () async {
                          final status =
                              await PermissionManager.getStoragePermission();
                          if (status) {
                            controller.saveImage(entity);
                          }
                        }))
                  ].toStack();
                });
      }),
    );
  }
}
