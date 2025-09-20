import 'dart:math';

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionManager {

  static Future<LocationEntity?> getLocation() async {
    final status = await Permission.location.request();
    if (status.isGranted) {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      ).timeout(const Duration(seconds: 20));
      final random = Random();
      final int randomFirst = random.nextInt(3)+20;
      final int randomLast = random.nextInt(3)+25;
      try {

        final places = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );

        if (places.isNotEmpty) {
          final Placemark place = places[0];
          var address = "${place.street}, ${place.subLocality}, ${place.locality}, ${place.country}";
          return LocationEntity(
            latitude: double.parse(position.latitude.toStringAsFixed(5)),
            longitude: double.parse(position.longitude.toStringAsFixed(5)),
            coordinateSystem: "SIEP",
            altitude: position.altitude,
            address: address,
            weather: "$randomFirst～$randomLast°",
          );
        }
      } catch (e) {
        print("Failed to obtain location information: $e");
        return null;
      }
    } else {
      showPermissionDialog(
        "Permission Denied",
        "Please grant location permission to use this feature.",
      );
      return null;
    }
    return null;
  }

  static Future<bool> getStoragePermission() async {
    final status = await Permission.storage.request();
    if (status.isGranted) {
      return true;
    } else {
      showPermissionDialog(
        "Permission Denied",
        "Please grant storage permission to use this feature.",
      );
      return false;
    }
  }

  static showPermissionDialog(String title, String content) {
    Get.dialog(AlertDialog(
      backgroundColor: Colors.white,
      title: Text(
        title,
        textAlign: TextAlign.center,
      ),
      content: Text(
        content,
        textAlign: TextAlign.center,
      ),
      actions: [
        TextButton(
          child: const Text('Open Settings'),
          onPressed: () {
            openAppSettings();
          },
        ),
      ],
    ));
  }
}

class LocationEntity {
  final double latitude;
  final double longitude;
  final String coordinateSystem;
  final double altitude;
  final String address;
  final String weather;
  LocationEntity({
    required this.latitude,
    required this.longitude,
    this.coordinateSystem = "SIEP",
    required this.altitude,
    required this.address,
    required this.weather,
  });
}
