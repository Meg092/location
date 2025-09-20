import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:watermark_camera/permission_manager.dart';

class WatermarkFourth extends StatefulWidget {
  const WatermarkFourth(this.location, {super.key});

  final LocationEntity location;

  @override
  State<WatermarkFourth> createState() => _WatermarkFourthState();
}

class _WatermarkFourthState extends State<WatermarkFourth> {
  Timer? _timer;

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
        padding: const EdgeInsets.all(12),
        child: <Widget>[
          const Text(
            'Work record',
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const Divider(
            height: 20,
            color: Colors.white,
          ),
          Align(
              alignment: Alignment.centerLeft,
              child: Obx(() {
                return Text(
                  'Address:${widget.location.address}\nTime: ${ymdStr.value}',
                  style:const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                );
              }))
        ].toColumn(),
      ).decorated(
          color: const Color(0xffff3b00),
          borderRadius: BorderRadius.circular(10)),
    ].toColumn(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start);
  }
}
