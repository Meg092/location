import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:watermark_camera/pages/camera_filter/camera_filter_binding.dart';
import 'package:watermark_camera/pages/camera_filter/camera_filter_view.dart';
import 'package:watermark_camera/pages/camera_first/add_work/add_work_binding.dart';
import 'package:watermark_camera/pages/camera_first/add_work/add_work_view.dart';
import 'package:watermark_camera/pages/camera_first/camera_first_binding.dart';
import 'package:watermark_camera/pages/camera_first/camera_first_view.dart';
import 'package:watermark_camera/pages/camera_second/camera_second_binding.dart';
import 'package:watermark_camera/pages/camera_second/camera_second_view.dart';
import 'package:watermark_camera/pages/camera_second/picture_album/picture_album_binding.dart';
import 'package:watermark_camera/pages/camera_second/picture_album/picture_album_view.dart';
import 'package:watermark_camera/pages/camera_second/watermark_board.dart';
import 'package:watermark_camera/pages/camera_tab/camera_tab_binding.dart';
import 'package:watermark_camera/pages/camera_tab/camera_tab_view.dart';
import 'package:watermark_camera/pages/setting/setting_binding.dart';
import 'package:watermark_camera/pages/setting/setting_view.dart';
import 'package:watermark_camera/pages/watermark_select/watermark_select_binding.dart';
import 'package:watermark_camera/pages/watermark_select/watermark_select_view.dart';

import 'db_camera/db_camera.dart';

Color primaryColor = const Color(0xff00a7ff);
Color bgColor = const Color(0xff16171e);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await Get.putAsync(() => DBCamera().init());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: Location,
      initialRoute: '/',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: primaryColor,
        scaffoldBackgroundColor: bgColor,
        colorScheme: ColorScheme.light(
          primary: primaryColor,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          unselectedItemColor: Colors.white,
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16
          ),
          selectedItemColor: Colors.white,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 28
          ),
          elevation: 0,
          backgroundColor: bgColor,
        ),
      ),
    );
  }
}
List<GetPage<dynamic>> Location = [
  GetPage(name: '/', page: () => CameraFilterView(), binding: CameraFilterBinding()),
  GetPage(name: '/camera_tab', page: () => CameraTabWidget(), binding: CameraTabBinding()),
  GetPage(name: '/camera_second', page: () => const CameraSecondWidget(), binding: CameraSecondBinding()),
  GetPage(name: '/camera_first', page: () => CameraFirstWidget(), binding: CameraFirstBinding()),
  GetPage(name: '/camera_add_work', page: () => AddWorkWidget(), binding: AddWorkBinding()),
  GetPage(name: '/setting', page: () => SettingWidget(), binding: SettingBinding()),
  GetPage(name: '/watermark_board', page: () => WatermarkBoard()),
  GetPage(name: '/watermark_select', page: () => WatermarkSelectWidget(), binding: WatermarkSelectBinding()),
  GetPage(name: '/picture_album', page: () => PictureAlbumWidget(), binding: PictureAlbumBinding()),
];