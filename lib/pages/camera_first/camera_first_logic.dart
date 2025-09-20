

import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:watermark_camera/db_camera/db_camera.dart';

import '../../db_camera/work_entity.dart';

class CameraFirstLogic extends GetxController {

  DBCamera dbCamera = Get.find<DBCamera>();

  CalendarFormat calendarFormat = CalendarFormat.week;
  var currentDate = DateTime.now();

  var list = <WorkEntity>[].obs;

  void getData() async {
    list.value = await dbCamera.getWorkAllData();
  }



  @override
  void onInit() {
    // TODO: implement onInit
    getData();
    super.onInit();
  }

}
