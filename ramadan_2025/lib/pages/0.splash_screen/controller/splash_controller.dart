import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:ramadan_2025/pages/0.bottom_nav/bottom_nav.dart';
import 'package:ramadan_2025/pages/0.location_select_screen/controller/location_controller.dart';
import 'package:ramadan_2025/pages/0.location_select_screen/location_select_screen.dart';
import 'package:ramadan_2025/pages/1.first_home_screen/first_home_screen_view.dart';

class SplashController extends GetxController {
  final int num2;
  bool isConnectedToInternet = false;
  StreamSubscription? _internetConnectionStream;
  bool _isDialogOpen = false;

  SplashController(this.num2);

  @override
  void onInit() {
    super.onInit();
    _monitorInternetConnection();
  }

  void _monitorInternetConnection() {
    _internetConnectionStream =
        InternetConnection().onStatusChange.listen((status) {
      print(status);
      switch (status) {
        case InternetStatus.connected:
          if (_isDialogOpen) {
            Get.back(); // Close dialog if open
            _isDialogOpen = false;
          }
          isConnectedToInternet = true;
          splashFunction();
          break;
        case InternetStatus.disconnected:
          isConnectedToInternet = false;
          if (!_isDialogOpen) {
            _showNoInternetDialog();
          }
          break;
      }
      update();
    });
  }

  void _showNoInternetDialog() {
    _isDialogOpen = true;
    Get.dialog(
      WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          title: Text("No Internet"),
          content: Text("Check your internet connection and try again."),
        ),
      ),
      barrierDismissible: false,
    );
  }

  void splashFunction() {
    Future.delayed(Duration(seconds: 3), () {
      if (num2 == 2) {
        Get.off(HomePage());
      } else {
        Get.off(LocationSelectScreen());
      }
    });
  }

  @override
  void onClose() {
    _internetConnectionStream?.cancel();
    super.onClose();
  }
}
