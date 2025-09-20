import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:styled_widget/styled_widget.dart';


class WatermarkSecond extends StatefulWidget {
  const WatermarkSecond({super.key});

  @override
  State<WatermarkSecond> createState() => _WatermarkSecondState();
}

class _WatermarkSecondState extends State<WatermarkSecond> {
  Timer? _timer;

  var timeStr = ''.obs;
  var weekday = ''.obs;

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
    timeStr.value = DateFormat('HH:mm').format(now);
    weekday.value = DateFormat('EEEE').format(now);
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
      Obx(() {
        return Text(
          timeStr.value,
          style:
          const TextStyle(fontWeight: FontWeight.bold, fontSize: 31),
        );
      }),
      Obx(() {
        return Text(
          weekday.value,
          style:
          const TextStyle(fontWeight: FontWeight.bold, fontSize: 31),
        );
      }),
    ].toColumn();
  }
}

