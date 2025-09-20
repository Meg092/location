import 'dart:async';

import 'dart:ui' as ui;

import 'package:fluttertoast/fluttertoast.dart';
import 'package:image/image.dart' as img;

import 'package:flutter/rendering.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:styled_widget/styled_widget.dart';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:camera/camera.dart';

import 'package:watermark_camera/pages/camera_second/watermark_first.dart';
import 'package:watermark_camera/pages/camera_second/watermark_fourth.dart';
import 'package:watermark_camera/pages/camera_second/watermark_second.dart';
import 'package:watermark_camera/pages/camera_second/watermark_third.dart';

import '../../permission_manager.dart';
import 'camera_second_logic.dart';

class CameraSecondWidget extends StatefulWidget {
  const CameraSecondWidget({super.key});

  @override
  State<CameraSecondWidget> createState() => _CameraSecondWidgetState();
}

class _CameraSecondWidgetState extends State<CameraSecondWidget> {
  CameraSecondLogic controller = Get.put(CameraSecondLogic());

  GlobalKey _watermarkKey = GlobalKey();

  late CameraController _controller;
  List<CameraDescription>? _cameras;
  XFile? _capturedImage;
  bool _isWeb = kIsWeb;

  Offset _watermarkPosition = const Offset(16, 80);
  Size _watermarkSize = Size.zero;

  bool _isCameraInitialized = false;
  FlashMode _flashMode = FlashMode.off;

  int _currentCameraIndex = 1;

  bool _isRearCameraSelected = true;

  Future<bool> _checkPermissions() async {
    if (!_isWeb) {
      try {
        final statuses = await [
          Permission.camera,
          Permission.microphone,
          Permission.location,
        ].request();
        final cameraGranted =
            statuses[Permission.camera] == PermissionStatus.granted;
        final micGranted =
            statuses[Permission.microphone] == PermissionStatus.granted;
        final locationGranted =
            statuses[Permission.location] == PermissionStatus.granted;
        return cameraGranted && micGranted && locationGranted;
      } catch (e) {
        print("Permission request exception: $e");
        return false;
      }
    }
    return true;
  }

  _checkCameraAvailability() async {
    final status = await _checkPermissions();
    controller.startGetLocationTimer();

    if (status) {
      _initializeCamera();
    } else {
      _showPermissionDialog();
    }
  }

  void _showPermissionDialog() {
    showDialog(
      context: Get.context!,
      builder: (ctx) => AlertDialog(
        title: const Text(
            'Camera and Microphone and Location permissions required'),
        content: const Text(
            'Please grant camera and microphone and location permission to get distance'),
        actions: [
          TextButton(
            onPressed: () => openAppSettings(),
            child: const Text('Setting'),
          ),
        ],
      ),
    );
  }

  Future<void> _switchCamera() async {
    if (_cameras == null || (_cameras?.length ?? 0) < 2) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('No other cameras were found')));
      return;
    }

    setState(() => _currentCameraIndex = _currentCameraIndex == 0 ? 1 : 0);

    _controller = CameraController(
      _cameras![_currentCameraIndex],
      ResolutionPreset.high,
      imageFormatGroup: Platform.isAndroid
          ? ImageFormatGroup.nv21
          : ImageFormatGroup.bgra8888,
    );

    try {
      await _controller.initialize().then((_) {
        if (!mounted) return;
        setState(() => _isCameraInitialized = true);
      });
      if (mounted) {
        setState(() {
          _isRearCameraSelected = !_isRearCameraSelected;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Switch camera failed: ${e.toString()}')));
    }
  }

  @override
  void initState() {
    super.initState();
    _checkCameraAvailability();
  }

  Future<void> _initializeCamera() async {
    _currentCameraIndex = 1;
    if (!_isWeb) {
      _cameras = await availableCameras();
      if (_cameras == null || (_cameras?.length ?? 0) < 2) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('No other cameras were found')));
        return;
      }
      _controller = CameraController(
          _cameras![_currentCameraIndex], ResolutionPreset.high);
      _controller.initialize().then((_) {
        if (!mounted) return;
        setState(() => _isCameraInitialized = true);
      }).catchError((Object e) {
        if (e is CameraException) {
          switch (e.code) {
            case 'CameraAccessDenied':
              break;
            default:
              break;
          }
        }
      });
    }
  }

  void _toggleFlash() async {
    if (!_isCameraInitialized) return;

    FlashMode newMode;
    switch (_flashMode) {
      case FlashMode.off:
        newMode = FlashMode.auto;
        break;
      case FlashMode.auto:
        newMode = FlashMode.always;
        break;
      case FlashMode.always:
        newMode = FlashMode.off;
        break;
      default:
        newMode = FlashMode.off;
    }

    try {
      await _controller.setFlashMode(newMode);
      setState(() {
        _flashMode = newMode;
      });
    } catch (e) {
      print("Failed to switch the flash.: $e");
    }
  }

  IconData _getFlashIcon() {
    switch (_flashMode) {
      case FlashMode.off:
        return Icons.flash_off;
      case FlashMode.auto:
        return Icons.flash_auto;
      case FlashMode.always:
        return Icons.flash_on;
      default:
        return Icons.flash_off;
    }
  }

  Future<void> _takePicture() async {
    if (!_isCameraInitialized) {
      return;
    }
    if (controller.watermark != 1 && controller.location == null) {
      Fluttertoast.showToast(
          msg: 'Please grant location permission to use this feature.');
      return;
    }
    try {
      final XFile picture = await _controller.takePicture();
      final File watermarkedFile =
          await _addWatermarkToImage(File(picture.path));
      final bytes = await watermarkedFile.readAsBytes();
      controller.addData(bytes);
    } catch (e) {
      Fluttertoast.showToast(msg: 'Photo-taking failed');
    }
  }

  void _updateWatermarkLayout() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_watermarkKey.currentContext != null) {
        final RenderBox renderBox =
            _watermarkKey.currentContext!.findRenderObject() as RenderBox;
        final Size size = renderBox.size;
        final Offset position = renderBox.localToGlobal(Offset.zero);

        setState(() {
          _watermarkSize = size;
          _watermarkPosition = position;
        });
      }
    });
  }

  Future<ui.Image> _captureWatermark() async {
    try {
      final RenderRepaintBoundary boundary = _watermarkKey.currentContext!
          .findRenderObject() as RenderRepaintBoundary;
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      return image;
    } catch (e) {
      print("Failed to capture watermark: $e");
      rethrow;
    }
  }

  Offset _calculateWatermarkPosition(
      ui.Image watermarkImage, img.Image originalImage) {
    final double screenWidth =
        MediaQuery.of(_watermarkKey.currentContext!).size.width;
    final double screenHeight =
        MediaQuery.of(_watermarkKey.currentContext!).size.height;

    final double relativeX = _watermarkPosition.dx / screenWidth;
    final double relativeY = _watermarkPosition.dy / screenHeight;

    final int photoX = (relativeX * originalImage.width).toInt();
    final int photoY = (relativeY * originalImage.height).toInt();

    return Offset(photoX.toDouble(), photoY.toDouble());
  }

  Future<File> _addWatermarkToImage(File imageFile) async {
    try {
      final imageBytes = await imageFile.readAsBytes();
      img.Image originalImage = img.decodeImage(imageBytes)!;

      _updateWatermarkLayout();

      final watermarkImage = await _captureWatermark();
      final ByteData? byteData = await watermarkImage.toByteData(
        format: ui.ImageByteFormat.png,
      );

      if (byteData != null) {
        final Uint8List watermarkBytes = byteData.buffer.asUint8List();
        final img.Image watermarkImg = img.decodeImage(watermarkBytes)!;

        final Offset position =
            _calculateWatermarkPosition(watermarkImage, originalImage);

        img.compositeImage(
          originalImage,
          watermarkImg,
          dstX: position.dx.toInt(),
          dstY: position.dy.toInt(),
          blend: img.BlendMode.alpha,
        );
      }

      final List<int> watermarkedImage = img.encodeJpg(originalImage);
      final File watermarkedFile = File(imageFile.path);
      await watermarkedFile.writeAsBytes(watermarkedImage);

      return watermarkedFile;
    } catch (e) {
      print("Failed to add watermark: $e");
      return imageFile;
    }
  }

  Widget _getPreview() {
    if (_isWeb) {
      return _capturedImage != null
          ? Image.network(_capturedImage!.path)
          : const Center(child: Text('Take a picture first'));
    } else {
      return _cameras?.isNotEmpty == true
          ? CameraPreview(_controller)
          : <Widget>[
              const Center(
                child: Text(
                  'No camera available',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              )
            ].toColumn(mainAxisAlignment: MainAxisAlignment.end);
    }
  }

  @override
  void dispose() {
    if (_cameras != null && (_cameras?.length ?? 0) >= 2) {
      _controller.dispose();
    }
    super.dispose();
  }

  Widget watermark() {
    Widget item = const SizedBox();
    if (controller.watermark == 0) {
      if (controller.location != null) {
        item = Positioned(
            left: 15,
            bottom: 15,
            child: RepaintBoundary(
                key: _watermarkKey,
                child: WatermarkFirst(controller.location!)));
      }
    } else if (controller.watermark == 1) {
      item = Positioned(
          top: 10,
          left: 0,
          right: 0,
          child: RepaintBoundary(
              key: _watermarkKey, child: const WatermarkSecond()));
    } else if (controller.watermark == 2) {
      if (controller.location != null) {
        item = Positioned(
            top: 10,
            left: 50,
            right: 50,
            child: RepaintBoundary(
              key: _watermarkKey,
              child: WatermarkThird(controller.location!),
            ));
      }
    } else if (controller.watermark == 3) {
      if (controller.location != null) {
        item = Positioned(
            top: 10,
            left: 50,
            right: 50,
            child: RepaintBoundary(
              key: _watermarkKey,
              child: WatermarkFourth(controller.location!),
            ));
      }
    }
    return item;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: null,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: Icon(_getFlashIcon(), color: Colors.white, size: 28),
            onPressed: _toggleFlash,
          ).marginOnly(right: 30),
          Image.asset(
            'assets/icon8.png',
            fit: BoxFit.cover,
          ).marginOnly(right: 30).gestures(onTap: () {
            _switchCamera();
          }),
          Image.asset(
            'assets/icon7.png',
            fit: BoxFit.cover,
          ).marginOnly(right: 30).gestures(onTap: () {
            Get.toNamed('/setting');
          })
        ],
      ),
      body: GetBuilder<CameraSecondLogic>(
          init: CameraSecondLogic(),
          builder: (_) {
            return SafeArea(
                child: <Widget>[
              Expanded(
                  child: Container(
                child: <Widget>[
                  SizedBox(
                    width: double.infinity,
                    height: double.infinity,
                    child: _getPreview(),
                  ),
                  watermark()
                ].toStack(),
              )),
              <Widget>[
                <Widget>[
                  Image.asset(
                    'assets/icon6.png',
                    fit: BoxFit.cover,
                  ),
                  const Text(
                    'Album',
                    style: TextStyle(color: Colors.white),
                  )
                ].toColumn().gestures(onTap: () {
                  Get.toNamed('/picture_album');
                }),
                Image.asset(
                  'assets/icon5.png',
                  fit: BoxFit.cover,
                ).gestures(onTap: () {
                  _takePicture();
                }),
                <Widget>[
                  Image.asset(
                    'assets/icon4.png',
                    fit: BoxFit.cover,
                  ),
                  const Text(
                    'Watermark',
                    style: TextStyle(color: Colors.white),
                  )
                ].toColumn().gestures(onTap: () {
                  Get.toNamed('/watermark_select',
                          arguments: controller.watermark)
                      ?.then((v) {
                    if (v == null) {
                      return;
                    }
                    controller.watermark = v;
                    controller.update();
                  });
                })
              ]
                  .toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
                  .marginSymmetric(horizontal: 30, vertical: 10)
            ].toColumn());
          }),
    );
  }
}
