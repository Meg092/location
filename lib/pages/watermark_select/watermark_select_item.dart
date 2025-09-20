import 'package:flutter/material.dart';
import 'package:styled_widget/styled_widget.dart';

class WatermarkSelectItemOne extends StatelessWidget {
  const WatermarkSelectItemOne({this.selectedIndex = 0, super.key});

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return <Widget>[
      Container(
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.all(12),
        child: <Widget>[
          const Text(
            'Longitude: 111.2222\nLatitude: 22.33333\nCoordinate System: SIEP\nAddress: xxxxxxx\nDate: 2024/13/12',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          )
        ].toColumn(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start),
      ).decorated(
          color: selectedIndex == 0 ? Colors.white : const Color(0xffd0d0d0),
          borderRadius: BorderRadius.circular(10)),
      Positioned(
          top: 10,
          right: 10,
          child: Image.asset(
            'assets/icon${selectedIndex == 0 ? 12 : 11}.png',
            fit: BoxFit.cover,
          ))
    ].toStack();
  }
}

class WatermarkSelectItemTwo extends StatelessWidget {
  const WatermarkSelectItemTwo({this.selectedIndex = 0, super.key});

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return <Widget>[
      Container(
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.all(12),
        child: <Widget>[
          const Text(
            '15:56\nTuesday',
            style: TextStyle(fontSize: 31, fontWeight: FontWeight.bold),
          )
        ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
      ).decorated(
          color: selectedIndex == 1 ? Colors.white : const Color(0xffd0d0d0),
          borderRadius: BorderRadius.circular(10)),
      Positioned(
          top: 10,
          right: 10,
          child: Image.asset(
            'assets/icon${selectedIndex == 1 ? 12 : 11}.png',
            fit: BoxFit.cover,
          ))
    ].toStack();
  }
}

class WatermarkSelectItemThree extends StatelessWidget {
  const WatermarkSelectItemThree({this.selectedIndex = 0, super.key});

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return <Widget>[
      Container(
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.all(12),
        child: <Widget>[
          Container(
            width: double.infinity,
            height: 60,
            alignment: Alignment.center,
            child: const Text(
              '15:56',
              style: TextStyle(
                  fontSize: 31,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ).decorated(
              color: const Color(0xff00a7ff),
              borderRadius: BorderRadius.circular(10)),
          const Text(
            'Address: xxxxxx\nTime: 2024/13/12',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          )
        ].toColumn(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start),
      ).decorated(
          color: selectedIndex == 2 ? Colors.white : const Color(0xffd0d0d0),
          borderRadius: BorderRadius.circular(10)),
      Positioned(
          top: 10,
          right: 10,
          child: Image.asset(
            'assets/icon${selectedIndex == 2 ? 12 : 11}.png',
            fit: BoxFit.cover,
          ))
    ].toStack();
  }
}

class WatermarkSelectItemFour extends StatelessWidget {
  const WatermarkSelectItemFour({this.selectedIndex = 0, super.key});

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return <Widget>[
      Container(
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.all(12),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          padding: const EdgeInsets.all(12),
          child: <Widget>[
            const Text(
              'Work record',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
              overflow: TextOverflow.ellipsis,
            ),
            const Divider(
              height: 20,
              color: Colors.white,
            ),
           const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Address: xxxxxx\nTime: 2024/13/12',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ))
          ].toColumn(),
        ).decorated(
            color: const Color(0xffff3b00),
            borderRadius: BorderRadius.circular(10)),
      ).decorated(
          color: selectedIndex == 3 ? Colors.white : const Color(0xffd0d0d0),
          borderRadius: BorderRadius.circular(10)),
      Positioned(
          top: 10,
          right: 10,
          child: Image.asset(
            'assets/icon${selectedIndex == 3 ? 12 : 11}.png',
            fit: BoxFit.cover,
          ))
    ].toStack();
  }
}
