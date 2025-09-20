import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:watermark_camera/main.dart';

import 'camera_first_logic.dart';

class CameraFirstWidget extends GetView<CameraFirstLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Work'),
      ),
      body: GetBuilder<CameraFirstLogic>(init: CameraFirstLogic(),builder: (logic) {
        return SafeArea(
            child: <Widget>[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            child: <Widget>[
              TableCalendar(
                firstDay: DateTime.utc(2010, 10, 16),
                lastDay: DateTime.utc(2030, 3, 14),
                focusedDay: DateTime.now(),
                calendarFormat: controller.calendarFormat,
                onFormatChanged: (format) {
                  if (controller.calendarFormat != format) {
                    controller.calendarFormat = format;
                    controller.update();
                  }
                },
                currentDay: controller.currentDate,
                calendarStyle: CalendarStyle(
                  defaultTextStyle: const TextStyle(color: Colors.white),
                  todayDecoration: BoxDecoration(
                      color: primaryColor, shape: BoxShape.circle),
                ),
                onDaySelected: (selectedDay, focusedDay) {
                  controller.currentDate = selectedDay;
                  controller.update();
                },
              ),
              Container(
                      width: double.infinity,
                      height: 50,
                      alignment: Alignment.center,
                      child: const Text(
                        'Add work',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ))
                  .decorated(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(12))
                  .marginOnly(top: 10)
                  .gestures(onTap: () {
                Get.toNamed('/camera_add_work',
                        arguments: controller.currentDate)
                    ?.then((_) {
                  controller.getData();
                });
              })
            ].toColumn(),
          ).decorated(
              color: const Color(0xff313131),
              borderRadius: const BorderRadius.all(Radius.circular(12))),
          const SizedBox(
            height: 10,
          ),
          Expanded(
              child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            child: <Widget>[
              const Text(
                'Work records',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              Divider(height: 20, color: Colors.grey[300]),
              Expanded(child: Obx(() {
                return controller.list.isEmpty
                    ? Center(
                        child: <Widget>[
                          Image.asset(
                            'assets/icon0.png',
                            fit: BoxFit.cover,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text(
                            'No work records',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          )
                        ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                      )
                    : ListView.builder(
                        itemCount: controller.list.length,
                        itemBuilder: (_, index) {
                          final entity = controller.list[index];
                          return <Widget>[
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.memory(
                                entity.image,
                                width: 77,
                                height: 77,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Expanded(
                                child: <Widget>[
                              <Widget>[
                                Image.asset(
                                  'assets/icon2.png',
                                  fit: BoxFit.cover,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Expanded(
                                    child: Text(
                                  entity.address,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      overflow: TextOverflow.ellipsis),
                                ))
                              ].toRow(),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                entity.content,
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 12),
                              )
                            ].toColumn(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start))
                          ].toRow(crossAxisAlignment: CrossAxisAlignment.start).marginOnly(bottom: 10);
                        });
              }))
            ].toColumn(),
          ).decorated(
                  color: const Color(0xff313131),
                  borderRadius: const BorderRadius.all(Radius.circular(12))))
        ].toColumn().marginAll(15));
      }),
    );
  }
}
