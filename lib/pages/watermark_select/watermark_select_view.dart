import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:watermark_camera/pages/watermark_select/watermark_select_item.dart';

import 'watermark_select_logic.dart';

class WatermarkSelectWidget extends GetView<WatermarkSelectLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Watermark select')),
      body: GridView.builder(
          padding: const EdgeInsets.all(15),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 168 / 127),
          itemCount: 4,
          itemBuilder: (_, index) {
            return index == 0
                ? Obx(() {
                    return WatermarkSelectItemOne(
                            selectedIndex: controller.watermark.value)
                        .gestures(onTap: () {
                      controller.watermark.value = index;
                      Get.back(result: index);
                    });
                  })
                : index == 1
                    ? Obx(() {
                        return WatermarkSelectItemTwo(
                                selectedIndex: controller.watermark.value)
                            .gestures(onTap: () {
                          controller.watermark.value = index;
                          Get.back(result: index);
                        });
                      })
                    : index == 2
                        ? Obx(() {
                            return WatermarkSelectItemThree(
                                    selectedIndex: controller.watermark.value)
                                .gestures(onTap: () {
                              controller.watermark.value = index;
                              Get.back(result: index);
                            });
                          })
                        : Obx(() {
                            return WatermarkSelectItemFour(
                                    selectedIndex: controller.watermark.value)
                                .gestures(onTap: () {
                              controller.watermark.value = index;
                              Get.back(result: index);
                            });
                          });
          }),
    );
  }
}
