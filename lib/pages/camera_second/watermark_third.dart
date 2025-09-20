import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:watermark_camera/permission_manager.dart';

class WatermarkThird extends StatefulWidget {
  const WatermarkThird(this.location, {super.key});

  final LocationEntity location;

  @override
  State<WatermarkThird> createState() => _WatermarkThirdState();
}

class _WatermarkThirdState extends State<WatermarkThird> {
  Timer? _timer;

  var hourMinuteStr = ''.obs;
  var ymdStr = ''.obs;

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
    hourMinuteStr.value = DateFormat('HH:mm').format(now);
    ymdStr.value = DateFormat('MM/dd/yyyy').format(now);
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
    return <Widget>[
      Container(
        width: double.infinity,
        height: 60,
        alignment: Alignment.center,
        child: Obx(() {
          return Text(
            ymdStr.value,
            style: const TextStyle(
                fontSize: 31,
                fontWeight: FontWeight.bold,
                color: Colors.white),
          );
        }),
      ).decorated(
          color: const Color(0xff00a7ff),
          borderRadius: BorderRadius.circular(10)),
      const SizedBox(
        height: 10,
      ),
      Text(
        'Address:${widget.location.address}',
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
      ),
      Obx(() {
        return Text(
          'Time:${ymdStr.value}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        );
      }),
    ].toColumn(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start);
  }
}
