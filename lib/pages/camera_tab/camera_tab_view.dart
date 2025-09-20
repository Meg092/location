import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:watermark_camera/main.dart';
import 'package:watermark_camera/pages/camera_first/camera_first_view.dart';
import 'package:watermark_camera/pages/camera_second/camera_second_view.dart';

import 'camera_tab_logic.dart';

class CameraTabWidget extends GetView<CameraTabLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: controller.pageController,
        children: [
          CameraFirstWidget(),
         const CameraSecondWidget()
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        color: bgColor,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _item(0),
            const SizedBox(
              width: 30,
            ),
            _item(1),

          ],
        ),
      ),
    );
  }

  Widget _item(int index) {
    final titles = ['Work', 'Take photo'];
    return Obx(() {
      return Text(
        titles[index],
        style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: controller.currentIndex.value == index ? 28 : 16),
      ).gestures(onTap: () {
        controller.currentIndex.value = index;
        controller.pageController.jumpToPage(index);
      });
    });
  }
}
