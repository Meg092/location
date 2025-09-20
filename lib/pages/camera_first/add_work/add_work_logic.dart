import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter_cupertino_datetime_picker/flutter_cupertino_datetime_picker.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:watermark_camera/db_camera/db_camera.dart';
import 'package:watermark_camera/db_camera/work_entity.dart';
import 'package:watermark_camera/permission_manager.dart';

class AddWorkLogic extends GetxController {
  DBCamera dbCamera = Get.find<DBCamera>();

  Uint8List? image;

  DateTime createdTime = Get.arguments;
  String createdTimeStr = '';

  LocationEntity? address;
  String content = '';

  Future<void> pickImages() async {
    try {
      final pickedFile = await ImagePicker().pickImage(
        source: ImageSource.camera,
        imageQuality: 90,
        maxWidth: 1024,
      );
      if (pickedFile != null) {
        image = await pickedFile.readAsBytes();
        update();
      }
    } catch (e) {
      Fluttertoast.showToast(
          msg:
              'There is a problem with selecting the picture. Please try again by choosing another one');
    }
  }

  void timeSelect(BuildContext context) {
    DatePicker.showDatePicker(context,
        maxDateTime: DateTime.now(),
        minDateTime: DateTime(2020, 1, 1), onConfirm: (date, list) {
      createdTime = date;
      createdTimeStr = DateFormat('MM/dd/yyyy').format(date);
      update();
    });
  }

  void addData() async {
    if (image == null) {
      Fluttertoast.showToast(msg: 'Please select a picture');
      return;
    }
    if (address == null) {
      Fluttertoast.showToast(msg: 'Please enter the address');
      return;
    }
    if (content.isEmpty) {
      Fluttertoast.showToast(msg: 'Please enter the content');
      return;
    }
    if (address == null) {
      Fluttertoast.showToast(msg: 'Please obtain the location');
      return;
    }
    await dbCamera.insertWork(WorkEntity(
        id: 0,
        createdTime: createdTime,
        image: image!,
        address: address!.address,
        content: content));
    Fluttertoast.showToast(msg: 'Added successfully');
    Get.back();
  }


  @override
  void onInit() {
    // TODO: implement onInit
    createdTimeStr = DateFormat('MM/dd/yyyy').format(createdTime);
    super.onInit();
  }
}
