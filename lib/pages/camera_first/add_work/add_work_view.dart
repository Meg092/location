import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:watermark_camera/pages/camera_first/add_work/work_text_field.dart';
import 'package:watermark_camera/permission_manager.dart';

import '../../../main.dart';
import 'add_work_logic.dart';

class AddWorkWidget extends GetView<AddWorkLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add work'),
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: GetBuilder<AddWorkLogic>(builder: (_) {
          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: <Widget>[
              ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    width: 90,
                    height: 90,
                    child: controller.image == null
                        ? <Widget>[
                            Image.asset(
                              'assets/icon1.png',
                              fit: BoxFit.cover,
                            )
                          ].toColumn(
                            mainAxisAlignment: MainAxisAlignment.center)
                        : Image.memory(
                            controller.image!,
                            width: 90,
                            height: 90,
                            fit: BoxFit.cover,
                          ),
                  )
                      .decorated(
                    color: const Color(0xff313131),
                  )
                      .gestures(onTap: () {
                    controller.pickImages();
                  })),
              const SizedBox(
                height: 10,
              ),
              Container(
                width: double.infinity,
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: <Widget>[
                  Image.asset(
                    'assets/icon3.png',
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                      child: Text(
                    controller.createdTimeStr,
                    style: const TextStyle(color: Colors.white),
                  )),
                  const SizedBox(
                    width: 10,
                  ),
                  const Icon(
                    Icons.keyboard_arrow_right,
                    size: 20,
                    color: Colors.white,
                  )
                ].toRow(),
              )
                  .decorated(
                      color: const Color(0xff313131),
                      borderRadius: BorderRadius.circular(10))
                  .gestures(onTap: () {
                controller.timeSelect(context);
              }),
              const SizedBox(
                height: 10,
              ),
              Container(
                width: double.infinity,
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: <Widget>[
                  Image.asset(
                    'assets/icon2.png',
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                      child: Text(
                          controller.address ==  null ? 'Click to obtain the location' : controller.address!.address,
                          style: const TextStyle(color: Colors.white),
                          overflow: TextOverflow.ellipsis)),
                  const SizedBox(
                    width: 10,
                  ),
                  const Icon(
                    Icons.keyboard_arrow_right,
                    size: 20,
                    color: Colors.white,
                  )
                ].toRow(),
              )
                  .decorated(
                      color: const Color(0xff313131),
                      borderRadius: BorderRadius.circular(10))
                  .gestures(onTap: () async {
                controller.address = await PermissionManager.getLocation();
                controller.update();
                if (controller.address == null) {
                  Fluttertoast.showToast(msg: 'Please obtain the location');
                }
              }),
              const SizedBox(
                height: 10,
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                child: WorkTextField(
                    value: controller.content,
                    maxLength: 200,
                    textStyle: const TextStyle(color: Colors.white),
                    maxLines: 9,
                    hintText: 'Fill in the work log',
                    onChange: (v) {
                      controller.content = v;
                    }),
              ).decorated(
                  color: const Color(0xff313131),
                  borderRadius: BorderRadius.circular(10)),
              const SizedBox(height: 30,),
              Container(
                  width: double.infinity,
                  height: 50,
                  alignment: Alignment.center,
                  child: const Text(
                    'Commit work',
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
                controller.addData();
              })
            ].toColumn(),
          );
        }).marginAll(15)),
      ),
    );
  }
}
