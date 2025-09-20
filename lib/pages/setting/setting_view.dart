import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

import 'setting_logic.dart';

class SettingWidget extends GetView<SettingLogic> {
  Widget _item(int index) {
    final titles = [
      'Clear the picture',
      'Clear work records',
      'App version'
    ];
    return Container(
      color: Colors.transparent,
      height: 40,
      child: <Widget>[
        Text(
          titles[index],
          style: const TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
        ),
        index == 2
            ? Obx(() {
                return Text(
                  controller.appVersion.value,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                );
              })
            : const Icon(
                Icons.keyboard_arrow_right,
                size: 25,
                color: Colors.white,
              )
      ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
    ).gestures(onTap: () {
      switch (index) {
        case 0:
          controller.cleanPictureData();
          break;
        case 1:
          controller.cleanWorkData();
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Setting'),
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: <Widget>[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              child: <Widget>[_item(0), _item(1), _item(2)].toColumn(
                  separator: Divider(
                height: 15,
                color: Colors.grey[300],
              )),
            ).decorated(
                color: const Color(0xff313131),
                borderRadius: BorderRadius.circular(10))
          ].toColumn(),
        ).marginAll(15)),
      ),
    );
  }
}
