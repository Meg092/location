import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:watermark_camera/permission_manager.dart';

class WatermarkFirst extends StatefulWidget {
  const WatermarkFirst(this.location, {super.key});

  final LocationEntity location;

  @override
  State<WatermarkFirst> createState() => _WatermarkFirstState();
}

class _WatermarkFirstState extends State<WatermarkFirst> {
  Timer? _timer;

  var timeStr = ''.obs;

  void startTimer() {
    getDate();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      getDate();
    });
  }

  void stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void getDate() async {
    final now = DateTime.now();
    timeStr.value = DateFormat('MM/dd/yyyy HH:mm:ss').format(now);
  }

  @override
  void initState() {
    startTimer();
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    stopTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: Get.context!.width-30,
      height: 300,
      child: <Widget>[
        Text(
          'Longitude:${widget.location.longitude.toString()}',
          style:
              const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Text(
          'Latitude:${widget.location.latitude.toString()}',
          style:
              const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Text(
          'CoordinateSystem:${widget.location.coordinateSystem}',
          style:
              const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Text(
          'Address:${widget.location.address}',
          softWrap: true,
          style: const TextStyle(
              fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Obx(() {
          return Text(
            'Time:${timeStr.value}',
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.white),
          );
        }),
        Text(
          'altitude:${widget.location.altitude.toString()}m',
          style:
              const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Text(
          'Weather:${widget.location.weather}',
          style:
              const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        )
      ].toColumn(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start),
    );
  }
}
